---
title: "Sandbox Isolation for Coding Agents"
description: "Running Claude Code safely in isolated environments with Docker, native sandbox, and cloud solutions"
tags: [security, sandbox, devops, guide]
---

# Sandbox isolation for coding agents

> **Confidence**: Tier 2 (Official Docker docs + verified vendor documentation)
> **Reading time**: ~10 minutes
> **Scope**: Running Claude Code safely in isolated environments
> **Further reading**: [why isolation, not permissions, is the real security boundary](https://www.florian.bruniaux.com/guides/claude-code-attack-surface/) digs deeper into this exact tradeoff.

---

## TL;DR

| Solution | Isolation | Local/Cloud | Best For |
|----------|-----------|-------------|----------|
| **Docker Sandboxes** | microVM (hypervisor) | Local | Max security, Docker-in-Docker needed |
| **Native CC sandbox** | Process (Seatbelt/bubblewrap) | Local | Lightweight daily dev, trusted code |
| **Fly.io Sprites** | Firecracker microVM | Cloud | API-driven agent workflows |
| **E2B** | Firecracker microVM | Cloud | Multi-framework AI apps |
| **Vercel Sandboxes** | Firecracker microVM | Cloud | Next.js / Vercel ecosystem |
| **Cloudflare Sandbox SDK** | Container | Cloud | Workers-based serverless |
| **agentOS** (Rivet) | V8 isolate + WASM sandbox, no hypervisor | In-process, no cloud account | Node-embedded agents, no provider dependency |
| **just-bash** (Vercel) | None (simulated shell, no VM at all) | In-process, no cloud account | Embedded bash tool, dev/test, demo terminals |

Quick start:

```bash
docker sandbox run claude ~/my-project
```

---

## 1. The problem: Safe autonomy

Claude Code's permission system protects you from unintended actions. But it creates a tension:

- **`--dangerously-skip-permissions`** removes all guardrails: Claude can `rm -rf`, `git push --force`, or `DROP TABLE` without asking. On a bare host, this is dangerous.
- **Permission fatigue**: approving every file edit and shell command slows down autonomous workflows. For large refactors or CI pipelines, interactive approval is impractical.
- **The gap**: How do you run Claude Code autonomously AND safely?

**Answer**: Isolate the execution environment. Let the agent run free inside a sandbox where the blast radius is contained. The sandbox is the security boundary, not the permission system.

---

## 2. Isolation approaches

```mermaid
flowchart TD
    A[Need autonomous Claude Code] --> B{Where?}
    B -->|Local development| C{Docker Desktop available?}
    B -->|CI/CD pipeline| D[Cloud sandbox]
    B -->|Serverless / API| E[Cloudflare Sandbox SDK]
    B -->|Minimal setup| F[Native CC sandbox mode]

    C -->|Yes| G[Docker Sandboxes<br/>microVM isolation]
    C -->|No| F

    D --> H{Preference?}
    H -->|Persistent VMs| I[Fly.io Sprites]
    H -->|Open-source| J[E2B]
    H -->|Vercel ecosystem| K[Vercel Sandboxes]
```

---

## 3. Docker Sandboxes

> **Source**: [docs.docker.com/ai/sandboxes/](https://docs.docker.com/ai/sandboxes/)
> **Requires**: Docker Desktop 4.58+ (macOS or Windows)

Docker Sandboxes run AI coding agents in microVM-based isolation on your local machine. Each sandbox gets its own private Docker daemon and filesystem. Sandboxes do NOT appear in `docker ps` since they are VMs, not containers.

### Quick start

```bash
# Create and run a sandbox with your project
docker sandbox run claude ~/my-project

# Run with autonomous mode (safe inside sandbox)
docker sandbox run claude ~/my-project -- --dangerously-skip-permissions

# Pass a prompt directly
docker sandbox run claude ~/my-project -- "Refactor auth module to use JWT"

# Continue a previous session
docker sandbox run my-sandbox -- --continue
```

### Architecture

```
┌──────────────────────────────────────────────────────────┐
│                     HOST MACHINE                          │
│                                                          │
│  ┌────────────────────────────────────────────────────┐  │
│  │              DOCKER SANDBOX (microVM)               │  │
│  │                                                    │  │
│  │  ┌──────────────┐  ┌───────────────────────────┐  │  │
│  │  │ Claude Code   │  │ Private Docker daemon     │  │  │
│  │  │ (--dsp mode)  │  │ (isolated from host)      │  │  │
│  │  └──────────────┘  └───────────────────────────┘  │  │
│  │                                                    │  │
│  │  ┌──────────────────────────────────────────────┐  │  │
│  │  │ Workspace: ~/my-project (synced with host)   │  │  │
│  │  │ Same absolute path as host                   │  │  │
│  │  └──────────────────────────────────────────────┘  │  │
│  │                                                    │  │
│  │  Base: Ubuntu, Node.js, Python 3, Go, Git,        │  │
│  │        Docker CLI, GitHub CLI, ripgrep, jq         │  │
│  │  User: non-root 'agent' with sudo                 │  │
│  └────────────────────────────────────────────────────┘  │
│                                                          │
│  Host Docker daemon: NOT accessible from sandbox          │
│  Host filesystem: NOT accessible (except workspace)       │
└──────────────────────────────────────────────────────────┘
```

Key properties:
- **Workspace sync**: Host directory mounts at the same absolute path inside the sandbox
- **Full isolation**: Agent cannot access host Docker daemon, host containers, or files outside workspace
- **Private Docker**: Each sandbox has its own Docker daemon for building/running containers
- **Claude runs with `--dangerously-skip-permissions`**: intentional, since the sandbox is the security boundary

### Network policies

Control what the sandbox can access on the network.

```bash
# View network activity
docker sandbox network log my-sandbox

# Set up denylist mode (block all, allow specific)
docker sandbox network proxy my-sandbox \
  --policy deny \
  --allow-host api.anthropic.com \
  --allow-host "*.npmjs.org" \
  --allow-host "*.pypi.org" \
  --allow-host github.com

# Set up allowlist mode (allow all, block specific)
docker sandbox network proxy my-sandbox \
  --policy allow \
  --block-host "*.malicious-domain.com" \
  --block-cidr "192.168.0.0/16"
```

| Mode | Default behavior | Use case |
|------|-----------------|----------|
| **Allowlist** (default) | Permits most traffic, blocks specific destinations | General development |
| **Denylist** | Blocks all traffic, allows only specified destinations | High-security environments |

**Default blocked ranges**: Private CIDRs (`10.0.0.0/8`, `127.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`, `169.254.0.0/16`) and IPv6 equivalents.

**Pattern matching**: Exact (`example.com`), port-specific (`example.com:443`), wildcards (`*.example.com` matches subdomains only). Most specific pattern wins.

**Security caveat**: Domain filtering does not inspect traffic content. Broad allowances (e.g., `github.com`) permit access to user-generated content. HTTPS inspection is not performed in bypass mode.

**Config storage**: Per-sandbox at `~/.docker/sandboxes/vm/[name]/proxy-config.json`. Policies persist across restarts.

### Custom templates

For teams needing reproducible environments with specific tooling:

```dockerfile
FROM docker/sandbox-templates:claude-code

USER root

# Install project-specific dependencies
RUN apt-get update && apt-get install -y \
    postgresql-client \
    redis-tools

# Install global npm packages
RUN npm install -g pnpm turbo

USER agent
```

Build and use:

```bash
# Build the template
docker build -t my-team-sandbox:v1 .

# Create sandbox with custom template
docker sandbox create my-sandbox \
  --template my-team-sandbox:v1 \
  --load-local-template ~/my-project
```

Use custom templates when: team environments, specific tool versions, repeated setups, complex configurations. For simple one-off work, use the defaults and let the agent install what it needs.

### Commands reference

| Command | Description |
|---------|-------------|
| `docker sandbox run <agent> <path>` | Create and start a sandbox |
| `docker sandbox create <name>` | Create without starting |
| `docker sandbox ls` | List all sandboxes |
| `docker sandbox run <name> -- "prompt"` | Pass a prompt |
| `docker sandbox run <name> -- --continue` | Continue previous session |
| `docker sandbox run <name> -- --dsp` | Short for --dangerously-skip-permissions |
| `docker sandbox network proxy <name>` | Configure network policies |
| `docker sandbox network log <name>` | View network activity |

### Authentication

**Option 1: API key (recommended for headless)**

Set `ANTHROPIC_API_KEY` in `~/.bashrc` or `~/.zshrc`. The sandbox daemon reads from these files, not the current shell session. Restart the daemon after changes. Persists across sandbox recreation.

**Option 2: Interactive login (per-session)**

Triggered automatically if no credentials found. Use `/login` inside Claude Code to trigger manually. Authentication does NOT persist when the sandbox is destroyed.

### Supported agents

| Agent | Provider | Status |
|-------|----------|--------|
| Claude Code | Anthropic | Full support |
| Codex CLI | OpenAI | Supported |
| Gemini CLI | Google | Supported |
| cagent | Docker | Supported |
| Kiro | AWS | Supported |

### Limitations

- **macOS and Windows only** for microVM mode. Linux uses legacy container-based sandboxes (Docker Desktop 4.57+).
- **Docker Desktop required**: not available with standalone Docker Engine. Community alternatives like [dclaude](https://github.com/jedi4ever/dclaude) (Patrick Debois) wrap Claude Code in standard Docker containers for Docker Engine-only environments, but use container isolation (not microVM) and mount the host Docker socket, a weaker security boundary.
- **MCP Gateway not yet supported** inside sandboxes.
- **No GPU passthrough**: not suitable for ML training workloads.
- **Workspace sync is one-way**: changes inside the sandbox propagate to the host, but concurrent host edits may conflict.

---

## 4. Native Claude Code sandbox

> **Source**: [code.claude.com/docs/en/sandboxing](https://code.claude.com/docs/en/sandboxing)
> **Requires**: macOS (built-in) or Linux/WSL2 (bubblewrap + socat)
> **Feature**: Claude Code v2.1.0+

Claude Code includes built-in **native sandboxing** using OS-level primitives for process-level isolation. No Docker required.

### Architecture

```
┌──────────────────────────────────────────────────────┐
│                    HOST MACHINE                      │
│                                                      │
│  Claude Code (main process)                          │
│       │                                              │
│       ├─ spawn bash command                          │
│       │                                              │
│       ▼                                              │
│  Sandbox wrapper (Seatbelt/bubblewrap)               │
│       │                                              │
│       ├─ Filesystem: read all, write CWD only        │
│       ├─ Network: SOCKS5 proxy, domain filtering     │
│       ├─ Process: isolated environment               │
│       │                                              │
│       ▼                                              │
│  Command executes with restrictions                  │
│       │                                              │
│       └─ Violations blocked at OS level              │
│                                                      │
└──────────────────────────────────────────────────────┘
```

**Key differences from Docker Sandboxes**:

| Aspect | Native Sandbox | Docker Sandboxes |
|--------|---------------|------------------|
| **Isolation level** | Process (Seatbelt/bubblewrap) | microVM (hypervisor) |
| **Kernel** | Shared with host | Separate kernel per sandbox |
| **Setup** | 0 dependencies (macOS), 2 packages (Linux) | Docker Desktop 4.58+ |
| **Overhead** | Minimal (~1-3% CPU) | Moderate (~5-10% CPU, +200MB RAM) |
| **Docker-in-Docker** | ❌ Not supported | ✅ Private Docker daemon |
| **Use case** | Daily dev, trusted code | Untrusted code, max isolation |

### OS primitives

**macOS**: Uses Seatbelt (TrustedBSD Mandatory Access Control)
- Built-in, works out of the box
- Kernel-level system call filtering

**Linux/WSL2**: Uses bubblewrap (Linux namespaces + seccomp)
- Requires installation: `sudo apt-get install bubblewrap socat`
- Creates isolated namespace per command

**WSL1**: ❌ Not supported (bubblewrap needs kernel features unavailable)

**Windows native**: ❌ Not supported, commands run unsandboxed (use WSL2, or set `failIfUnavailable: true` to refuse to start)

### Quick start

```bash
# Enable sandboxing (interactive menu)
/sandbox

# Linux/WSL2 only: install prerequisites first
sudo apt-get install bubblewrap socat  # Ubuntu/Debian
sudo dnf install bubblewrap socat      # Fedora
```

**Two modes**:

1. **Auto-allow mode**: Bash commands auto-approved if sandboxed (recommended for daily dev; needs `autoAllowBashIfSandboxed: true`, since the default is now `false`)
2. **Regular permissions mode**: All commands require approval (for high-security)

### Configuration example

```json
{
  "sandbox": {
    "enabled": true,
    "failIfUnavailable": true,
    "autoAllowBashIfSandboxed": true,
    "network": {
      "allowedDomains": [
        "api.anthropic.com",
        "registry.npmjs.org",
        "github.com"
      ]
    },
    "credentials": {
      "files": [
        { "path": "~/.ssh", "mode": "deny" },
        { "path": "~/.aws", "mode": "deny" }
      ]
    }
  }
}
```

There is no `network.policy` key; add `"strictAllowlist": true` under `network` to refuse every unlisted host without a prompt. `sandbox.credentials` is the mechanism the sandbox documents for hiding credential files from Bash; see [Native Sandboxing](./sandbox-native.md#default-behavior) for why a `permissions.deny` read rule alone is not enough.

### When to use native vs Docker

**Use Native Sandbox when**:
- ✅ Daily development with trusted team
- ✅ Lightweight setup (no Docker Desktop)
- ✅ Minimal overhead priority
- ✅ Code is mostly trusted
- ✅ Don't need Docker-in-Docker

**Use Docker Sandboxes when**:
- ✅ Running untrusted code
- ✅ Maximum security isolation (kernel exploits protection)
- ✅ Need private Docker daemon inside sandbox
- ✅ Testing AI-generated scripts
- ✅ Production CI/CD with sensitive workloads

**Decision tree**:

```
Daily development?
├─ Trusted code + team → Native Sandbox (lightweight)
└─ Untrusted scripts → Docker Sandboxes (max isolation)

Need Docker inside?
├─ Yes → Docker Sandboxes (only option)
└─ No → Either works, prefer Native for simplicity

Maximum security?
├─ Yes (kernel exploit protection) → Docker Sandboxes
└─ Standard (process isolation OK) → Native Sandbox
```

### Security limitations

**⚠️ Native Sandbox limitations** (see [guide/security/sandbox-native.md](./sandbox-native.md) for details):

1. **Shared kernel**: Vulnerable to kernel exploits (Docker microVM protects against this)
2. **Domain fronting**: CDN-based bypass possible (Cloudflare, Akamai)
3. **Unix sockets**: Can grant unexpected privileges if misconfigured
4. **Filesystem**: Overly broad write permissions enable privilege escalation

**For untrusted code**, Docker Sandboxes provide stronger isolation.

### Open-source runtime

The sandbox implementation is available as an open-source npm package:

```bash
# Use sandbox runtime directly
npx @anthropic-ai/sandbox-runtime <command-to-sandbox>

# Example: sandbox an MCP server
npx @anthropic-ai/sandbox-runtime node mcp-server.js
```

**Repository**: [github.com/anthropics/sandbox-runtime](https://github.com/anthropics/sandbox-runtime)

### Deep dive

For complete technical details, configuration examples, troubleshooting, and security analysis:

→ **[Native Sandboxing Guide](./sandbox-native.md)**

Covers: OS primitives, network proxy architecture, sandbox modes, escape hatch, security limitations, best practices.

---

## 5. Cloud sandboxes landscape

### Fly.io Sprites

> **Source**: [sprites.dev](https://sprites.dev)

Hardware-isolated execution environments built on Firecracker microVMs, by Fly.io.

- **Isolation**: Firecracker microVMs with full hardware isolation
- **Persistence**: Fully mutable ext4 filesystem, automatic 100GB partition
- **Checkpoint/restore**: Live checkpoints in ~300ms (copy-on-write), restore under 1 second
- **HTTP access**: Individual URLs per Sprite, auto-activation on requests (cold-start under 1s)
- **Network**: Layer 3 egress policies, public/private toggles
- **Resources**: Up to 8 CPUs, 16GB RAM per Sprite
- **API**: CLI (`sprite` command), REST API, JavaScript and Go client libraries
- **Pricing**: Pay-per-use ($0.07/CPU-hour, $0.04/GB-hour). $30 trial credits.

### Cloudflare sandbox SDK

> **Source**: [developers.cloudflare.com/sandbox/](https://developers.cloudflare.com/sandbox/)

Secure code execution in isolated containers, built on Cloudflare's Workers platform.

- **Isolation**: Containers (not microVMs) on Cloudflare's serverless runtime
- **Languages**: Python, JavaScript/TypeScript, shell commands
- **Persistence**: R2 bucket mounting as local filesystem paths
- **API**: TypeScript SDK (`getSandbox()`, `exec()`, `runCode()`, file ops, WebSocket)
- **Integration**: Claude generates code, Sandbox executes it, results return as text/visualizations
- **Pricing**: Workers Paid plan required. Based on Containers platform pricing.
- **Tutorial**: [developers.cloudflare.com/sandbox/tutorials/claude-code/](https://developers.cloudflare.com/sandbox/tutorials/claude-code/)

### Vercel sandboxes

> **Source**: [vercel.com/docs/vercel-sandbox/](https://vercel.com/docs/vercel-sandbox/)

Ephemeral Linux microVMs for AI agents and code generation, GA since 2026-01-30.

- **Isolation**: Firecracker microVMs, isolated from env vars, DBs, and cloud resources
- **Performance**: Sub-second initialization, automatic termination on task completion
- **Timeouts**: Default 5 min, Hobby up to 45 min, Pro/Enterprise up to 5 hours
- **SDK**: `Sandbox`, `Command`, `Snapshot` classes. Filesystem snapshots for faster repeated runs.
- **Auth**: Vercel OIDC tokens (recommended) or access tokens for external CI/CD
- **Integration**: Works with Claude's Agent SDK for autonomous agent tasks

### E2B

> **Source**: [e2b.dev](https://e2b.dev)

Open-source sandbox platform for AI agents and LLM applications.

- **Isolation**: Firecracker microVMs (same technology as AWS Lambda)
- **Performance**: ~150ms cold boot, under 25ms standby resume
- **Custom images**: Up to 10GB, boot in under 2 seconds (Blueprints)
- **Snapshots**: Capture and restore full VM state
- **Languages**: Python, JavaScript, Ruby, C++, anything on Linux. LLM-agnostic.
- **Integrations**: LangChain, LangGraph, LlamaIndex, Vercel/Next.js, Ollama
- **Deployment**: Cloud-hosted, BYOC (AWS/GCP/Azure), self-hosted on-premises/VPC
- **Pricing**: Free tier ($100 credits, 1h max), Pro from $150/month (24h max)

### Depot sandboxes

> **Source**: [depot.dev/docs/managed-agents/claude-code-self-hosted](https://depot.dev/docs/managed-agents/claude-code-self-hosted)

Hosted Linux microVMs that can run Claude Code cloud sessions through a [Claude Code self-hosted environment](https://code.claude.com/docs/en/self-hosted-environments), or be controlled directly from a Node.js SDK.

- **Isolation**: One microVM per sandbox, x86-64 or ARM64, with Docker available inside
- **Data flow**: Claude Code and its tools run in the sandbox. Anthropic still provides the model and manages the conversation and session queue.
- **Network**: Claude Code sessions have unrestricted outbound access until an organization owner assigns a [network policy](https://depot.dev/docs/network-policies) to the Claude Code connection (allow or deny by hostname, domain, IP or CIDR). The policy docs do not list an assignment for SDK sandboxes.
- **Persistence**: Snapshots keep files, not running processes or memory. A stopped sandbox cannot be restarted.
- **Limits**: 24-hour maximum lifetime for SDK sandboxes. The Claude Code route needs a Claude Team or Enterprise plan, where self-hosted environments are in public beta.
- **Pricing**: Paid plans from $20/month with 2,000 shared sandbox minutes (counted at 2 vCPUs), then $0.00005 per vCPU-second. 7-day trial, no free tier.

### airgap (MCP execution router)

[airgap v0.3.2](https://github.com/dhruvil-codes/airgap/tree/9ef0df825bfdba7274d06b71f5358797b01fff7a) is a Rust MCP server that sends selected code and commands to GMI Cloud AgentBox (default) or E2B sandboxes. Its optional local Docker backend shares the host kernel.

- **Setup effects**: Claude Code setup adds the broad `mcp__airgap__*` allow rule and, unless disabled, `PreToolUse` (`Bash|PowerShell|Read`) and `PostToolUse` (`*`) hooks. It preserves the permission mode by default. The command-matching host hook is not a security boundary and routing instructions cannot force remote execution. [Pinned setup contract](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/setup.md#claude-code-hook).
- **Data flow**: Snapshots are uploaded unchanged to the selected compute provider; returned logs receive local heuristic redaction. Standalone text scans support local heuristics with optional GMI MaaS classification. `airgap_verify_pr` requires GMI MaaS for redacted PR title/body, audits changed manifests locally, then checks out the selected commit and runs tests in the chosen sandbox. Generic sandbox execution does not automatically run those scans. [Pinned security model](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/security-model.md).
- **Limits**: Scanners and manifest audits are heuristics. Hostile code can forge test output and exit codes, so `verified` is insufficient to make a PR safe. The project documents outbound networking; the reviewed AgentBox/E2B creation requests set no egress policy. Provider isolation, network enforcement and retention are separate dependencies. This is static source evidence, not a backend/network test. The maintainer [reports a GMI HTTP 403 limitation for patch verification](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/validation.md#live-gmi-checks).


### Native Claude Code sandbox mode

> **Source**: [code.claude.com/docs/en/sandboxing](https://code.claude.com/docs/en/sandboxing)

Claude Code's built-in process-level sandboxing (Layer 4 in the [architecture](../core/architecture.md)).

- **No external dependencies**: Works out of the box
- **Process isolation**: Restricts what commands Claude can execute
- **Configurable**: Through the `sandbox` settings key (see [Native Sandbox](./sandbox-native.md))
- **Limitations**: not full VM isolation, shares host kernel and filesystem

Use this when: Docker is unavailable, lightweight isolation is sufficient, or you want defense-in-depth alongside a sandbox.

### agentOS (Rivet): the in-process counter-example

Every vendor above bills through a cloud account. [agentOS](https://agentos-sdk.dev) (`@rivet-dev/agentos`, Apache 2.0, `0.0.1` preview) does not: `npm install` gets a Linux-like VM running inside your own Node process, no microVM to boot, no container to pull, no provider sign-up.

A trusted Rust sidecar owns the kernel (a layered virtual filesystem with overlay and mounts for S3, Google Drive, or a host directory; a virtual process table with real `fork`/`exec`/signals; sockets, pipes, PTY, DNS). No guest syscall reaches the host directly. The untrusted side runs guest JavaScript on native V8 with full JIT, and 42 compiled software packages, including real upstream `git`, `ripgrep`, `sqlite3`, and `duckdb`, run as WASM built against a sysroot the team owns end to end. This is a materially deeper approach than §7b's WebAssembly MCP tool sandboxing below, which scopes a single tool call rather than a near-complete Linux userland.

The differentiator over a plain sandbox is bindings: a host-defined function with a schema appears inside the VM as an ordinary shell command, so an agent calls a company API the same way it calls `ls`, and the credential never enters the VM at all.

Two things to hold onto before treating this as production-ready. First, the vendor's own benchmarks (4.8 ms VM creation, roughly 22 to 131 MB depending on workload, measured on a single i7-12700KF, dated 2026-03-30) are not independently reproduced, and the "92x faster than a cloud microVM" framing compares a V8 isolate start against a full Linux microVM boot, two different things. Second, "VM" is a marketing choice: there is no KVM, no Firecracker, no hardware virtualization anywhere in the stack. The project's own threat model states plainly that the security boundary is the sidecar and executor process, not a hypervisor, solid for ordinary untrusted agent code, weaker than hardware isolation against an attacker hunting a V8 escape. Full evaluation: [`docs/resource-evaluations/agentos-in-process-agent-vm.md`](../../docs/resource-evaluations/agentos-in-process-agent-vm.md).

### just-bash (Vercel): simulate, don't isolate

[just-bash](https://github.com/vercel-labs/just-bash) (`npm install just-bash`, past `3.x`) sits at the other end of the in-process spectrum from agentOS. There is no VM here at all, not even a hypervisor-less one. It is a bash lexer, parser, and interpreter written directly in TypeScript, executing against an in-memory virtual filesystem. Nothing spawns, nothing crosses a process boundary, and the entire security model is ordinary JavaScript containment: a `DefenseInDepthBox` that scopes patches to `Function`, `eval`, `setTimeout`, and `process.*` inside an `AsyncLocalStorage` context, null-prototype objects everywhere a script controls a key (env vars, associative arrays), and configurable resource limits (`maxCallDepth`, `maxSubstitutionDepth`, `maxExecutionTimeMs`, and a dozen more) each mapped to a named attack vector in the project's own `THREAT_MODEL.md`.

Over 90 coreutils-equivalent commands ship built in (`grep`, `sed`, `awk`, `find`, `tar`, `jq`), with Python (CPython via Emscripten), JavaScript (QuickJS), and SQLite (sql.js) available as explicit opt-ins, each documented as added security surface rather than a free feature. Four filesystem backends cover the practical range: in-memory only, copy-on-write over a real directory, direct real-directory read-write, or a mount table combining several. A `Sandbox` class deliberately mirrors the `@vercel/sandbox` API, so a project can start here and swap to a real Vercel Sandbox microVM later without rewriting call sites.

The README says it without hedging: "All execution happens without VM isolation." That is a real trade, not a caveat to skim past. Compared to agentOS's V8-isolate-plus-Rust-sidecar boundary, just-bash offers less containment in exchange for zero moving parts, an auditable-in-an-afternoon codebase, and a shell that runs identically in a browser tab. It fits an embedded bash tool for an agent you already trust to some degree, a test/dev harness, or a live terminal demo, not a boundary against a genuinely adversarial script. One gap worth checking before any commercial use: the repository has no `LICENSE` file at its root despite the README's Apache-2.0 claim. Full evaluation: [`docs/resource-evaluations/just-bash-simulated-shell.md`](../../docs/resource-evaluations/just-bash-simulated-shell.md).

---

## 6. Comparison matrix

| Criterion | Docker Sandboxes | Native CC | Fly.io Sprites | Cloudflare SDK | E2B | Vercel Sandboxes |
|-----------|-----------------|-----------|----------------|----------------|-----|-----------------|
| **Isolation level** | microVM (hypervisor) | Process (Seatbelt/bubblewrap) | Firecracker microVM | Container | Firecracker microVM | Firecracker microVM |
| **Kernel isolation** | ✅ Separate kernel | ❌ Shared kernel | ✅ Separate kernel | Partial | ✅ Separate kernel | ✅ Separate kernel |
| **Runs locally** | Yes | Yes | No (cloud) | No (cloud) | No (cloud) | No (cloud) |
| **Setup** | Docker Desktop 4.58+ | 0 deps (macOS), 2 pkgs (Linux) | API key | Workers Paid | API key | SDK |
| **Docker-in-Docker** | ✅ Private daemon | ❌ Not supported | Yes | No | Yes | Yes |
| **Network control** | Allow/Deny lists | Allow/Deny lists (SOCKS5) | L3 egress policies | Not detailed | Not detailed | Not detailed |
| **Platform** | macOS, Windows (WSL2) | macOS, Linux, WSL2 | Any (API) | Any (Workers) | Any (API/SDK) | Any (SDK) |
| **Overhead** | Moderate (~5-10% CPU) | Minimal (~1-3% CPU) | Cloud | Cloud | Cloud | Cloud |
| **Free tier** | Docker Desktop | Free | $30 credits | Workers Paid | $100 credits | Yes (limited) |
| **Best for** | Max security, Docker needed | Daily dev, trusted code | API-driven agents | Serverless | Multi-framework | Next.js/Vercel |

---

## 7. Safe autonomy workflows

### Pattern: Docker Sandbox + --dangerously-skip-permissions

The recommended pattern for local autonomous development:

```bash
# 1. Create a sandbox with your project
docker sandbox create my-feature ~/my-project

# 2. Configure network (optional, recommended for security)
docker sandbox network proxy my-feature \
  --policy deny \
  --allow-host api.anthropic.com \
  --allow-host "*.npmjs.org" \
  --allow-host github.com

# 3. Run Claude autonomously (safe inside sandbox)
docker sandbox run my-feature -- --dangerously-skip-permissions \
  "Refactor the auth module to use JWT. Run all tests before finishing."

# 4. Review changes on host (workspace syncs automatically)
cd ~/my-project && git diff

# 5. If satisfied, commit. If not, discard or re-run.
git add -A && git commit -m "feat: JWT auth (sandbox-generated)"
```

### Pattern: CI/CD pipeline with sandbox

Sketch for GitHub Actions:

```yaml
jobs:
  agent-task:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Run Claude in E2B sandbox
        uses: e2b-dev/e2b-github-action@v1
        with:
          api-key: ${{ secrets.E2B_API_KEY }}
          command: |
            claude --dangerously-skip-permissions \
              -p "Run the full test suite and fix any failures"
```

For CI/CD, cloud sandboxes (E2B, Vercel, Sprites) are typically better than Docker Sandboxes since they don't require Docker Desktop.

---

## 7b. WebAssembly-based MCP tool sandboxing (experimental)

> **Confidence**: Tier 3, primary sources verified (GitHub repos, Microsoft Open Source Blog). No production deployments confirmed as of June 2026.
> **Maturity**: Experimental. None of the tools listed here are production-ready.

The sandboxing approaches in sections 2–7 isolate where Claude Code *runs*. A separate isolation boundary covers what MCP *tools* can access on the OS when Claude Code calls them. Without this, a compromised or misconfigured MCP server runs with the same OS privileges as your Claude Code process, including unrestricted filesystem read/write and outbound network access.

**An MCP server exposed over HTTP needs the same security posture as any other API you would run in production.** Authentication, authorization, and HTTPS are not optional extras for MCP; they are the baseline. A local MCP server left without authentication, or shipped with unhardened defaults, stays an exploitable attack surface even when the underlying model has no flaw at all. The vulnerability lives in the server's own exposure, not in anything the LLM does.

*Daniel Garnier-Moiroux, Devoxx, 2025 (and Makan Sepehrifar, 2026)*

WebAssembly offers a different model: compile each MCP tool to a `.wasm` component, run it inside a Wasm runtime, and declare capability grants explicitly. The tool gets exactly what you grant, nothing more. The deny-by-default model is enforced at the runtime level rather than relying on the tool's own code.

**A more deterministic alternative is to keep the access decision outside the agent's reasoning loop entirely.** Rather than declaring capabilities inside the tool itself, wrap the agent's access behind an MCP server surrounded by a separate, deterministic access-control layer, with rights scoped precisely through OAuth and fine-grained relationship-based authorization (the OpenFGA model). A compromised or manipulated agent cannot reason its way into broader permissions if it never held the authority to grant itself any in the first place.

*Christoph Bühler, Devoxx, 2026 (and Deepu Sasidharan, 2025)*

### Available tools

| Tool | Role | Maturity |
|------|------|----------|
| [Wassette](https://github.com/microsoft/wassette) (Microsoft) | Runtime that runs MCP servers as Wasm components, YAML-declared capability grants (filesystem paths, network hosts, env vars) | v0.4.0, not production-ready (self-declared) |
| [wasmcp](https://github.com/wasmcp/wasmcp) | Compiles MCP servers to Wasm components with WIT-boundary isolation | Early stage, no enforcement docs |
| [whamm](https://github.com/ejrgilbert/whamm) | DTrace-inspired DSL for Wasm instrumentation and observability | Not a sandbox, observability only |
| [splicer](https://github.com/ejrgilbert/splicer) | Wasm component composition middleware | No MCP integration documented |

**Wassette** is the only tool here that directly addresses the problem. A YAML policy file declares which filesystem paths, network hosts, and environment variables each MCP component can access. The underlying runtime is [Wasmtime](https://wasmtime.dev/), which Microsoft describes as providing "browser-grade isolation." That framing is intentional: modern browsers run untrusted third-party code in Wasm at the same isolation level, which is a meaningful guarantee but not the same as a certified enterprise security boundary.

Note on Wasmtime CVEs: the runtime has a confirmed history of sandbox escape vulnerabilities, including CVE-2026-34971 (Cranelift miscompilation on aarch64 with wasm_memory64 enabled, patched in 36.0.7 / 42.0.2 / 43.0.1). If you evaluate this approach, track [Bytecode Alliance security advisories](https://github.com/bytecodealliance/wasmtime/security/advisories) directly.

### What Wasm sandboxing does not cover

This isolation layer controls OS-level access for MCP tools. It does not provide:

- Token usage metering or cost tracking (use LiteLLM Gateway for this)
- Audit logs or traceability (use OpenTelemetry / Grafana)
- MCP approval workflows across your org (see [enterprise-governance.md §3](./enterprise-governance.md#3-mcp-governance-workflow))

These are complementary controls, not alternatives to each other.

### When to watch this space

If your threat model includes compromised or third-party MCP servers with unpredictable filesystem access, Wasm-based isolation is the right architectural direction. For most teams today, the practical path is the approval workflow in enterprise-governance.md combined with Docker-based environment isolation. Reassess when Wassette publishes a production-ready release.

---

## 8. Anti-patterns

| Anti-pattern | Why it's dangerous | Do instead |
|-------------|-------------------|------------|
| `--dangerously-skip-permissions` without sandbox | Agent has unrestricted access to host filesystem, network, and Docker | Use a sandbox as the security boundary |
| Assuming containers = VMs | Containers share the host kernel. A container escape exposes the host. | Use microVM-based solutions (Docker Sandboxes, E2B, Sprites) for strong isolation |
| Mounting entire filesystem into sandbox | Defeats the purpose of isolation. Agent can access credentials, SSH keys, etc. | Mount only the project workspace directory |
| Allowlisting `*` in network policies | Agent can exfiltrate data to any endpoint | Use denylist mode with explicit allowances |
| Skipping `git diff` review after sandbox run | Autonomous agent may have made unintended changes | Always review diffs before committing sandbox-generated code |
| Using sandbox as excuse to skip code review | Isolation protects the host, not code quality | Sandbox + code review are complementary, not alternatives |

---

## See also

- [AI Design Patterns: Bulkhead](../core/ai-design-patterns.md#bulkhead): subagent context and worktree isolation read as a resilience pattern
- [architecture.md](../core/architecture.md): Layer 4 (Sub-Agent Architecture) and permission model
- [security-hardening.md](./security-hardening.md): MCP vetting, injection defense, CVE tracking
- [code.claude.com/docs/en/sandboxing](https://code.claude.com/docs/en/sandboxing): official Claude Code sandbox docs
- [docs.docker.com/ai/sandboxes/](https://docs.docker.com/ai/sandboxes/): Docker Sandboxes documentation
