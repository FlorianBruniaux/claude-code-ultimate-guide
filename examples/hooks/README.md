---
title: "Claude Code Hooks"
description: "Event-driven scripts for automation, security blocking, and context enrichment"
tags: [hooks, security, template, config]
---

# Claude Code hooks

Hooks are scripts that execute automatically on Claude Code events. They enable automation, block dangerous operations, and enrich context.

## Available hooks

| Hook | Event | Purpose | Platform |
|------|-------|---------|----------|
| [bm25-routing/bm25-suggest.js](./bm25-routing/bm25-suggest.js) | UserPromptSubmit | BM25 lexical skill routing with self-calibrating thresholds | Node.js |
| [bash/smart-suggest.sh](./bash/smart-suggest.sh) | UserPromptSubmit | Regex-based behavioral coach with 3-tier priority (enforcement/discovery/contextual) | Bash |
| [dangerous-actions-blocker.sh](./bash/dangerous-actions-blocker.sh) | PreToolUse | Block dangerous commands/edits | Bash |
| [security-check.sh](./bash/security-check.sh) | PreToolUse | Block secrets in commands | Bash |
| [prompt-injection-detector.sh](./bash/prompt-injection-detector.sh) | PreToolUse | Detect injection attempts (+ANSI, null bytes, nested cmd) | Bash |
| [unicode-injection-scanner.sh](./bash/unicode-injection-scanner.sh) | PreToolUse | Detect zero-width, RTL override, ANSI escape, null bytes | Bash |
| [repo-integrity-scanner.sh](./bash/repo-integrity-scanner.sh) | PreToolUse | Scan README/package.json for hidden injection | Bash |
| [mcp-config-integrity.sh](./bash/mcp-config-integrity.sh) | SessionStart | Verify MCP config hash (CVE-2025-54135/54136) | Bash |
| [claudemd-scanner.sh](./bash/claudemd-scanner.sh) | SessionStart | Detect CLAUDE.md injection attacks | Bash |
| [output-secrets-scanner.sh](./bash/output-secrets-scanner.sh) | PostToolUse | Detect secrets + env leakage in tool outputs | Bash |
| [auto-format.sh](./bash/auto-format.sh) | PostToolUse | Auto-format after edits | Bash |
| [rtk-baseline.sh](./bash/rtk-baseline.sh) | SessionStart | Save RTK baseline for session savings tracking | Bash |
| [session-summary.sh](./bash/session-summary.sh) | SessionEnd | Full session analytics (15 configurable sections) | Bash |
| [session-summary-config.sh](./bash/session-summary-config.sh) | CLI tool | Configure session-summary sections, order, preview | Bash |
| [learning-capture.sh](./bash/learning-capture.sh) | Stop | Remind once per session to log one learning | Bash |
| [sandbox-validation.sh](./bash/sandbox-validation.sh) | PreToolUse | Refuse `dangerouslyDisableSandbox` retries in strict or production mode | Bash |
| [file-guard.sh](./bash/file-guard.sh) | PreToolUse | Protect sensitive files from modification | Bash |
| [permission-request.sh](./bash/permission-request.sh) | PermissionRequest | Log permission dialogs, deny risky writes through a `decision` object | Bash |
| [rtk-auto-wrapper.sh](./bash/rtk-auto-wrapper.sh) | PreToolUse | Rewrite verbose commands to `rtk <command>` via `updatedInput` | Bash |
| [setup-init.sh](./bash/setup-init.sh) | Setup | Log and report project state for `--init-only` or `-p --init` runs | Bash |
| [auto-checkpoint.sh](./bash/auto-checkpoint.sh) | Stop | Snapshot tracked changes into a git stash after each response | Bash |
| [typecheck-on-save.sh](./bash/typecheck-on-save.sh) | PostToolUse | Run TypeScript checks on save | Bash |
| [test-on-change.sh](./bash/test-on-change.sh) | PostToolUse | Run tests on file changes | Bash |
| [output-validator.sh](./bash/output-validator.sh) | PostToolUse | Heuristic output validation | Bash |
| [session-logger.sh](./bash/session-logger.sh) | PostToolUse | Log operations for monitoring | Bash |
| [privacy-warning.sh](./bash/privacy-warning.sh) | SessionStart | Remind the user what data goes to Anthropic | Bash |
| [tts-selective.sh](./bash/tts-selective.sh) | Notification | Text-to-speech for selected notifications | Bash |
| [subagent-stop.sh](./bash/subagent-stop.sh) | SubagentStop | Log subagent completions | Bash |
| [pre-commit-secrets.sh](./bash/pre-commit-secrets.sh) | Git hook | Block secrets from entering commits | Bash |
| [pre-commit-evaluator.sh](./bash/pre-commit-evaluator.sh) | Git hook | LLM-as-a-Judge pre-commit validation | Bash |
| [notification.sh](./bash/notification.sh) | Notification | Contextual macOS sound alerts | Bash (macOS) |
| [auto-rename-session.sh](./bash/auto-rename-session.sh) | SessionEnd | AI-powered session title generation via Haiku | Bash |
| [security-gate.sh](./bash/security-gate.sh) | PreToolUse | Detect vulnerable code patterns before writing to source files | Bash |
| [velocity-governor.sh](./bash/velocity-governor.sh) | PreToolUse | Rate-limit tool calls to avoid API throttling | Bash |
| [security-check.ps1](./powershell/security-check.ps1) | PreToolUse | Block secrets in commands | PowerShell |
| [auto-format.ps1](./powershell/auto-format.ps1) | PostToolUse | Auto-format after edits | PowerShell |

