---
title: "Claude Code Privacy: What Gets Sent to Anthropic & How to Control It"
description: "What Claude Code sends to Anthropic servers: code context, shell commands, MCP logs. Data usage and retention by plan (Consumer 5 yr, ZDR 0 days), whether your code trains models, and how to control it."
tags: [privacy, security, guide]
keywords:
  - "anthropic api data retention official docs"
  - "anthropic api zero data retention official docs"
  - "anthropic claude api data privacy policy"
  - "anthropic api data retention policy 30 days"
  - "anthropic api data usage privacy"
---

# Claude Code data privacy: What the official docs don't cover

The Anthropic privacy page documents retention tiers (Consumer 5 years, ZDR 0 days, etc.). That's useful background, but it doesn't cover every exposure created by a CLI with filesystem access, subprocesses, MCP servers, and optional inference gateways. This guide covers those data paths, controls that reduce exposure, and checks for later use of submitted data.

> **Quick reference**: Anthropic retention tiers are summarized in the table below. Full official policy at [claude.ai/settings/data-privacy-controls](https://claude.ai/settings/data-privacy-controls).

## TL;DR - retention summary

| Configuration | Retention Period | Training | How to Enable |
|---------------|------------------|----------|---------------|
| **Consumer (default)** | 5 years | Yes | (default state) |
| **Consumer (opt-out)** | 30 days | No | [claude.ai/settings](https://claude.ai/settings/data-privacy-controls) |
| **Team / Enterprise / API** | 30 days | No (default) | Use Team, Enterprise plan, or API keys |
| **ZDR (Zero Data Retention)** | 0 days server-side | No | Appropriately configured API keys |

**Immediate action**: [Disable training data usage](https://claude.ai/settings/data-privacy-controls) to reduce retention from 5 years to 30 days.

---

## 1. Understanding the data flow

### What leaves your machine

When you use Claude Code, the following data is sent to Anthropic:

```
┌─────────────────────────────────────────────────────────────┐
│                    YOUR LOCAL MACHINE                       │
├─────────────────────────────────────────────────────────────┤
│  • Prompts you type                                         │
│  • Files Claude reads (including .env if not excluded!)     │
│  • MCP server results (SQL queries, API responses)          │
│  • Bash command outputs                                     │
│  • Error messages and stack traces                          │
└───────────┬──────────────────┬──────────────┬───────────────┘
            │                  │              │
            ▼ HTTPS/TLS       ▼ HTTPS        ▼ HTTPS
┌───────────────────┐ ┌──────────────┐ ┌─────────────────────┐
│   ANTHROPIC API   │ │   STATSIG    │ │       SENTRY        │
├───────────────────┤ ├──────────────┤ ├─────────────────────┤
│ • Your prompts    │ │ • Latency,   │ │ • Error logs        │
│ • Model responses │ │   reliability│ │ • No code or        │
│ • Retention per   │ │ • No code or │ │   file paths        │
│   your tier       │ │   file paths │ │                     │
└───────────────────┘ └──────────────┘ └─────────────────────┘
                       (opt-out:        (opt-out:
                       DISABLE_         DISABLE_ERROR_
                       TELEMETRY=1)     REPORTING=1)
```

### What this means in practice

| Scenario | Data Sent to Anthropic |
|----------|------------------------|
| You ask Claude to read `src/app.ts` | Full file contents |
| You run `git status` via Claude | Command output |
| MCP executes `SELECT * FROM users` | Query results with user data |
| Claude reads `.env` file | API keys, passwords, secrets |
| Error occurs in your code | Full stack trace with paths |

---

## 2. Known risks

### Risk 1: Automatic file reading

Claude Code reads files to understand context. By default, this includes:

- `.env` and `.env.local` files (API keys, passwords)
- `credentials.json`, `secrets.yaml` (service accounts)
- SSH keys if in workspace scope
- Database connection strings

**Mitigation**: Configure `excludePatterns` (see Section 4).

### Risk 2: MCP database access

When you configure database MCP servers (Neon, Supabase, PlanetScale):

```
Your Query: "Show me recent orders"
            ↓
MCP Executes: SELECT * FROM orders LIMIT 100
            ↓
Results Sent: 100 rows with customer names, emails, addresses
            ↓
Stored at Anthropic: According to your retention tier
```

**Mitigation**: Never connect production databases. Use dev/staging with anonymized data.

### Risk 3: Shell command output

Bash commands and their output are included in context:

```bash
# This output goes to Anthropic:
$ env | grep API
OPENAI_API_KEY=sk-abc123...
STRIPE_SECRET_KEY=sk_live_...
```

**Mitigation**: Use hooks to filter sensitive command outputs.

### Risk 4: The `/bug` command sends everything (retained 5 years)

When you run `/bug` in Claude Code, your **full conversation history** (including all code, file contents, and potentially secrets) is sent to Anthropic for bug triage. This data is retained for **5 years**, regardless of your training opt-out setting.

This is independent of your privacy preferences: even with training disabled and 30-day retention, bug reports follow their own 5-year retention policy. The distinction matters because `/bug` is easy to trigger accidentally, and because its retention period is longer than any other data sent during normal Claude Code usage.

What gets included in a bug report: your entire session context at the time of `/bug` invocation. File paths, file contents Claude read during the session, bash command outputs, MCP server results, and any secrets that appeared in any of those. There is no scrubbing or filtering before submission.

**Verify if you have already disabled it:**

```bash
echo $DISABLE_FEEDBACK_COMMAND
```

If empty, the command is active (the older name `DISABLE_BUG_COMMAND` is still accepted as an alias). To disable permanently:

```bash
# Add to ~/.zshrc or ~/.bashrc
export DISABLE_FEEDBACK_COMMAND=1
```

If you work on multiple machines or share dotfiles via a repo, adding this to your profile is the only way to keep it off across environments. Environment variables set in `.claude/settings.json` do not persist across shell sessions.

### Risk 5: Documented community incidents

| Incident | Source |
|----------|--------|
| Claude reads `.env` by default | r/ClaudeAI, GitHub issues |
| DROP TABLE attempts on poorly configured MCP | r/ClaudeAI |
| Credentials exposed via environment variables | GitHub issues |
| Prompt injection via malicious MCP servers | r/programming |

### Risk 6: Claude Desktop browser integration: Silent native messaging host installation

Claude Desktop installs native messaging host manifest files into browsers' `NativeMessagingHosts` directories to enable its "Claude in Chrome" feature. As of April 2026, this happens without an explicit opt-in prompt from the user.

**What gets installed:**

```
~/Library/Application Support/Google/Chrome/NativeMessagingHosts/
  com.anthropic.claude_browser_extension.json

/Applications/Claude.app/Contents/MacOS/
  claude_browser_native_host  (helper binary)
```

Claude Desktop writes these files to **all Chromium-based browsers found on the system** (Chrome, Brave, Edge, Arc, Vivaldi, Opera, Chromium), including browsers not installed at the time of Claude Desktop's installation. The "Don't ask" opt-out in Claude Desktop's preferences does not reliably prevent this ([GitHub #53864](https://github.com/anthropics/claude-code/issues/53864), April 2026).

**What native messaging actually does (and doesn't do):**

Native messaging is a standard Chrome mechanism used by password managers, VPNs, and many other legitimate apps. The native host can only receive messages sent by a Chrome extension that explicitly targets it. It cannot initiate connections to the browser, read tabs, or access browser data unsolicited. This is architecturally different from spyware.

The real issue is the **consent failure**, not the mechanism itself. An application silently modifying another vendor's application directories violates the principle of least surprise, regardless of intent.

**What to check if you're concerned:**

```bash
# List all native messaging hosts installed for Chrome
ls ~/Library/Application\ Support/Google/Chrome/NativeMessagingHosts/

# Check if Anthropic's host is present
cat ~/Library/Application\ Support/Google/Chrome/NativeMessagingHosts/com.anthropic.claude_browser_extension.json

# Check other browsers
ls ~/Library/Application\ Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/
ls ~/Library/Application\ Support/Microsoft\ Edge/NativeMessagingHosts/
```

**To remove:**

```bash
# Remove from Chrome (repeat for each browser as needed)
rm ~/Library/Application\ Support/Google/Chrome/NativeMessagingHosts/com.anthropic.claude_browser_extension.json

# Restart Chrome after deletion
```

Uninstalling Claude Desktop removes the helper binary but may leave stale manifest files in some browser directories. Restart the affected browsers after cleanup.

**Conflict with Claude Code:** When both Claude Desktop and Claude Code CLI are installed, the Chrome extension always binds to Claude Desktop's native host, making Claude Code's `claude-in-chrome` MCP tools unreachable ([GitHub #51949](https://github.com/anthropics/claude-code/issues/51949)). This is a known bug with no workaround as of April 2026 other than uninstalling Claude Desktop.

**Mitigation:**

If you don't use the browser integration feature, you can safely delete the manifest files. Anthropic has not yet provided an official opt-out mechanism that reliably prevents installation. Monitor [GitHub #53864](https://github.com/anthropics/claude-code/issues/53864) for updates.

---

### Risk 7: The local-looking network client

A CLI or MCP server can advertise "zero dependencies, no signup, no telemetry" and still send every input you give it to a server you do not control. Those three claims are about the *package*, not about the *data*. A thin HTTP client genuinely has zero dependencies, because it contains nothing.

The tell is arithmetic. Compare the unpacked size against the advertised functionality before installing anything:

```bash
npm view <package> --json | grep -E '"unpackedSize"|"fileCount"|"dependencies"'
```

A package advertising 148 analysis tools in 17 KB across 3 files is not carrying 148 tools. It is carrying a `fetch` call. Real local implementations of tokenizers, scanners, or embedding math have a size floor that a network client does not. When the numbers do not add up, read the source before running it; at that size it takes minutes:

```bash
curl -sL $(npm view <package> dist.tarball) | tar -xzO package/index.js | head -50
```

Honest projects often say so plainly in a header comment or README. The problem is that the marketing copy and the architecture live in different places, and only one of them ends up in a LinkedIn post.

**Why MCP mode makes this categorically worse:**

In CLI mode, a human chooses each input. That is a discipline problem, and a careful team can live with a hosted tool by simply never pasting anything sensitive into it.

In MCP mode, the agent chooses the input, and the agent has your codebase in context. It will pass a proprietary source file to a hosted `count_tokens` helper because that is a reasonable thing to do with a token counter. Nobody approved that specific call, because nobody was asked. The tool's own safety engineering does not help here: temp-file hardening and secret-parameter warnings protect against argv leaks and local attacks, not against an agent deciding on its own what to send.

This converts a rule that a team can hold ("don't paste customer data into that tool") into one it cannot ("don't let the agent read the wrong file"). For regulated data, minors' data, or client source under NDA, that is disqualifying regardless of how well the client is written.

**The check that matters:**

For any hosted MCP server, ask whether there is a local execution path at all. If every tool call is a network call, then adding the server to `.mcp.json` means granting a third party read access to whatever your agent decides is relevant. "No signup" makes this worse rather than better: no account means no data processing agreement, no named subprocessor, and no retention policy you can point at during an audit.

---

## 3. Protective measures

### Immediate actions

#### 3.1 Configure file exclusions

In `.claude/settings.json`, use `permissions.deny` to block access to sensitive files:

```json
{
  "permissions": {
    "deny": [
      "Read(./.env*)",
      "Edit(./.env*)",
      "Write(./.env*)",
      "Bash(cat .env*)",
      "Bash(head .env*)",
      "Read(./secrets/**)",
      "Read(./**/credentials*)",
      "Read(./**/*.pem)",
      "Read(./**/*.key)",
      "Read(./**/service-account*.json)"
    ]
  }
}
```

> **Note**: The old `excludePatterns` and `ignorePatterns` settings were deprecated in October 2025. Use `permissions.deny` instead.

> **Warning**: `permissions.deny` has [known limitations](./security-hardening.md#13-known-limitations-of-permissionsdeny). For defense-in-depth, combine with security hooks and external secrets management.

#### 3.2 Use security hooks

Create `.claude/hooks/PreToolUse.sh`:

```bash
#!/bin/bash
INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name')

if [[ "$TOOL_NAME" == "Read" ]]; then
    FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path')

    # Block reading sensitive files
    if [[ "$FILE_PATH" =~ \.env|credentials|secrets|\.pem|\.key ]]; then
        echo "BLOCKED: Attempted to read sensitive file: $FILE_PATH" >&2
        exit 2  # Block the operation
    fi
fi
```

#### 3.3 Opt-Out of telemetry and error reporting

Claude Code connects to third-party services for operational metrics (Statsig) and error logging (Sentry). These do not include your code or file paths, but you can disable them entirely:

| Variable | What it Disables |
|----------|-----------------|
| `DISABLE_TELEMETRY=1` | Statsig operational metrics (latency, reliability, usage patterns) |
| `DISABLE_ERROR_REPORTING=1` | Sentry error logging |
| `DISABLE_FEEDBACK_COMMAND=1` | The `/feedback` command, plus `/bug` and `/share` (prevents sending full conversation history). Older name `DISABLE_BUG_COMMAND` is still accepted |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1` | All non-essential network traffic at once |
| `CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1` | Session quality surveys (note: surveys only send your numeric rating, never transcripts) |

Add these to your shell profile for permanent effect:

```bash
# In ~/.zshrc or ~/.bashrc
export DISABLE_TELEMETRY=1
export DISABLE_ERROR_REPORTING=1
export DISABLE_FEEDBACK_COMMAND=1
```

> **Note**: When using Bedrock, Vertex, or Foundry providers, all non-essential traffic (telemetry, error reporting, bug command, surveys) is disabled by default.

### MCP best practices

| Rule | Rationale |
|------|-----------|
| **Never connect production databases** | All query results sent to Anthropic |
| **Use read-only database users** | Prevents DROP/DELETE/UPDATE accidents |
| **Anonymize development data** | Reduces PII exposure risk |
| **Create minimal test datasets** | Less data = less risk |
| **Audit MCP server sources** | Third-party MCPs may have vulnerabilities |

### Reversible tokenization at the model boundary

A privacy gateway can replace recognized values with placeholders before a model request and restore them locally when a tool needs the original value. For example, a synthetic target `10.42.1.5` might become `IP_PRIVATE_001` in a model-visible tool result. The local mapping remains sensitive because it can reverse the transformation.

Coverage depends on the detector, input format, and integration path. A filter that masks a credential assignment in plain text may miss the same value inside a JSON object. Error handling also matters: returning the original payload after a sanitization exception exposes that payload to the next consumer. A fail-closed launch hook does not establish that every later tool result fails closed.

The [DarkMoon case study and Strix comparison](https://github.com/FlorianBruniaux/claude-code-ultimate-guide/blob/main/guide/security/agentic-pentesting.md) explain these boundaries. Treat reversible tokenization as a reduction in exposure. To assess a particular run, inspect the actual outbound model requests with synthetic canary values, including tool outputs, retries, and error paths. Tokenization logs alone do not establish what crossed the provider boundary.

### Inference intermediaries and canary monitoring

Check who handles a request after it leaves the client. A gateway, inference host, or subprocessor may process the same sensitive context. Anthropic documents [routing Claude Code through third-party gateways](https://code.claude.com/docs/en/llm-gateway), but does not endorse or audit those products. Review the actual route, logging settings, fallback destinations, and applicable retention commitments before sending confidential data.

In [Dragos's November 19, 2026 investigation](https://www.dragos.com/blog/ai-supply-chain-security-canary-tokens), HD Moore reports approximately two million instrumented prompts, three compromised providers, reseller access to prompts, and later access to data submitted with ZDR settings. The affected providers are unnamed and the complete dataset is not published. Its example route ending at Anthropic does not establish a breach at Anthropic or a market-wide leakage rate.

ZDR specifies data handling under the applicable service policy; it does not prevent an intruder from reading a live request. Check each service's scope and exceptions. For example, [OpenRouter's ZDR documentation](https://openrouter.ai/docs/guides/features/zdr) distinguishes provider routing from enabled plugins and tools, and documents a separate choice about allowing Safety Retention endpoints. A ZDR setting alone does not establish the policy for every recipient.

The following is a proposed synthetic check, not an experiment reproduced for this guide. It complements the outbound inspection in [reversible tokenization](#reversible-tokenization-at-the-model-boundary): that check observes what leaves, while canary monitoring observes later interaction with the bait.

1. Use an isolated test with synthetic context and a unique URL/DNS canary or purpose-built canary credential for each submitted request. Keep the token-to-request mapping private. Never seed a normal production credential or grant the bait access to real data.
2. Record the submission time, requested model, gateway, reported upstream provider, privacy settings, and expected tool activity. Separate known route details from unknown intermediaries. With confidential workloads, treat the canary monitoring service as another recipient to assess.
3. Trigger a separate control token deliberately to verify alert delivery. During the test, record expected agent browsing, previews, and scanner activity. Avoid fetching the seeded token yourself, which would contaminate the observation.
4. Correlate later alerts with the request record. Preserve timestamps and connection details in restricted incident records. Investigate unexpected access before attributing it to a provider or attacker.

A URL fetch can come from an agent or preview service. Even credential validation can be automated: [Thinkst documents Semgrep Secrets triggering Slack Canarytokens](https://help.canary.tools/hc/en-gb/articles/36368612692637-Alert-Annotation-Semgrep-Secrets). Resource enumeration or persistence attempts provide stronger evidence of misuse, but attribution still requires corroboration. An alert establishes interaction with the bait, not the exact leak point. No alert does not establish that the prompt was never copied or retained.

### For teams

| Environment | Recommendation |
|-------------|----------------|
| **Development** | Opt-out + exclusions + anonymized data |
| **Staging** | Consider Enterprise API if handling real data |
| **Production** | NEVER connect Claude Code directly |

---

## 4. Comparison with other tools

| Feature | Claude Code + MCP | Cursor | GitHub Copilot |
|---------|-------------------|--------|----------------|
| Data scope sent | Full SQL results, files | Code snippets | Code snippets |
| Production DB access | Yes (via MCP) | Limited | Not designed for |
| Default retention | 5 years | Variable | 30 days |
| Training by default | Yes | Opt-in | Opt-in |

**Key difference**: MCP creates a unique attack surface because MCP servers are separate processes with independent network/filesystem access.

---

## 5. Enterprise considerations

### When to use enterprise API (ZDR)

- Handling PII (names, emails, addresses)
- Regulated industries (HIPAA, GDPR, PCI-DSS)
- Client data processing
- Government contracts
- Financial services

### Evaluation checklist

- [ ] Data classification policy exists for your organization
- [ ] API tier matches data sensitivity requirements
- [ ] Team trained on privacy controls
- [ ] Incident response plan for potential data exposure
- [ ] Legal/compliance review completed

---

### Test access continuity as well as data location

The IFTTD sovereignty chapter (published on `bilan.ifttd.io`, offline since November 2026, no archived copy found) distinguishes hosting location from the ability to access data when needed. Treat that as an operational question: a locally stored export can still depend on a remote identity provider, unavailable keys, a proprietary format or an external service. Data residency alone does not establish continuity or legal compliance.

Run a scoped drill with synthetic data and a disposable environment. Inventory authentication, model access, export format, decryption and tool dependencies. Simulate the chosen provider being unavailable without changing production access. Attempt to open the exported data and complete one representative task through the approved fallback. Record what worked, what degraded, what required the unavailable provider, and who owns recovery.

An alternate endpoint using the same model may diversify hosting without removing model-provider dependence. Validate data handling and task behavior on the fallback before allowing real confidential data. A successful drill establishes only the tested task and outage scenario; do not infer general sovereignty from it.

---

## 6. Quick reference

### Links

| Resource | URL |
|----------|-----|
| Privacy settings | https://claude.ai/settings/data-privacy-controls |
| Anthropic usage policy | https://www.anthropic.com/legal/aup |
| Enterprise information | https://www.anthropic.com/enterprise |
| Terms of service | https://www.anthropic.com/legal/consumer-terms |

### Commands

```bash
# Check current Claude config
claude /config

# Verify exclusions are loaded
claude /status

# Run privacy audit
./examples/scripts/audit-scan.sh
```

### Quick audit checklist

Run these checks today. Each takes under two minutes.

**1. Training opt-out**
Go to [claude.ai/settings/data-privacy-controls](https://claude.ai/settings/data-privacy-controls) and verify "Allow model training on your conversations" is OFF. If it is ON, your data is retained 5 years and used for training.

**2. `/bug` command disabled**

```bash
echo $DISABLE_FEEDBACK_COMMAND
# Should print: 1
# If empty: add "export DISABLE_FEEDBACK_COMMAND=1" to your ~/.zshrc
```

**3. `.env` files blocked**
Check your `.claude/settings.json`: it should contain at minimum `"Read(./.env*)"` in `permissions.deny`. If the file does not exist yet, Claude can read your `.env` right now.

**4. Native messaging host presence (macOS)**

```bash
ls ~/Library/Application\ Support/Google/Chrome/NativeMessagingHosts/ 2>/dev/null | grep anthropic
# Nothing should appear if you don't use Claude Desktop
```

**5. MCP server inventory**
Open `~/.claude/claude.json` (or `.mcp.json` in your project root) and list every configured MCP server. For each database server, confirm it points to a dev or staging connection string, not production.

**6. Telemetry env vars**

```bash
echo $DISABLE_TELEMETRY
echo $DISABLE_ERROR_REPORTING
# Both should print: 1
```

**7. Shell command exposure**
Run `env | grep -iE 'key|secret|token|pass'` to see what environment variables are currently set. Any that appear here will be visible to Claude if it runs a bash command in that shell session.

## Go further

- [Whitepapers](/whitepapers/) - in-depth security and privacy analyses
- [Security](./security-hardening.md) - CVE tracking, threat campaigns, and hardening

---

## Changelog

- 2026-06: Reframed around CLI-specific risks. Removed policy paraphrase sections (retention tiers detail, Constitutional AI, IP considerations). Enriched /bug section with verification commands. Added 7-point Quick Audit Checklist.
- 2026-02: Fixed retention model (3 tiers to 4 tiers), added /bug command warning, telemetry opt-out variables, encryption-at-rest disclosure, updated ZDR conditions
- 2026-01: Initial version