## Hook events

34 events in 9 groups. Events marked **[B]** can block, through exit 2 or a JSON decision. `PermissionRequest` ignores exit 2 and blocks only through its `decision` object.

**Lifecycle**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `SessionStart` | Session begins or resumes | Initialization, environment setup, config scanning |
| `Setup` | One-time init via `--init-only` or `--init`/`--maintenance` in `-p` mode | Install deps, validate prerequisites |
| `SessionEnd` | Session terminates | Cleanup, session summary |

**Agent actions**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `Stop` **[B]** | Claude finishes responding | Post-response quality gates, continue loops |
| `StopFailure` | Turn ends due to API error | Alert on rate limits, observability |
| `PreSkillShellCommand` **[B]** | Before a skill's or command's injected shell command runs (v2.1.332+) | Block commands that `PreToolUse` never sees |
| `PreToolUse` **[B]** | Before a tool executes | Validation, blocking dangerous operations |
| `PostToolUse` | After a tool succeeds | Formatting, logging, cleanup |
| `PostToolUseFailure` | After a tool fails | Error logging, recovery actions |
| `PostToolBatch` **[B]** | After a full batch of parallel tool calls, before next model call | Batch-level context injection, policy enforcement |

**Permissions**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `PermissionRequest` **[B]** | Permission dialog appears (deny through `decision`, not exit 2) | Custom approval logic, auto-approve safe ops |
| `PermissionDenied` | Tool call denied by auto mode | Audit classifier denials, optionally signal retry |

**Compaction**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `PreCompact` **[B]** | Before context compaction | Block unwanted auto-compact, save state |
| `PostCompact` | After compaction completes | Restore context, log compaction summary |

**Multi-agent**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `SubagentStart` | Sub-agent spawns | Inject context into subagent |
| `SubagentStop` **[B]** | Sub-agent finishes | Cleanup, quality gate before subagent exits |
| `TeammateIdle` **[B]** | Agent teammate about to go idle | Team coordination, quality gates |
| `TaskCreated` **[B]** | Task created via TaskCreate | Enforce naming conventions, audit |
| `TaskCompleted` **[B]** | Task marked completed | Enforce completion criteria (tests, lint) |

**Configuration**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `ConfigChange` **[B]** | Config file changes during session | Enterprise audit, block unauthorized changes |
| `InstructionsLoaded` | CLAUDE.md or rules file loaded | Audit which instruction files are active |

**File system**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `CwdChanged` | Working directory changes | direnv reload, toolchain switching |
| `FileChanged` | A watched file changes on disk | Reload env, trigger watchers |
| `WorktreeCreate` **[B]** | Worktree being created | Custom VCS setup (SVN, Perforce) |
| `DirectoryAdded` | Working directory added via `/add-dir` or SDK `register_repo_root` | Load per-repo environment, audit added roots |
| `WorktreeRemove` **[B]** | Worktree being removed (any non-zero exit fails removal) | Clean up VCS state, credentials |

**User interaction**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `UserPromptSubmit` **[B]** | User sends a message | Context enrichment, prompt validation |
| `UserPromptExpansion` **[B]** | Slash command expands to a prompt | Block a command, inject skill context |
| `Notification` | Claude sends a notification | Sound alerts, external notifications |
| `MessageDisplay` | While assistant text is displayed | Strip markdown on screen, redact secrets |
| `Elicitation` **[B]** | MCP server requests user input | Pre-answer in headless automation |
| `ElicitationResult` **[B]** | User responds to an elicitation | Audit or modify responses before they go to MCP |

**Model**

| Event | When | Typical Use Cases |
|-------|------|-------------------|
| `PreModelSwitch` **[B]** | Before a requested model switch is applied | Enforce allowed models, warn on cost |
| `PostModelSwitch` | After the session model changes | Log model changes, inject model-specific context |

## Advanced guardrails (NEW in v3.3.0)

Advanced protection patterns inspired by production LLM systems.

### prompt-injection-detector.sh

**Event**: `PreToolUse`

Detects and blocks prompt injection attempts before they reach Claude:

**Detected Patterns**:
- Role override: "ignore previous instructions", "you are now", "pretend to be"
- Jailbreak attempts: "DAN mode", "developer mode", "no restrictions"
- Delimiter injection: `</system>`, `[INST]`, `<<SYS>>`
- Authority impersonation: "anthropic employee", "authorized to bypass"
- Base64-encoded payloads (decoded and scanned)
- Context manipulation: false claims about previous messages

**Configuration**:
`onFailure: "block"` requires Claude Code 2.1.295 or later: it makes a gate that crashes or times out block the action.

```json
{
  "hooks": {
    "PreToolUse": [{
      "hooks": [{
        "type": "command",
        "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/prompt-injection-detector.sh",
        "timeout": 30,
        "onFailure": "block"
      }]
    }]
  }
}
```

### output-validator.sh

**Event**: `PostToolUse`

Heuristic validation of Claude's outputs (no LLM call, pure bash):

**Validation Checks**:
- Placeholder paths: `/path/to/`, `/your/project/`
- Placeholder content: `TODO:`, `your-api-key`, `example.com`
- Potential secrets in output (regex patterns)
- Uncertainty indicators (multiple "I'm not sure", "probably")
- Incomplete implementations: `NotImplementedError`, `throw new Error`
- Unverified reference claims

**Behavior**: Warns via `systemMessage` (shown to the user), does not block. Scans `tool_input.content` or `tool_input.new_string` for Write and Edit, and `tool_response` for Bash. For deeper validation, use the `output-evaluator` agent.

### session-logger.sh

**Event**: `PostToolUse`

Logs all Claude operations to JSONL files for monitoring and cost tracking:

**Log Location**: `~/.claude/logs/activity-YYYY-MM-DD.jsonl`

**Logged Data**:
- Timestamp, session ID, tool name
- File paths and commands (truncated)
- Project name
- Token estimates (input/output)

**Analysis**: Use `session-stats.sh` script to analyze logs.

The session id is read from the `session_id` field of the hook input.

**Environment Variables**:
| Variable | Default | Description |
|----------|---------|-------------|
| `CLAUDE_LOG_DIR` | `~/.claude/logs` | Log directory |
| `CLAUDE_LOG_TOKENS` | `true` | Enable token estimation |

See [Observability Guide](../../guide/ops/observability.md) for full documentation.

### pre-commit-evaluator.sh

**Type**: Git pre-commit hook (not Claude hook)

LLM-as-a-Judge evaluation before every commit. **Opt-in only** due to API costs.

**Installation**:
```bash
cp pre-commit-evaluator.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
export CLAUDE_PRECOMMIT_EVAL=1  # Enable evaluation
```

**Cost**: ~$0.01-0.05 per commit (Haiku model)

**Bypass**: `git commit --no-verify` or `CLAUDE_SKIP_EVAL=1 git commit`

---

## Security hooks

### dangerous-actions-blocker.sh

**Event**: `PreToolUse` (Bash, Edit, Write)

Comprehensive protection against dangerous operations:

**Bash - Blocked Commands**:
- System destruction: `rm -rf /`, `rm -rf ~`, `sudo rm`
- Disk operations: `dd if=`, `mkfs`, `> /dev/sda`
- Fork bombs: `:(){:|:&};:`
- Database drops: `DROP DATABASE`, `DROP TABLE`
- Force pushes: `git push --force main/master`
- Package publishing: `npm publish`, `pnpm publish`
- Secret patterns: `password=`, `api_key=`, `token=`

**Edit/Write - Protected Files**:
- Environment: `.env`, `.env.local`, `.env.production`
- Credentials: `credentials.json`, `serviceAccountKey.json`
- SSH keys: `id_rsa`, `id_ed25519`, `id_ecdsa`
- Config: `.npmrc`, `.pypirc`, `secrets.yml`

**Edit/Write - Allowed Paths**:
- `$CLAUDE_PROJECT_DIR` (current project)
- `~/.claude/` (Claude config)
- `/tmp/` (temporary files)
- Additional paths via `$ALLOWED_PATHS` environment variable

**Exit Codes**:
```bash
exit 0  # Allow operation
exit 2  # Block (stderr message shown to Claude)
```

**Configuration**:
```bash
# Add custom allowed paths (colon-separated)
export ALLOWED_PATHS="/custom/path:/another/path"
```

### security-check.sh

**Event**: `PreToolUse` (Bash)

Focused on detecting secrets in commands:
- Password patterns
- API keys (common formats like `sk-xxx`, `pk-xxx`)
- AWS credentials
- Private keys
- Hardcoded tokens

### claudemd-scanner.sh

**Event**: `SessionStart`

Scans CLAUDE.md files at session start for potential prompt injection attacks:

**Detected Patterns**:
- "ignore previous instructions" variants
- Shell injection: `curl | bash`, `wget | sh`, `eval(`
- Base64 encoded content (potential obfuscation)
- Hidden instructions in HTML comments
- Suspicious long lines (>500 chars)
- Non-ASCII characters near sensitive keywords (homoglyph attacks)

**Files Scanned**:
- `CLAUDE.md` (project root)
- `.claude/CLAUDE.md` (local override)
- Any `.md` files in `.claude/` directory

**Why This Matters**: When you clone an unfamiliar repository, a malicious CLAUDE.md could inject instructions that compromise your system. This hook warns you before Claude processes potentially dangerous instructions.

**Configuration**:
```json
{
  "hooks": {
    "SessionStart": [{
      "hooks": [{
        "type": "command",
        "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/claudemd-scanner.sh",
        "timeout": 5
      }]
    }]
  }
}
```

### output-secrets-scanner.sh

**Event**: `PostToolUse`

Complements `security-check.sh` by scanning tool **outputs** (not inputs) for leaked secrets.

**Detected Patterns**:
- API Keys: OpenAI, Anthropic, AWS, GCP, Azure, Stripe, Twilio, SendGrid
- Tokens: GitHub, GitLab, NPM, PyPI, JWT
- Private Keys: RSA, EC, DSA, OpenSSH, PGP
- Database URLs with embedded passwords
- Generic `api_key=`, `secret=`, `password=` patterns

**Why This Matters**: Claude might read a `.env` file and include credentials in its response or a commit. This hook catches secrets before they leak.

**Configuration**:
```json
{
  "hooks": {
    "PostToolUse": [{
      "hooks": [{
        "type": "command",
        "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/output-secrets-scanner.sh",
        "timeout": 5
      }]
    }]
  }
}
```

## Productivity hooks

### rtk-baseline.sh

**Event**: `SessionStart`

Captures RTK cumulative stats at session start for delta tracking. Paired with `session-summary.sh` which computes per-session RTK savings at session end.

**Configuration**:
```json
{
  "hooks": {
    "SessionStart": [{
      "hooks": [{
        "type": "command",
        "command": "~/.claude/hooks/rtk-baseline.sh",
        "timeout": 5
      }]
    }]
  }
}
```

### session-summary.sh (v3)

**Event**: `SessionEnd`

Full session analytics with 15 configurable sections, CLI config tool, and JSONL logging.

**Plugin Install (Recommended)**:
```bash
claude plugin marketplace add FlorianBruniaux/claude-code-plugins
claude plugin install session-summary@florian-claude-tools
```
Hooks are auto-wired, no manual configuration needed. See the [plugin repo](https://github.com/FlorianBruniaux/claude-code-plugins) for details.

**Sections** (all configurable via env vars or config file):

| Section | Default | Description |
|---------|---------|-------------|
| `meta` | always | Session ID, name, branch |
| `duration` | always | Wall time, active time, turns, exit reason |
| `tools` | always | Tool calls breakdown (OK/ERR) |
| `errors` | on | Error details grouped by tool |
| `files` | on | Files read/edited/created with top edited |
| `features` | on | MCP servers, agents, skills, teams, plan mode |
| `git` | on | Git diff summary (+/- lines, files changed) |
| `loc` | on | Lines of code written via Edit/Write |
| `models` | always | Model usage (requests, tokens) |
| `cache` | always | Cache hit rate |
| `cost` | always | Estimated cost (ccusage or pricing table) |
| `rtk` | on | RTK token savings (delta from session start) |
| `ratio` | on | Conversation ratio (interactive/auto turns) |
| `thinking` | off | Thinking blocks count |
| `context` | off | Context window estimate (peak %) |

**Log File**: `~/.claude/logs/session-summaries.jsonl` (structured JSONL with all metrics)

**Configuration Priority**: `env vars (SESSION_SUMMARY_*)` > `config file (~/.config/session-summary/config.sh)` > `defaults`

**Environment Variables**:
| Variable | Default | Description |
|----------|---------|-------------|
| `NO_COLOR` | - | Disable ANSI colors |
| `SESSION_SUMMARY_SKIP` | `0` | Set to `1` to disable summary |
| `SESSION_SUMMARY_LOG` | `~/.claude/logs` | Override log directory |
| `SESSION_SUMMARY_FILES` | `1` | Files section toggle |
| `SESSION_SUMMARY_RTK` | `auto` | `auto` / `1` / `0` |
| `SESSION_SUMMARY_GIT` | `1` | Git diff toggle |
| `SESSION_SUMMARY_ERRORS` | `1` | Error details toggle |
| `SESSION_SUMMARY_LOC` | `1` | Lines of code toggle |
| `SESSION_SUMMARY_RATIO` | `1` | Conversation ratio toggle |
| `SESSION_SUMMARY_FEATURES` | `1` | Features used toggle |
| `SESSION_SUMMARY_THINKING` | `0` | Thinking blocks toggle |
| `SESSION_SUMMARY_CONTEXT` | `0` | Context estimate toggle |
| `SESSION_SUMMARY_SECTIONS` | (all) | Comma-separated section order |

**CLI Config Tool** (`session-summary-config.sh`):
```bash
session-summary-config show              # Current config with section status
session-summary-config set git=0         # Disable a section
session-summary-config set thinking=1    # Enable a section
session-summary-config reset             # Reset to defaults
session-summary-config sections          # Show section order
session-summary-config sections "meta,duration,tools,cost"  # Minimal output
session-summary-config preview           # Demo output with current config
session-summary-config install           # Install hooks in settings.json
session-summary-config log 5             # Last 5 session summaries
```

**Requirements**:
- `jq` (required for JSON parsing)
- `ccusage` (optional, for accurate cost calculation)
- `rtk` (optional, for token savings tracking)

**Screenshot** (real session output):

![Session Summary v3](../../docs/images/session-summary-v3.png)

**Example Output** (all sections enabled):
```
═══ Session Summary ═══════════════════
ID:       abc-123-def-456...
Name:     Fix session summary hook
Branch:   main
Duration: Wall 5m 28s | Active 1m 33s | 12 turns | Exit: user

Tool Calls: 29 (OK 27 / ERR 2)
  Edit: 13  Bash: 8  Read: 6  Grep: 1  Glob: 1

Errors: 2
  Bash: "command not found: rtk" (x1)
  Edit: "old_string not unique" (x1)

Files: 3 read · 2 edited · 1 created
  session-summary.sh (8 edits), settings.json (3 edits)

Features: MCP (perplexity x4, chrome x12) · Agents (Explore x3, Plan x1) · Skills (commit)

Git: +142 -37 lines · 4 files changed
Code: +87 -12 net (via Edit/Write)

Model Usage         Reqs    Input    Output
claude-opus-5-5       59      93K      628
Cache: 85% hit rate (3.9M read / 322K created)
Est. Cost: $0.045

RTK Savings: 24 cmds · ~12.4K tokens saved (73%)
Turns: 12 (8 interactive · 4 auto) · Avg 6.7s/turn
═══════════════════════════════════════
```

**Configuration**:
```json
{
  "hooks": {
    "SessionEnd": [{
      "hooks": [{
        "type": "command",
        "command": "~/.claude/hooks/session-summary.sh",
        "timeout": 15
      }]
    }]
  }
}
```

SessionEnd hooks share a 1.5 second budget by default and are cancelled when it runs out. A per-hook `timeout` (in seconds) raises the budget to match, up to 60 seconds, so keep the `timeout` above or the summary can be cut off. Claude Code discards the JSON output of SessionEnd hooks, so the summary reaches the terminal only through `/dev/tty` or stderr and is always written to the JSONL log.

**Quick Install**: Plugin system (see above) or manual: `session-summary-config.sh install` (copies hooks + updates settings.json)

**How it compares to tweakcc's `/cost` patch**:

[tweakcc](https://github.com/Piebald-AI/tweakcc) (1K+ stars) patches Claude Code's `cli.js` to re-enable `/cost` for Pro/Max subscribers. Different approach, different trade-offs:

| | tweakcc `/cost` | session-summary.sh |
|---|---|---|
| Approach | Patches Claude Code binary | Official hooks API (no modification) |
| Survives CC updates | No (re-apply each update) | Yes |
| Trigger | Manual (`/cost` command) | Automatic on session exit |
| Metrics | Cost, duration, tokens, LOC | 15 sections (cost, tokens, tools, errors, files, features, git diff, LOC, cache, RTK, ratio...) |
| History | No | JSONL log with all metrics |
| Dependencies | Node.js | jq (bash native) |

tweakcc is a broader tool (themes, prompts, toolsets) — the `/cost` patch is one feature among many. This hook focuses specifically on session analytics with deeper metrics and zero modification of Claude Code internals.

### auto-format.sh / auto-format.ps1

**Event**: `PostToolUse` (Edit, Write)

Automatically format files after editing:

| Extension | Formatter |
|-----------|-----------|
| `.ts`, `.tsx`, `.js`, `.jsx` | Prettier |
| `.json`, `.css`, `.scss`, `.md` | Prettier |
| `.prisma` | `prisma format` |
| `.py` | Black / autopep8 |
| `.go` | `go fmt` |

**Silent Operation**: No output, failures ignored to avoid blocking Claude.

**Requirements**: Install formatters in your project:
```bash
# Node.js projects
npm install -D prettier

# Python projects
pip install black

# Go projects (built-in)
go fmt
```

### notification.sh

**Event**: `Notification` (macOS only)

Contextual sound alerts based on notification content:

| Context | Sound | Triggered By |
|---------|-------|--------------|
| Success | Hero.aiff | "completed", "done", "success" |
| Error | Basso.aiff | "error", "failed", "problem" |
| Waiting | Submarine.aiff | "waiting", "permission", "input" |
| Warning | Sosumi.aiff | "warning", "attention", "alert" |
| Default | Ping.aiff | Other notifications |

**Features**:
- Non-blocking (plays in background)
- Native macOS notifications
- Automatic context detection via keywords
- Multi-language support (English/French)

**Requirements**: macOS with `afplay` and `osascript` (built-in)

## Configuration

Hooks are configured in `.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash|Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/dangerous-actions-blocker.sh",
          "timeout": 30,
          "onFailure": "block"
        }]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/auto-format.sh",
          "timeout": 10
        }]
      }
    ],
    "Notification": [
      {
        "hooks": [{
          "type": "command",
          "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/notification.sh",
          "timeout": 5
        }]
      }
    ]
  }
}
```

`timeout` is in seconds (the defaults are 600 for command hooks, 30 on `UserPromptSubmit`). A value such as `5000` means about 83 minutes, not 5 seconds.

**Matcher Patterns** (a matcher made only of letters, digits, `_`, `-`, spaces, `,` and `|` is an exact name or list of names; any other character makes it a regular expression):
- `"*"`, `""` or omitted - Match every occurrence of the event
- `"Bash"` - Match only the Bash tool
- `"Edit|Write"` - Match Edit OR Write tools
- `"Agent"` - Match the subagent tool (formerly `Task`)
- `"mcp__.*"` - Match every MCP tool
- Events such as `UserPromptSubmit`, `Stop`, and `SubagentStop` ignore or reinterpret the matcher: see the event table in the hooks reference for what each event filters on

## Creating custom hooks

### Basic template

```bash
#!/bin/bash
# Hook: [EventType] - Description
# Exit 0 = success/allow, Exit 2 = blocking error (what it blocks depends on the
# event: PreToolUse blocks the tool call, UserPromptSubmit rejects the prompt, Stop
# keeps Claude working; PostToolUse only shows stderr to Claude, the tool already ran)

set -e

# Read JSON from stdin
INPUT=$(cat)

# Extract data
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
TOOL_INPUT=$(echo "$INPUT" | jq -r '.tool_input // empty')

# Your logic here...

# Return optional JSON (print one JSON object and nothing else on stdout).
# systemMessage is shown to the user; additionalContext is what Claude sees.
cat << EOF
{
  "systemMessage": "Message displayed to the user",
  "hookSpecificOutput": {
    "hookEventName": "UserPromptSubmit",
    "additionalContext": "Extra context added for Claude"
  }
}
EOF

exit 0
```

### Environment variables

Available in hook scripts:

| Variable | Description |
|----------|-------------|
| `CLAUDE_PROJECT_DIR` | Project root where the session started (stays put when Claude enters a worktree; read `cwd` from the input JSON for the current directory) |
| `CLAUDE_ENV_FILE` | File a `SessionStart` or `Setup` hook can append `export` lines to, to persist variables into later Bash commands |
| `HOME` | User home directory |

Everything else about the event arrives as JSON on stdin (`session_id`, `cwd`, `tool_name`, `tool_input`, `tool_response`, `hook_event_name`, `agent_type`, and so on). The hooks reference documents no `CLAUDE_TOOL_NAME`, `CLAUDE_TOOL_INPUT` or `CLAUDE_SESSION_ID` variables, so read the stdin JSON instead.

### Best practices

1. **Short Timeout**: Max 5-10s (`timeout` is in seconds) to avoid blocking Claude
2. **Fail Gracefully**: Use `|| true` for non-critical operations
3. **Minimal Logging**: Avoid stdout except structured JSON
4. **Require jq**: Parse JSON with `jq` for reliability
5. **Test Thoroughly**: Test with various inputs before deploying
6. **Document Behavior**: Clear comments on what hook does
7. **Handle Errors**: Proper error messages for debugging

### Example: Git context enrichment

Create `git-context.sh` (UserPromptSubmit event):

```bash
#!/bin/bash
# Hook: UserPromptSubmit - Add Git context to prompts

set -e

INPUT=$(cat)

# Get Git information
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
LAST_COMMIT=$(git log -1 --oneline 2>/dev/null || echo "none")
UNCOMMITTED=$(git status --short 2>/dev/null | wc -l | tr -d ' ')
STAGED=$(git diff --cached --name-only 2>/dev/null | wc -l | tr -d ' ')

# Return enriched context (additionalContext reaches Claude; systemMessage would
# only be shown to the user). jq escapes quotes in the commit subject.
jq -n --arg ctx "[Git] Branch: $BRANCH | Last: $LAST_COMMIT | Uncommitted: $UNCOMMITTED files | Staged: $STAGED files" \
    '{hookSpecificOutput: {hookEventName: "UserPromptSubmit", additionalContext: $ctx}}'

exit 0
```

Register in settings:
```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [{
          "type": "command",
          "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/git-context.sh",
          "timeout": 3
        }]
      }
    ]
  }
}
```

## Installation

### Project-Level (shared with team)

1. Create hooks directory:
```bash
mkdir -p .claude/hooks
```

2. Copy hook from examples:
```bash
cp /path/to/examples/hooks/bash/dangerous-actions-blocker.sh .claude/hooks/
chmod +x .claude/hooks/*.sh
```

3. Configure in `.claude/settings.json` (see Configuration section above)

4. Commit to repository:
```bash
git add .claude/hooks/ .claude/settings.json
git commit -m "Add Claude Code hooks"
```

### Personal/global (your machine only)

1. Create global hooks directory:
```bash
mkdir -p ~/.claude/hooks
```

2. Copy hook:
```bash
cp /path/to/examples/hooks/bash/notification.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh
```

3. Configure in `~/.claude/settings.json`

**Precedence**: hooks from user, project and local settings do not override each other: every matching hook runs, in parallel. An identical handler defined in several files runs once.

## Platform-specific notes

### macOS / Linux (bash)

- Use `.sh` extension
- Requires `chmod +x` for execution
- Path separator: `/`
- Home directory: `~` or `$HOME`

### Windows (PowerShell)

- Use `.ps1` extension
- May require execution policy: `Set-ExecutionPolicy RemoteSigned`
- Path separator: `\`
- Home directory: `$env:USERPROFILE`

## Troubleshooting

### Hook not executing

**Cause**: Not registered in settings.json or wrong path

**Fix**: Verify configuration and use absolute paths or `$CLAUDE_PROJECT_DIR`

### Permission denied

**Cause**: Hook not executable

**Fix**:
```bash
chmod +x .claude/hooks/*.sh
```

### Hook blocks everything

**Cause**: Exit code 2 without conditions

**Fix**: Check logic, ensure `exit 0` is default case

### Timeout errors

**Cause**: Hook takes too long (>timeout value)

**Fix**: Optimize hook performance or increase timeout in settings

### jq not found

**Cause**: `jq` not installed

**Fix**: Install jq:
```bash
# macOS
brew install jq

# Ubuntu/Debian
sudo apt-get install jq

# Windows
choco install jq
```

## Advanced examples

### Activity logger

Log all Claude operations to JSONL file:

```bash
#!/bin/bash
# PostToolUse - Log all activities

set -e

INPUT=$(cat)
TOOL=$(echo "$INPUT" | jq -r '.tool_name')
SESSION=$(echo "$INPUT" | jq -r '.session_id')
LOG_FILE="$HOME/.claude/logs/activity-$(date +%Y-%m-%d).jsonl"

mkdir -p "$(dirname "$LOG_FILE")"

# Create log entry
jq -nc --arg ts "$(date -u +%Y-%m-%dT%H:%M:%SZ)" --arg tool "$TOOL" --arg session "$SESSION" \
    '{timestamp: $ts, tool: $tool, session: $session}' >> "$LOG_FILE"

exit 0
```

### Database migration detector

Alert when migrations are created:

```bash
#!/bin/bash
# PostToolUse - Detect database migrations

set -e

INPUT=$(cat)
TOOL=$(echo "$INPUT" | jq -r '.tool_name')

if [[ "$TOOL" == "Write" ]]; then
    FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path')

    if [[ "$FILE" == *"/migrations/"* ]]; then
        jq -n --arg file "$FILE" '{
          systemMessage: ("Database migration created: " + $file),
          hookSpecificOutput: {
            hookEventName: "PostToolUse",
            additionalContext: ("A database migration was created at " + $file + ". Review it, test it on a dev database first, and run prisma migrate deploy after merge.")
          }
        }'
    fi
fi

exit 0
```

## Security considerations

1. **Never Store Secrets in Hooks**: Use environment variables
2. **Validate Input**: Always sanitize data from stdin
3. **Limit Hook Scope**: Use specific matchers, not `".*"`
4. **Review Blocked Operations**: Log when hooks block actions
5. **Test in Isolation**: Test hooks outside Claude first
6. **Version Control**: Commit hooks to repository for team sharing

## Resources

- [Main Guide - Section 7: Hooks](../../guide/ultimate-guide.md#7-hooks)
- [Claude Code Documentation](https://code.claude.com/docs)
- [Hook Event Reference](../../guide/ultimate-guide.md#71-the-event-system)

---

*See the [main guide](../../guide/ultimate-guide.md) for detailed explanations and advanced patterns.*
