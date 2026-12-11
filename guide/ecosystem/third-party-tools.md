---
title: "Claude Code Community Tools: 40+ Extensions for Token Tracking, Context & Orchestration (2026)"
description: "40+ Claude Code extensions verified against public repos, with install commands and when-to-use comparisons: token tracking, context compression, orchestration, security scanning."
tags: [reference, integration, plugin, security]
---

# Claude Code community tools: 40+ extensions

This page catalogs community-built tools that extend Claude Code, organized by use case. Entries were checked against public repositories or package registries at different dates; dated versions, counts and status notes are snapshots, not a current audit of every tool. For each category, the "When to use" comparison explains which tool fits which workflow, because the right choice depends on your stack and constraints, not just star count.

This is not a list of AI tools that complement Claude Code generally. It covers only tools whose primary purpose is extending the Claude Code CLI itself. For broader AI ecosystem coverage, see [AI Ecosystem](./ai-ecosystem.md). For MCP server recommendations, see [MCP Servers Ecosystem](./mcp-servers-ecosystem.md).

These extensions may observe, configure, or coordinate Claude Code, but they do not necessarily own an agent loop. Use the [Agent Harness Map](./agent-harness-landscape.md) for the strict runtime comparison and a wider sourced directory, [Agent Harness Engineering](../core/agent-harness.md) for the layer boundaries, and [Agent Tools: Beyond Claude Code](./agentic-tools.md) for runtime-adjacent frameworks and control planes. Evaluate, observe, and secure an added tool through [Agent Evaluation](../roles/agent-evaluation.md), [Session Observability](../ops/observability.md), and [Security Hardening](../security/security-hardening.md). The [glossary](../core/glossary.md) defines the distinctions.

> **Verification history**: Initial catalog checked in June 2026; selected entries were updated through October 2026. Check each tool's source before installation. 40+ tools across 18 categories.

## Table of contents

1. [About This Page](#about-this-page)
2. [Token & Cost Tracking](#token--cost-tracking)
3. [Context Compression](#context-compression)
4. [Session Management](#session-management)
5. [Configuration Management](#configuration-management)
6. [Security Scanning](#security-scanning)
7. [Configuration Quality](#configuration-quality)
8. [Project Context Bootstrapping](#project-context-bootstrapping)
9. [Engineering Standards Distribution](#engineering-standards-distribution)
10. [Hook Utilities](#hook-utilities)
11. [Terminal Rendering (Mods)](#terminal-rendering-mods)
12. [Alternative UIs](#alternative-uis)
13. [Model Routing](#model-routing)
14. [Multi-Agent Orchestration](#multi-agent-orchestration)
15. [Knowledge Graph](#knowledge-graph)
16. [Plugin Ecosystem](#plugin-ecosystem)
17. [Skills Observability](#skills-observability)
18. [Known Gaps](#known-gaps)
19. [Recommendations by Persona](#recommendations-by-persona)

---

## About this page

This page catalogs **community-built tools that extend Claude Code**. Each tool has been verified against its public repository or package registry. Only tools with a public source (GitHub, npm, PyPI) are included.

**What this page is NOT**:
- Not a list of AI tools that complement Claude Code (see [AI Ecosystem](./ai-ecosystem.md))
- Not DIY monitoring scripts (see [Observability](../ops/observability.md))
- Not MCP server recommendations (see [MCP Servers Ecosystem](./mcp-servers-ecosystem.md))

---

## Token & cost tracking

### ccusage

The most mature cost tracking tool for Claude Code. Parses local session data to produce cost reports by day, month, session, or 5-hour billing window.

| Attribute | Details |
|-----------|---------|
| **Source** | [npm: ccusage](https://www.npmjs.com/package/ccusage) / [ccusage.com](https://ccusage.com) |
| **Install** | `bunx ccusage` (fastest) or `npx ccusage` |
| **Language** | TypeScript (Node.js 18+) |
| **Version** | 18.x (actively maintained) |

**Key features**:

- `ccusage daily` / `ccusage monthly` / `ccusage session` - aggregated cost reports
- `ccusage blocks --live` - real-time monitoring against 5-hour billing windows
- `--breakdown` flag for per-model cost split (Opus/Sonnet/Haiku)
- `--since` / `--until` date filtering
- JSON output (`--json`) for programmatic access
- Offline mode with cached pricing data
- MCP server integration (`@ccusage/mcp`)
- macOS widget (`ccusage-widget`) and [Raycast extension](https://www.raycast.com/nyatinte/ccusage)

**Limitations**: Relies on local JSONL parsing; cost estimates may differ from official Anthropic billing. No team aggregation without manual log merging.

> **Cross-ref**: The main guide covers basic ccusage commands at [ultimate-guide.md Section 2.4](../ultimate-guide.md) (cost monitoring).
> For DIY cost tracking with hooks, see [Observability](../ops/observability.md).

---

### CodeBurn

CodeBurn reads the same `~/.claude/projects/` JSONL session logs as ccusage, but answers a different question. Where ccusage answers "how much did I spend?", CodeBurn answers "what did I spend it on?" by breaking token usage down by turn type and correlating spend with git history via its `yield` command.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: getagentseal/codeburn](https://github.com/getagentseal/codeburn) |
| **Install** | `npm install -g codeburn` or `npx codeburn` |
| **Stars** | 8,100+ (June 2026; third-party indexers may show ~2.7K due to update lag) |
| **Language** | Node.js 22.13+ |
| **Version** | v0.9.13 (June 14, 2026) |
| **Multi-provider** | Claude Code, Codex, Gemini CLI, Cursor, Cline/Roo |

**Key features**:

- `codeburn` - interactive TUI dashboard (last 7 days by default)
- `codeburn today` / `codeburn month` / `codeburn overview` / `codeburn report` - time-scoped summaries
- `codeburn optimize` - scans for waste patterns: retry loops, redundant re-reads, abandoned sessions
- `codeburn compare` - side-by-side model performance breakdown
- `codeburn yield` - correlates sessions with git commits (which sessions shipped code vs. which were abandoned or reverted)
- `codeburn models` - per-model token and cost breakdown
- `codeburn export` - CSV or JSON output
- `codeburn menubar` - macOS menu bar widget (SwiftBar)
- `codeburn plan set [claude-max|claude-pro|custom]` - subscription plan tracking
- MCP server (v0.9.12+): exposes usage and savings data to other agents

**Turn classification**: CodeBurn classifies every turn into 13 categories using local deterministic pattern matching (no LLM calls). Categories include Coding, Debugging, Refactoring, Testing, Exploration, Brainstorming, Planning, Feature Dev, Delegation, Git Ops, and Conversation. The most diagnostic finding in practice: "Conversation" turns (model responding without tool use) often account for 40-56% of session spend. Creator-reported examples include a JWT auth task where 5,200 of 15,600 tokens went to type corrections, and a PostgreSQL migration where 19,400 of 40,700 tokens went to foreign key debugging. These are illustrative data points, not reproducible benchmarks.

**Limitations**: Read-only, so it cannot interrupt a runaway session. Cost estimates use LiteLLM pricing rather than Anthropic billing API data, so figures can differ by $1-2/session from invoices. Format-dependent: an Anthropic JSONL schema change will break parsing until CodeBurn updates. Not listed in the awesome-claude-code registry.

**When to use CodeBurn vs ccusage**: ccusage is the right default for cost monitoring and billing-window tracking. CodeBurn adds forensic analysis: which turn types drive your spend, which sessions produced code that shipped, where retry loops inflate costs. Use both together.

---

### ccburn

A Python TUI for visual token burn-rate tracking. Displays charts showing consumption rate relative to Claude's billing windows.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: JuanjoFuchs/ccburn](https://github.com/JuanjoFuchs/ccburn) / [Blog post](https://juanjofuchs.github.io/ai-development/2026/01/13/introducing-ccburn-visual-token-tracking.html) |
| **Install** | `pip install ccburn` |
| **Language** | Python 3.10+ (Rich + Plotext) |

**Key features**:

- Terminal charts showing token consumption over time
- Burn-rate indicators (on-track / slow-down warnings)
- Compact display mode
- Visual budget tracking against limits

**Limitations**: Python-only ecosystem. Smaller community than ccusage. No MCP integration.

**When to choose ccburn over ccusage**: If you prefer visual burn-rate charts over tabular reports, or if your toolchain is Python-based.

---

### Straude

A social dashboard for tracking and sharing Claude Code (and OpenAI Codex) usage stats. Push your daily token consumption and costs to a public leaderboard to track your streak, weekly spend, and global rank.

| Attribute | Details |
|-----------|---------|
| **Source** | [npm: straude](https://www.npmjs.com/package/straude) |
| **Website** | [straude.com](https://straude.com) |
| **Install** | `npx straude@latest` |
| **Language** | TypeScript (Node.js 18+) |
| **Version** | 0.1.9 (active development, created Feb 2026) |
| **Maintainer** | Community (oscar.hong2015@gmail.com) |

**Key features**:

- `straude`: smart sync, authenticate + push usage in one command
- `straude push --dry-run`: preview what would be submitted without sending
- `straude push --days N`: backfill last N days (max 7)
- `straude status`: streak, weekly spend, token totals, global rank
- Tracks both Claude Code (`ccusage`) and OpenAI Codex (`@ccusage/codex`)

**What is sent to the Straude server**:

Per day: cost in USD, token counts (input/output/cache creation/cache read), model names used (e.g. `claude-sonnet-4-6`), per-model cost breakdown. Plus: a SHA256 hash of the raw data, a random device UUID, and your machine hostname.

Your source code, API keys, and conversation content are **not** accessed or transmitted.

**Security notes**:

- Auth token stored in `~/.straude/config.json` with `0600` permissions (owner-only)
- Project is very young (created 2026-02-18, rapid iteration) and has no public security audit
- Machine hostname is sent as `device_name`
- No published privacy policy as of March 2026
- Use `--dry-run` to verify what would be submitted before your first push

**When to choose Straude over ccusage/ccburn**:

Straude is one of two social tools in this list: it uploads your stats to a shared platform. If you want a leaderboard, streak tracking, or to benchmark your usage against other developers, Straude or viberank (below) both fit; ccusage and ccburn stay local-only with no data-sharing implications.

> **Security reminder**: Before running any community CLI tool with `npx`, review its npm page and source for red flags. For Straude, the compiled source is readable and consistent with its stated purpose. See the [resource evaluation](../../docs/resource-evaluations/straude-evaluation.md) for the full analysis.

---

### viberank

A public leaderboard for AI coding usage, reading the same local `ccusage` data as Straude but scoped wider: submissions come from Claude Code, Codex, Gemini CLI, Copilot, OpenCode, and other tools ccusage tracks, not Claude Code and Codex alone.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: sculptdotfun/viberank](https://github.com/sculptdotfun/viberank) |
| **Website** | [viberank.app](https://viberank.app) |
| **Install** | `npx viberank-cli` |
| **Stars** | 114 (2026-08-24) |
| **License** | MIT |
| **Language** | TypeScript |
| **Created** | July 3, 2025 |

**Key features**:

- Global and per-tool leaderboards (Claude Code, Codex, OpenCode, and more), ranked by measured token spend
- Spend tiers from Spark ($0+) to Supernova ($50K+)
- Verified GitHub profile linking and README badges
- Submission via `npx viberank-cli`, a curl command, or manual web upload
- Publishes aggregate spend distribution through a free JSON API under CC BY 4.0

**What is sent to the viberank server**: aggregate totals only, tokens, cost, dates, and model names, per the CLI's stated behavior. Unlike Straude, no hostname or device UUID.

**When to choose viberank over Straude**: viberank covers more tools than Claude Code and Codex, and its dataset is published openly rather than staying behind the leaderboard UI. Straude adds streak tracking and a workout-app-styled presentation; pick whichever social framing and tool coverage fits.

---

### RTK (Rust Token Killer)

A CLI proxy that filters command outputs **before** they reach Claude's context. 82,094 stars (GitHub API, 2026-09-30), up from 73,531 stars and 4,597 forks on 2026-07-27, 69,042 on 2026-07-07, 24,397 in April 2026, and 446 in February 2026, continuing the same steep growth curve that's worth checking against the full star-history graph before quoting in a high-stakes context.

> **Disclosure**: the author of this guide contributed to RTK early on and remains a supporter, without actively contributing to its code today (not its creator). Independent whole-task measurements are in [context-engineering-tools.md](./context-engineering-tools.md).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: rtk-ai/rtk](https://github.com/rtk-ai/rtk) |
| **Website** | [rtk-ai.app](https://www.rtk-ai.app/) |
| **Install** | `brew install rtk` (recommended by the README), the install script `curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh \| sh`, or `cargo install --git https://github.com/rtk-ai/rtk rtk` (a different "rtk" crate exists on crates.io) |
| **Language** | Rust (standalone binary) |
| **Version** | Latest release v1.2.1 (published 2026-11-19, checked 2026-11-25); the feature list below was written against v0.28.0 |

**Key features**:

- `rtk git log` (92% reduction), `rtk git status` (76% reduction), `rtk git diff` (56% reduction)
- `rtk vitest run`, `rtk prisma`, `rtk pnpm` (70-90% reduction)
- `rtk python pytest`, `rtk mypy`, `rtk go test` (multi-language support)
- `rtk cargo test/build/clippy/nextest` (Rust toolchain)
- `rtk aws`, `rtk psql`, `rtk docker compose`, `rtk gt` (Graphite CLI)
- `rtk wc` - compact word/line/byte counts
- `rtk init --global` - hook-first install with settings.json auto-patch
- `rtk gain` / `rtk gain -p` - token savings analytics (global + per-project)
- **TOML Filter DSL**: add custom output filters for any command without writing Rust, via `.rtk/filters.toml` (project) or `~/.config/rtk/filters.toml` (global), 33+ built-in filters
- `rtk rewrite` - single source of truth for hook command mapping (v0.25.0+, requires `rtk init --global` after upgrade)
- `exclude_commands` config to exclude specific commands from auto-rewriting

**When to choose RTK vs ccusage/ccburn**:

- RTK **reduces** token consumption (preprocessing)
- ccusage/ccburn **monitor** it (postprocessing)
- Use both together for maximum efficiency

**Limitations**: Not suitable for interactive commands or very small outputs (<100 chars).

> **Cross-ref**: Full docs at [ultimate-guide.md Section 9](#command-output-optimization-with-rtk)

#### RTK v1 pipelines

RTK 1.0 expresses what it does as a **pipeline**: a TOML file that says when RTK acts, on what, and what it does. Every built-in behavior is written in that same grammar, and the file is agent-agnostic (RTK translates it for Claude Code, Cursor, Gemini CLI and the other agents set up with `rtk init`). Source: [pipelines overview](https://github.com/rtk-ai/rtk/blob/master/docs/guide/pipelines/overview.md).

**Where a pipeline acts**:

| Place | What RTK can do there | Needs |
|-------|-----------------------|-------|
| `hook`, inside the agent around each tool call | Before a tool runs: rewrite a shell command through `rtk`, refuse the call, or route the work to a cheaper model. After it runs: compress the output before the agent reads it | `rtk init` registers the hooks |
| `proxy`, between the agent and the model provider | Compress blocks already in the conversation and place the cache breakpoint | The separate `rtk-proxy` daemon running |

A pipeline can also carry directives (text put in front of the agent) and tasks (commands that delegate work to a cheaper model, using a model key you provide).

**The default is a no-op**: the overview states that upgrading from RTK 0.51 or earlier needs no migration. `rtk:default` is the previous behavior (the shell-command rewrite, the awareness file, your `filters.toml` and `config.toml`), and `PostToolUse` is registered only if you enable `rtk:posthook`.

**Six built-in pipelines** ([reference pipelines](https://github.com/rtk-ai/rtk/blob/master/docs/guide/pipelines/reference-pipelines.md)): `rtk:default`, `rtk:posthook` (compress every tool's output), `rtk:proxy` (cache alignment in the proxy), `rtk:delegate-reads` (route oversize reads to a cheaper model you configure), `rtk:verbatim-diffs`, `rtk:terse`. Print one with `rtk pipeline show <name>`.

**Working example**: [`opt-in.toml`](https://github.com/rtk-ai/rtk/blob/master/examples/pipelines/opt-in.toml) from the RTK repository turns on post-tool compression and the proxy layer:

```toml
schema_version = 1

[pipeline]
extends = ["rtk:posthook", "rtk:proxy"]
```

Put it in the user pipeline file (`~/.config/rtk/pipeline.toml` on Linux, `~/Library/Application Support/rtk/pipeline.toml` on macOS) or in `.rtk/pipeline.toml` for one project (trust-gated by `rtk init`), then run `rtk init -g` again so the new `PostToolUse` hook is registered. `rtk pipeline validate` prints `hook needed: ...` until you do. `rtk:proxy` also needs the proxy daemon, which `rtk init` offers to install.

**Failure behavior**: per the overview, transform rules fail open (a rule naming an unknown method gets a warning and is skipped), while control rules (deny, route, rewrite) must validate completely or the file is rejected.

**Two editions**: the pipeline engine is BUSL-1.1 and ships only in the default `rtk` download (Apache-2.0 plus BUSL-1.1). The `rtk-oss` download is Apache-2.0 only and has no engine: `rtk pipeline` is absent and a `pipeline.toml` on disk is inert, while the PreToolUse rewrite hook and the command filters behave the same. The two cannot be installed side by side. The BUSL grant allows free production use but not offering RTK as a commercial product or service. Source: [editions and licensing](https://github.com/rtk-ai/rtk/blob/master/docs/guide/resources/editions.md).

**Install from source**: the `proxy/` directory declares its own binary, so a bare `cargo install --git https://github.com/rtk-ai/rtk` aborts with "multiple packages with binaries found: rtk, rtk-proxy". Name the package: `cargo install --git https://github.com/rtk-ai/rtk rtk`. This was reproduced with cargo 1.96.0 on 2026-11-25 (bare form fails with that message). The corrected form was not built to completion.

**Not verified here**: the savings of any pipeline (no independent measurement), the behavior of `rtk:delegate-reads` with a real model key, and the pipeline commands on a live install.

---

### Claude Code usage monitor

Real-time usage monitor with burn-rate predictions and session-level warnings. The highest-starred dedicated monitoring tool for Claude Code as of May 2026, with approximately 7,955 stars (8,540 as of 2026-07-27).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: Maciek-roboblog/Claude-Code-Usage-Monitor](https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor) |
| **Install** | `npx ccusage@latest` (CLI) or web UI (see GitHub) |
| **Stars** | ~7,955 (May 2026) |

**Key features**:

- Tracks token consumption, message counts, and cost over 5-hour session billing windows
- Shows current burn rate and forecasts when the session limit will be reached
- Displays warnings before limits are hit, not after
- Works regardless of billing mode: parses local session files on disk rather than intercepting API traffic, so it covers both API key billing and Claude Max/Pro subscriptions equally

**When to choose over ccusage**: If you primarily want real-time warnings and a burn-rate forecast rather than historical reports and aggregated analytics. Both read the same local session files; the difference is the interface and emphasis.

---

### claude-spend

One-shot spend check for Claude Code sessions. The simplest entry point for occasional cost visibility without setting up a full monitoring dashboard.

| Attribute | Details |
|-----------|---------|
| **Install** | `npx claude-spend` |

**Key features**:

- Single command: no configuration required
- Reads local Claude Code session files (same source as ccusage)
- Shows per-conversation and per-model token consumption

**When to use**: Ad-hoc cost checks without committing to a persistent monitoring setup. For recurring tracking, ccusage provides more depth.

---

### cc-statistics

Cross-agent statistics dashboard that aggregates cost and token data across multiple AI coding tools in a single view.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: androidZzT/cc-statistics](https://github.com/androidZzT/cc-statistics) |
| **Stars** | 109 (GitHub API, 2026-07-07), up from 87 in May 2026, slow steady growth rather than a breakout |

**Key features**:

- Covers Claude Code, Gemini CLI, OpenAI Codex, and Cursor in one dashboard
- Costs, token counts, and efficiency metrics across agents
- Useful for teams running multiple AI tools who want a unified view

**When to use**: If your workflow spans more than one AI coding assistant and you want to compare cost and usage across them.

---

### claude-context-optimizer

Claude Code plugin focused on surfacing where context budget is actually going, rather than just reporting total spend.

| Attribute | Details |
|-----------|---------|
| **Stars** | ~48 (May 2026) |

**Key features**:

- Context heatmaps: visualizes which files and instructions consume the most tokens
- Wasted context detection: flags instructions that rarely influence model output
- Git-aware analysis: cross-references file context consumption against edit frequency to identify high-cost, low-edit files
- ROI reports and budget alerts

**When to use**: When you have a context efficiency problem (context growing too fast, adherence degrading) and need to identify the specific sources, rather than just the total size.

---

### A note on the Layer 4 billing blind spot

API-level gateways (Helicone, Portkey, Langfuse, Bifrost, Compresr) intercept HTTP calls and measure token usage at the API layer. This works well for applications calling the Anthropic API directly. It does not work for Claude Code Max or Pro subscriptions, because Claude Code connects directly to Anthropic servers using subscription credentials rather than an API key. There is no HTTP layer for a gateway to intercept.

All four tools above (Claude Code Usage Monitor, claude-spend, cc-statistics, claude-context-optimizer) work by parsing local session files that Claude Code writes to disk. This approach is billing-mode-agnostic: it works equally on API key billing and on Max/Pro subscriptions. If you are on a Max subscription and your gateway shows zero Claude Code traffic, that is expected behavior, not a misconfiguration.

---

## Context compression

Tools that reduce tokens entering LLM context through compression, lazy-loading, or intelligent filtering, complementary to the tracking tools above.

### lean-ctx

A local-first context compression CLI and MCP server written in Rust. Installs once globally and activates in every Claude Code project without per-project configuration.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: yvgude/lean-ctx](https://github.com/yvgude/lean-ctx) |
| **Install** | `curl -fsSL https://raw.githubusercontent.com/yvgude/lean-ctx/main/skills/lean-ctx/scripts/install.sh \| bash && lean-ctx setup` |
| **Language** | Rust |
| **Stars** | ~1 366 |
| **Version** | v3.6.3 |

**How it works**

lean-ctx registers as a global MCP server (`~/.claude.json`) and installs three hooks in `~/.claude/settings.json` that fire on every tool call:

- `PreToolUse hook redirect`: intercepts native Read calls and routes them to `ctx_read` (AST parsing + file cache)
- `PreToolUse hook rewrite`: routes Bash calls through `ctx_shell` (pattern-based shell compression)
- `PostToolUse / SessionEnd hook observe`: feeds the CCP cross-session memory

**The 4 compression dimensions**

- **File reads with AST parsing**: tree-sitter parses TypeScript, Python, Rust, and 15 other languages. `signatures` mode returns only type and function signatures (no bodies). `map` mode returns exports and dependencies. A 2364-line `schema.prisma` compresses to ~200 tokens. Unchanged files are served from cache at ~13 tokens on re-read.
- **Shell output**: 60+ compression patterns specific to git, cargo, npm, docker, and kubectl. `git log -10 --stat` becomes 10 commit lines plus a single summary.
- **Cross-session memory (CCP: Context Continuity Protocol)**: stores a ~400-token session summary on exit. The next session loads it rather than cold-reading 50,000+ tokens of prior context.
- **Codebase graph**: SQLite-backed dependency graph built from tree-sitter imports/exports across 18 languages. `ctx_overview` uses it to score files by import centrality and surface the most connected modules first.

**Measured benchmarks (TypeScript/T3 monorepo, 2455 files)**

| Metric | Value |
|--------|-------|
| Overall compression rate | 57.8% |
| ctx_read savings rate | 86% |
| ctx_search savings rate | 72% |
| Tokens saved in one day | 1.3M |
| schema.prisma 2364L in signatures mode | ~200 tokens (99%) |
| File re-read (cache hit) | 13 tokens |

Results are lower on Markdown-heavy repos, because the AST parser finds less structure to compress in documentation files than in TypeScript or Rust source.

#### RTK vs lean-ctx: complementary layers

Both tools reduce token consumption but operate at different points in the pipeline and do not conflict:

| Layer | Tool | What it compresses |
|-------|------|--------------------|
| CLI output (shell hook) | RTK | git, cargo, npm, tsc output text |
| File reads (MCP redirect) | lean-ctx | File content via AST + cache |
| Cross-session memory | lean-ctx | Session summaries via CCP |

RTK compresses shell output more aggressively (60-90% savings). lean-ctx's savings come almost entirely from file reads (86% of its total savings on measured sessions). Use both together.

**Monitoring**

```bash
lean-ctx gain           # dashboard: tokens saved, USD, top commands
lean-ctx gain --daily   # day-by-day breakdown
lean-ctx cep            # efficiency score /100 (compression, cache hit rate, consistency)
lean-ctx dashboard      # web UI at localhost:3333
```

A global `/lean-ctx-audit` slash command (`~/.claude/commands/lean-ctx-audit.md`) runs a full audit from within any session. See [context-engineering.md §12](../core/context-engineering.md#12-token-compression-tools) for the full tool comparison and setup guide.

**When to adopt lean-ctx**

Highest value on TypeScript, Rust, or Python projects where large files are read repeatedly within a session, sessions fill context before the task completes, or cross-session memory matters. Less impactful on documentation repos where most files are Markdown.

> **Note**: lean-ctx releases frequently. Run `lean-ctx setup` after upgrades to refresh hook and MCP registration. For shell output filtering only, RTK is the simpler starting point.

---

### tilth

> **Removed in November 2026: do not install.** tilth's maintainer account no longer exists on GitHub. The source repository and the `jahala.github.io` homepage return 404, and on crates.io the `tilth` crate is now owned by a deleted account (`ghost_388354`), so nobody can publish a fix. Because the `jahala` name is free again, a new account could take over the links this entry used to point to. If you installed it, run `cargo uninstall tilth` and remove its MCP server entry (`claude mcp list` shows it). For structural file reads, see [lean-ctx](#lean-ctx) above and Token Savior in [Context Engineering Tools](context-engineering-tools.md#token-savior).

---

### maki

A standalone TUI agent written in Rust (using ratatui) that replaces Claude Code entirely rather than augmenting it. maki is not a Claude Code plugin or MCP add-on; it is an alternative agent with its own interface and context management architecture.

| Attribute | Details |
|-----------|---------|
| **Source** | [github.com/tontinton/maki](https://github.com/tontinton/maki) |
| **Language** | Rust (ratatui TUI) |
| **Architecture** | Standalone agent (replaces Claude Code) |
| **LLM providers** | Anthropic, OpenAI, Google, Copilot, Ollama, Mistral, DeepSeek, OpenRouter |

**Context efficiency tools built into maki**:

The `index` tool: tree-sitter skeleton with exact line ranges. Measured overhead per turn: +59 tokens (the index call itself). Measured saving per turn: -224 tokens on reads. Net: -165 tokens per turn. The maki README notes that bash output is only 12% of total token usage in a typical session, so RTK-style bash compression saves roughly 6% of total cost at best. File reads (65% of total) are where the larger gains are.

The `code_execution` tool: an embedded Python interpreter (monty) that can filter, transform, and aggregate data before it enters the context window. Instead of the model reading a raw file to count something, it writes and runs a script; only the result enters context.

The `task` tool: sub-agent delegation with dynamic model selection (haiku for simple subtasks, sonnet or opus for complex ones), keeping expensive model calls proportional to the reasoning actually required.

**Important distinction**: maki is architecturally separate from Claude Code. You cannot use maki as a Claude Code extension; choosing maki means replacing Claude Code for the sessions where you use it. Teams committed to the Claude Code ecosystem (hooks, skills, CLAUDE.md hierarchy, MCP registry) will not benefit from maki's internal tooling. maki is most relevant if you want a single tool that works across multiple LLM providers or prefer a self-contained Rust binary with no external dependencies.

**When to consider maki**:

- You work across multiple LLM providers and want a single interface
- You want fine-grained context management without installing separate MCP servers
- You are building or experimenting with agent architecture and want access to the internals

**When Claude Code remains the better fit**:

- You rely on Claude Code's hook system, skills, or CLAUDE.md path-scoping
- Your team shares MCP server configurations via `.mcp.json`
- You need Claude-specific features (extended thinking, Projects, memory systems)

---

### mcp2cli

A universal CLI bridge that converts any MCP server, OpenAPI spec, or GraphQL endpoint into shell commands, without injecting tool schemas into the LLM context. The key insight: most MCP clients push the full schema of every registered tool into context on every turn, whether the agent needs it or not. mcp2cli replaces that with lazy loading.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: knowsuchagency/mcp2cli](https://github.com/knowsuchagency/mcp2cli) |
| **Install** | `uvx mcp2cli --help` (no-install) or `uv tool install mcp2cli` |
| **Language** | Python |
| **Stars** | ~1 900 |
| **Status** | Active (Show HN Best of March 2026) |

**How the lazy loading works**:

Instead of injecting full tool schemas (~44 000 tokens for a 43-tool GitHub MCP server), the agent:

1. Calls `mcp2cli --mcp <url> --list` → receives ~16 tokens per tool (name + short description)
2. Calls `mcp2cli --mcp <url> <tool-name> --help` → receives ~120 tokens (full schema, one tool)
3. Executes the tool with the right arguments

Full schemas never enter LLM context unless explicitly requested.

**Benchmarks** (independently reproduced by Firecrawl, Scalekit, CircleCI):

- GitHub MCP server (43 tools), simple task: 44 026 tokens (MCP native) vs 1 365 tokens (gh CLI / mcp2cli pattern), a 32× reduction
- Failure rate on the same tasks: MCP native 28%, CLI pattern 0% (context overflow = missed steps)
- 120 tools, 25 turns: MCP native injects ~362 000 tokens of schemas before any real work starts

**Key features**:

- **Multi-source**: MCP (HTTP/SSE/stdio), OpenAPI specs, GraphQL in one binary
- **Auth**: OAuth 2.1 with PKCE for interactive use, client credentials for CI/CD pipelines, cached token refresh
- **Daemon + connection pooling**: MCP connections take 2-5 seconds cold. The daemon keeps them warm for millisecond-latency reuse.
- **`--toon` format**: token-efficient output encoding that cuts response tokens 40-60% vs plain JSON
- **Semantic exit codes**: `validation_error`, `auth_failure`, `tool_error`, `connection_error`, so shell scripts can branch without text parsing

```bash
# No-install test
uvx mcp2cli --mcp https://mcp.example.com/sse --list

# Execute a tool
mcp2cli --mcp https://mcp.example.com/sse search --query "test"

# Local stdio server
mcp2cli --mcp-stdio "npx @modelcontextprotocol/server-filesystem /tmp" --list

# OpenAPI spec
mcp2cli --spec ./openapi.json --base-url https://api.example.com list-pets

# Reusable config (baked alias)
mcp2cli bake create petstore --spec URL && mcp2cli @petstore --list
```

**When to use mcp2cli**:

- You use MCP servers with many tools (10+) and see context fill with schemas before any real work starts
- You want to debug or test an MCP server from the terminal without standing up a full client
- Your CI/CD pipeline consumes MCP tools programmatically

**When not to use it**:

- Enterprise multi-tenant contexts requiring per-user OAuth and audit logs (native MCP gateways handle this better)
- Agents using well-known native CLIs (gh, git, kubectl): the model knows their interface from training data, no bridge needed
- Fewer than ~10 tools per server: the gain is real but not urgent

> **Naming caution**: at least four unrelated projects share the name "mcp2cli" on GitHub (Python, Go, Bun, and others). The reference implementation for this use case is [knowsuchagency/mcp2cli](https://github.com/knowsuchagency/mcp2cli). Verify the author before installing.

---

## Session management

### claude-code-viewer

A web-based UI for browsing and reading Claude Code conversation history (JSONL files).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: d-kimuson/claude-code-viewer](https://github.com/d-kimuson/claude-code-viewer) / [npm: @kimuson/claude-code-viewer](https://www.npmjs.com/package/@kimuson/claude-code-viewer) |
| **Install** | `npx @kimuson/claude-code-viewer` or `npm install -g @kimuson/claude-code-viewer` |
| **Language** | TypeScript (Node.js 18+) |
| **Version** | 0.5.x |

**Key features**:

- Project browser with session counts and metadata
- Full conversation display with syntax highlighting
- Tool usage results inline
- Real-time updates via Server-Sent Events (auto-refreshes when files change)
- Responsive design (desktop + mobile)

**Limitations**: Read-only (cannot edit or resume sessions). No cost data. Requires existing `~/.claude/projects/` history.

> **Cross-ref**: For session search from the CLI, see [session-search.sh](../../examples/scripts/session-search.sh) in [Observability](../ops/observability.md).

---

### agenttrace

A local TUI and report generator for inspecting AI coding-agent session history. It reads Claude Code JSONL logs alongside Codex CLI, Gemini CLI, Qwen Code, Cline, Aider, Cursor exports, OpenCode/OpenClaw, Hermes Agent, Pi, Oh My Pi, Kimi CLI, Copilot-style logs, and generic JSON/JSONL traces.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: luoyuctl/agenttrace](https://github.com/luoyuctl/agenttrace) |
| **Install** | `brew install luoyuctl/tap/agenttrace` or `go install github.com/luoyuctl/agenttrace/cmd/agenttrace@latest` |
| **Language** | Go |
| **License** | MIT |

**Key features**:

- Local dashboard for historical sessions, sorted by cost, tokens, elapsed time, and health
- Per-session diagnostics for tool failures, latency gaps, retry loops, large parameters, anomalies, and diffs
- JSON, Markdown, and HTML overview output for CI artifacts or team review
- CI gates for average health, critical sessions, and tool failure rate
- Demo mode (`agenttrace --demo`) for evaluating the UI before connecting local logs

**When to choose agenttrace over claude-code-viewer**:

- You need cost, latency, health, and failure diagnostics, not just conversation browsing
- You use multiple coding agents and want one local view across their session logs
- You want exportable reports or CI quality gates from session history

**Limitations**: It is a local inspection/reporting tool, not a live collaborative UI. Cost estimates depend on the model pricing data and token fields available in each agent log format.

---

### deja-vu

A local CLI and MCP server that indexes session transcripts across Claude Code and 48 other AI coding agents (49 total) into a local BM25F search index for cross-session search, uncommitted file recovery, and cross-agent handoffs.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: vshulcz/deja-vu](https://github.com/vshulcz/deja-vu) / [npm: @vshulcz/deja-vu](https://www.npmjs.com/package/@vshulcz/deja-vu) |
| **Install** | `brew install deja-vu && deja install --auto` or `npx -y @vshulcz/deja-vu mcp` |
| **Language** | Go |
| **License** | MIT |

**Key features**:

- Cross-session BM25F search (`deja recall`) and provenance lookup (`deja blame <file>`) across `~/.claude/projects` and 48 other agent transcript formats
- Uncommitted file recovery (`deja restore <file>`): reconstructs file state from Write/Edit tool calls when an agent overwrites uncommitted edits before a commit
- Cross-agent task continuation (`deja handoff --to codex`): extracts task goal, touched files, verification state, and remaining work into a briefing for another agent when hitting a usage limit
- Built-in MCP server (`deja mcp`) and Claude Code hooks (`deja install --auto`)

**When to choose deja-vu over claude-code-viewer or agenttrace**:

- You need to search past sessions from the CLI or expose session memory to Claude Code via MCP
- You want to recover uncommitted file edits from transcript tool calls (`deja restore`) without pre-configuring git checkpoint refs
- You switch between Claude Code, Codex, Cursor, or Gemini CLI mid-task (`deja handoff`)

**Limitations**: Local CLI and MCP tool (no web UI or cost/latency dashboard). `deja restore` only recovers file states that passed through an agent file-write or edit tool call.

---

### ColdMemory

A local-first AI agent memory CLI and stdio MCP server for Markdown notes and repository docs. Instead of embedding chunks into a vector database or running an LLM at ingest time, ColdMemory compiles a local SQLite store with pure Python stdlib and verifies live `file:line` quotes directly from disk on every query.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: ColdStack-dev/coldstack](https://github.com/ColdStack-dev/coldstack) / [PyPI: coldmemory](https://pypi.org/project/coldmemory/0.3.8/) |
| **Install** | `pip install coldmemory`, `brew install coldstack-dev/tap/coldmemory`, or `/plugin marketplace add coldstack-dev/coldstack` then `/plugin install coldmemory@coldstack` |
| **Quick test** | `uvx coldmemory demo` (self-contained temporary store, zero files left behind) |
| **Language** | Python 3.11+ (pure stdlib, `dependencies = []`) |
| **License** | Apache-2.0 |

**Key features**:

- **Live disk grounding**: every query returns `file:line` quotes verified from disk; deleted files are forgotten on the next query
- **Keyed Decision Ledger (`--why-not`)**: records explicit project decisions so current rules override stale log repetition and survive context compaction
- **Low schema overhead**: single-tool MCP mode (`--tools memory_ask`) uses 234 `o200k_base` schema tokens (198 wire tokens) over stdio, with `$0` LLM calls at ingest
- **Secret redaction**: strips detected secrets on ingest before indexing
- **Native Claude Code plugin**: ships `.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`, and `.mcp.json` on `main`, and is listed in the Official MCP Registry (`io.github.coldstack-dev/coldmemory`)

**When to choose ColdMemory over deja-vu or claude-code-viewer**:

- You want grounded retrieval over curated Markdown notes, ADRs, and repository docs rather than raw session transcripts
- You need a strict local-only Python stdlib MCP server with zero runtime dependencies and zero ingest API costs
- You want explicit decision records (`--why-not`) that override conflicting older notes after compaction

**Limitations**: Early release (`v0.3.8`, macOS and Linux only). Indexes local Markdown notes and repository docs rather than passively capturing raw Claude Code UI transcripts without configuration. No web UI or cost/latency dashboard.

---

### Entire CLI

Git-integrated capture of agent sessions, and terminal client of the Entire Git forge.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: entireio/cli](https://github.com/entireio/cli) (MIT) / [docs.entire.com](https://docs.entire.com) / [entire.com](https://entire.com) |
| **Install** | `brew install --cask entireio/tap/entire`, `curl -fsSL https://entire.com/install.sh \| bash`, or `irm https://entire.com/install.ps1 \| iex` on Windows |
| **Language** | Go |
| **Company** | Entire, founded by Thomas Dohmke (ex-GitHub CEO), $60M seed announced February 10, 2026 |
| **Status** | CLI 0.10.x (October 2026). Hosted forge launched October 26, 2026 |

**Key features (local CLI, no account needed):**

- **Session capture**: each commit with agent work gets a checkpoint (prompts, transcript, files touched) linked by an `Entire-Checkpoint` trailer
- **Git-native storage**: one ref per checkpoint under `refs/entire/checkpoints/` (default since CLI 0.10.0; older repos use the `entire/checkpoints/v1` branch). No commit is added to your branch
- **Explain and search**: `entire checkpoint explain`, `entire why`, `entire blame`, `entire search`
- **Cross-agent resume**: `entire session resume <branch>` restores a branch's sessions in your agent
- **Redaction**: secret scanning before each write, user-defined rule packs, optional PII layer
- **Agents**: Claude Code, Codex, Cursor, Copilot CLI, OpenCode, Antigravity, Factory AI Droid, Pi, and more through plugins

**Hosted forge only:** Trails with agent-scored review and merge Gates (human approvals, findings, CI), distributed Git hosting, shared project memory. See [Agent-native Git forges](#agent-native-git-forges-2026).

**Use cases:**

| Scenario | Why Entire CLI |
|----------|---------------|
| **Audit evidence** | Prompts, transcript and files linked to each commit, kept in Git |
| **Multi-agent workflows** | Sessions resumable across agents |
| **Debugging AI decisions** | Trace a line back to its prompt and session |
| **Merge governance** | Gates on Trails (hosted forge) |
| **Team handoffs** | Resume a branch with its sessions |

**vs claude-code-viewer:**

| Feature | claude-code-viewer | Entire CLI |
|---------|-------------------|-----------|
| **Purpose** | Read-only history viewing | Session capture linked to commits + resume |
| **Storage** | Reads local Claude Code logs | Checkpoints pushed with the repository |
| **Context** | Conversation only | Prompts + transcript + files touched |
| **Governance** | No | Merge Gates on the hosted forge |
| **Multi-agent** | No | Yes (cross-agent resume) |
| **Overhead** | None | Checkpoint refs in the repository (measure it) |

**When to choose Entire over claude-code-viewer:**

- ✅ Team needs to share the context behind commits
- ✅ Audit evidence of agent-written code
- ✅ Multi-agent workflows
- ❌ Just want to browse your own history → Use claude-code-viewer (lighter)

**Limitations:**

- Pre-1.0 CLI; the storage format already changed once (branch to refs)
- Transcripts are pushed with the repository: a public repository publishes them unless checkpoints go to a separate private repository (`entire configure --local --checkpoint-remote github:<owner>/<repo>`)
- Shadow branches hold unredacted working-tree snapshots locally
- No SOC 2, ISO 27001, HIPAA or FedRAMP attestation for Entire found on entire.com or docs.entire.com (October 27, 2026)

**Delta vs common existing setups:**

| Need | Typical existing setup | What Entire adds |
|------|----------------------|-----------------|
| Tool call logging | Local JSONL (7-day rotation) | Redacted transcripts kept in Git |
| Human/AI attribution | Nothing | Attribution shown per session on entire.com (hosted) |
| Agent handoffs | Manual context copy | `entire session resume` across agents |
| Inter-dev handoff | Git commits/PRs | Checkpoints pushed with the code |
| Session persistence | Local only, ephemeral | Git-native, shareable |
| Governance | Custom pre-commit hooks | Merge Gates on Trails (hosted forge) |

**Evaluation (spike recommended before team rollout):**

```bash
entire enable  # Install on throwaway branch

# After 2-3 normal sessions:
git for-each-ref refs/entire/checkpoints/ | wc -l   # Checkpoints created
git count-objects -vH                               # Repository growth
time git push                                       # Push overhead → flag if > 5s
ls .git/hooks/                                      # Verify no conflict with existing hooks
```

Stop criteria (example values, adjust to your team): repository growth you cannot absorb, push overhead > 5s, or hook conflicts.

> **Cross-ref**: Full Entire workflow with examples at [AI Traceability Guide](../ops/ai-traceability.md#51-entire-cli). For compliance use cases, see [Security Hardening](../security/security-hardening.md).

---

### Agent-native Git forges (2026)

Coding agents push far more often than people, and several vendors now rebuild Git hosting and code review around that load. Checked October 27, 2026 against each vendor's primary source. All performance figures below are vendor measurements: no independent reproduction was found.

| Product | What it is | Git compatibility | Status |
|---------|-----------|-------------------|--------|
| **[Entire](https://entire.com/blog/the-git-forge-for-agent-human-collaboration)** | Git forge built around agents: Trails replace the pull request, distributed hosting, shared project memory | Standard Git; native hosting or GitHub mirror | Launched October 26, 2026 |
| **[Cursor Origin](https://forum.cursor.com/t/origin-code-hosting/168670)** | Code hosting built into Cursor: repos, browsing, PRs, GitHub sync | Standard Git; GitHub stays source of truth for synced repos | Early beta since August 17, 2026, paid plans only |
| **[Cloudflare Artifacts](https://blog.cloudflare.com/artifacts-git-for-agents-beta/)** | Versioned storage that speaks Git, built to give each agent session its own repo and forks | Git smart HTTP v1/v2, plus REST and Workers APIs | Private beta at launch (April 16, 2026); later status not re-checked |
| **[Anthropic Scion](https://www.anthropic.com/research/redesigning-source-control)** | Anthropic's in-house version control system; Anthropic "fully migrated our monorepo from git in five months" | Diverges from git's protocols; "by no means a suitable replacement for git for general use" | Internal only, described October 13, 2026 |

**Entire forge, in practice:**

- **Trails** score each push with review agents running in sandboxes (Claude Code and Codex under the hood). Findings carry a severity and a suggested fix. Per-repository Gates block the merge until approvals, findings and CI are satisfied. CI results come from Buildkite or Depot
- **Mirror mode** keeps GitHub as the source of truth: clones and fetches come from Entire, pushes are forwarded to GitHub where branch protection and required checks still apply. During a GitHub outage, agents can keep pushing to Entire-native unmirrored branches
- **Regions**: EU (Frankfurt), US (Ohio), Australia (Sydney), India (Mumbai), UK (London) and Singapore, per the [hosting regions page](https://entire.com/regions) effective October 19, 2026
- **Memory**: `entire-graph` builds a local code map with tree-sitter, `entire-brain` links it to past sessions
- **Vendor benchmark**: Entire reports 418 pushes per second against 4.7 for GitHub ("up to 89x"), measured with its own open-source [ForgeMark](https://github.com/entireio/forgemark) tool. Treat it as a storage-path comparison, not a measure of the full review, CI and merge cycle
- **Pricing**: Paid Features consume prepaid credits ([Credit Terms](https://entire.com/credit-terms)); no per-seat price published

**Anthropic Scion, what it shows:** Anthropic reports going from about 2,500 merged changes a day in May 2026 to over 30,000 a day in September, and about 25 million code checkouts a day for CI. Scion creates commits, rebases and merges on the server ("there's nothing to push"), and Anthropic invested in post-merge and pre-deploy testing instead of a global merge lock ("A proper merge queue, for example, doesn't make much sense at agent scale"). These are internal figures. The useful lesson for most teams is the pressure agent volume puts on merge queues and CI, not the tool itself.

**How to choose:**

| Situation | Reasonable first step |
|-----------|----------------------|
| GitHub rate limits or outages slow your agents | Mirror one repository (Entire mirror mode, Origin sync) and keep GitHub as the source of truth |
| Review queue saturated by agent PRs | Trial agent-scored review on one repository before moving hosting |
| Products that create repos for each agent session | Programmable Git storage (Cloudflare Artifacts) |
| Need to leave Git entirely | None of the products above offers this; Scion is internal to Anthropic |

Before adopting any of them, check what you can export besides the Git data: review history, findings, gates and session memory.

> **Evaluation**: [Agent-native Git forges](../../docs/resource-evaluations/agent-native-git-forges.md)

---

## Configuration management

### claude-code-config

A TUI for managing `~/.claude.json` configuration, focused on MCP server management.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: joeyism/claude-code-config](https://github.com/joeyism/claude-code-config) |
| **Install** | `pip install claude-code-config` |
| **Language** | Python (Textual TUI) |

**Key features**:

- Visual MCP server management (add, edit, remove)
- Configuration file editing with validation
- TUI navigation for `~/.claude.json` structure

**Limitations**: Limited to `~/.claude.json` scope. Does not manage `.claude/settings.json`, hooks, or slash commands.

---

### AIBlueprint

A CLI that scaffolds pre-configured Claude Code setups with hooks, commands, statusline, and workflow automation.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: Melvynx/aiblueprint](https://github.com/Melvynx/aiblueprint) |
| **Install** | `npx aiblueprint-cli` |
| **Language** | TypeScript |

**Key features**:

- Pre-built security hooks
- Custom command templates
- Statusline configuration
- Workflow automation presets

**Limitations**: Opinionated configuration choices. Some features require a premium tier. Does not read existing config (scaffolds from scratch).

> **Cross-ref**: For manual Claude Code configuration, see [ultimate-guide.md Section 4](../ultimate-guide.md) (CLAUDE.md, settings, hooks, commands).

---

### Claude Code organizer

A web dashboard and MCP server for organizing Claude Code configs across the full scope hierarchy (Global > Workspace > Project).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: mcpware/claude-code-organizer](https://github.com/mcpware/claude-code-organizer) |
| **Install** | `npx @mcpware/claude-code-organizer` |
| **Language** | JavaScript (vanilla, zero dependencies) |
| **License** | MIT |

**Key features**:

- Scans 11 categories in `~/.claude/`: memories, skills, MCP servers, commands, agents, rules, configs, hooks, plugins, plans, sessions
- Visual scope inheritance tree showing what Claude loads per directory
- Drag-and-drop items between scopes with undo on every action
- Bulk operations (select multiple, move or delete at once)
- Real-time search and filter across all scopes
- MCP server mode (`--mcp`) so Claude can manage its own config programmatically

**Limitations**: No inline editing of config content yet. No Windows support. Dashboard is read-write for memories/skills/MCP but locked for hooks/plugins/configs.

---

## Security scanning

Two complementary layers: tools that audit your Claude Code configuration for misconfigs, hook injection, and MCP risks; and agent-powered scanners that find logic-level vulnerabilities in the application code itself.

### AgentShield

A security scanner that grades your `.claude/` directory on a 0–100 scale (A–F) across 102 rules in 5 categories. Built at the Claude Code Hackathon (Cerebral Valley x Anthropic, Feb 2026).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: affaan-m/agentshield](https://github.com/affaan-m/agentshield) |
| **Install** | `npx ecc-agentshield scan` (zero-install) or `npm install -g ecc-agentshield` |
| **Language** | TypeScript (Node.js) |
| **License** | MIT |
| **Status** | Early-stage (released Feb 2026): rules not independently audited |

**Key features**:

- **5 scan categories**: secrets (14 patterns: `sk-ant-`, `ghp_`, AWS, Stripe…), permissions (wildcard `Bash(*)`, missing deny lists), hooks (34 rules: command injection via `${var}`, data exfiltration, silent errors, reverse shells), MCP servers (23 rules: supply-chain, `npx -y`, remote transport), agents (25 rules: auto-run instructions, hidden Unicode directives, prompt reflection)
- **Auto-fix**: `agentshield scan --fix` replaces hardcoded secrets with env var references
- **Multiple output formats**: terminal (default), JSON (`--format json`), Markdown, self-contained HTML
- **GitHub Action**: posts inline annotations on affected files, emits `score` and `grade` outputs, supports `fail-on-findings` threshold
- **Opus adversarial analysis** (`--opus --stream`): three-agent pipeline (Attacker → Defender → Auditor) using Opus 4.6 for deep threat modeling

```bash
# Scan your Claude Code config (no install required)
npx ecc-agentshield scan

# Auto-fix safe issues
agentshield scan --fix

# JSON output for CI
agentshield scan --format json

# Three-agent adversarial analysis (requires ANTHROPIC_API_KEY — incurs API cost)
agentshield scan --opus --stream
```

**GitHub Action**:

```yaml
- name: AgentShield Security Scan
  uses: affaan-m/agentshield@v1
  with:
    path: "."
    min-severity: "medium"
    fail-on-findings: "true"
```

**`runtimeConfidence` context**: findings are weighted by source: `active-runtime` (full weight) vs `template-example` (0.25x) vs `docs-example` (0.25x), so a large MCP template catalog doesn't inflate the score like dozens of active servers.

**Limitations**:
- Rules are not independently audited; treat the grade as a useful signal, not a compliance certification
- `--opus` mode triggers Opus 4.6 API calls; budget accordingly before enabling in CI
- API surface may evolve; pin to a specific version in production

> **See also**: [Security Hardening guide](../security/security-hardening.md) for manual hook and permission patterns.

### DeepSec

An agent-powered vulnerability scanner from Vercel Labs that finds logic-level security bugs in application code, the kind that regex-based SAST tools miss. Where AgentShield above audits your Claude Code configuration, DeepSec audits the application itself.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: vercel-labs/deepsec](https://github.com/vercel-labs/deepsec) |
| **Install** | `npx deepsec init` (bootstraps a `.deepsec/` directory at repo root) |
| **Language** | TypeScript |
| **License** | Apache 2.0 |
| **Status** | Vercel Labs: experimental, not production-ready |

**How it works**: DeepSec runs a 5-step pipeline. First a fast regex scan identifies sensitive zones (auth flows, crypto calls, user inputs). Then AI agents trace data flows through each candidate file and produce findings. A second agent pass revalidates those findings and consults git history to filter already-patched issues. Final output is structured Markdown or JSON, ready to paste into tickets.

**AI models used**: Claude Opus 4 with extended thinking (default) and GPT-5.5, via your existing Anthropic or OpenAI subscription. Vercel AI Gateway is recommended for production scans.

**False positive rate**: roughly 10–20% after the revalidation step.

```bash
# Initialize at repo root
npx deepsec init
cd .deepsec && pnpm install

# Run the full pipeline
pnpm deepsec scan       # fast regex pass
pnpm deepsec process    # AI agent investigation (slow, costs tokens)
pnpm deepsec triage     # P0/P1/P2 classification
pnpm deepsec revalidate # reduce false positives
pnpm deepsec export --format md-dir --out ./findings

# PR mode: scan only changed files (much cheaper)
pnpm deepsec process --diff

# Distributed mode for large monorepos (Vercel Sandboxes)
pnpm deepsec sandbox process --sandboxes 10 --concurrency 4
```

**When to use it**: DeepSec finds edge cases in authentication conditions and subtle data-flow issues that pattern-based tools won't surface. It's well-suited for a periodic deep audit on critical services or as a `--diff` gate on security-sensitive PRs, not as a per-commit scanner.

**Cost warning**: a full scan on a 50K-line codebase can cost $10–50 in Claude Opus tokens. Large monorepos can reach thousands of dollars. Run `--diff` mode for routine use; reserve full scans for targeted audits.

**Configuration**: create `.deepsec/INFO.md` (50–100 lines) documenting project-specific auth patterns and sensitive zones. Without it, agents reason without context and produce more false positives. A plugin system allows custom regex matchers aligned to your architecture.

**Security posture**: DeepSec has full shell access; treat it like a coding agent. Vercel recommends deploying in Sandbox microVMs (Firecracker) so API keys cannot be exfiltrated from worker processes.

> **See also**: [Vercel blog announcement](https://vercel.com/blog/introducing-deepsec-find-and-fix-vulnerabilities-in-your-code-base) for architecture details and real-world examples.

### SkillSpector

A security scanner from NVIDIA that vets skills before you install them. AgentShield audits your live config; DeepSec audits your application code. SkillSpector fills the gap that neither covers: static analysis of a skill file or repository before it touches your machine.

The motivation is concrete: a 2026 study (Liu et al.) on 42,447 skills from major marketplaces found 26.1% contained at least one vulnerability, and 5.2% showed likely malicious intent. Skills with executable scripts were 2.12x more likely to be vulnerable.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: NVIDIA/SkillSpector](https://github.com/NVIDIA/SkillSpector) |
| **Install** | `uv venv .venv && source .venv/bin/activate && make install` |
| **Language** | Python 3.12+ |
| **License** | Apache 2.0 |
| **Status** | Active (NVIDIA-maintained) |

**Detection coverage**

64 patterns across 16 categories. The categories most relevant to Claude Code users:

- **Prompt injection** (5 patterns): instruction overrides, hidden directives in comments, exfiltration commands, behavior manipulation, harmful content
- **Data exfiltration** (4 patterns): external transmission, env variable harvesting, file system enumeration, context leakage
- **MCP tool poisoning** (4 patterns): hidden instructions in metadata (HTML comments, zero-width chars, base64), unicode deception (homoglyphs, RTL overrides), parameter description injection, description-behavior mismatch
- **Trigger abuse** (3 patterns): overly broad trigger keywords, shadow commands (skill overriding a built-in), keyword baiting
- **Supply chain** (6 patterns): unpinned dependencies, `curl | bash` patterns, obfuscated/encoded execution, live CVE lookup via OSV.dev, abandoned packages, typosquatting
- **Rogue agent** (2 patterns): self-modification at runtime, unauthorized persistence via cron/startup scripts

The SC4 pattern is notable: it queries [OSV.dev](https://osv.dev) in real time to check declared dependencies against the full advisory database. No API key required; results are cached in-memory for 1 hour. Falls back to a static list if the network is unreachable.

**Two-stage pipeline**

Stage 1 is fast static analysis (regex + AST inspection on all files). Stage 2 is optional LLM semantic evaluation that filters false positives and adds human-readable explanations. The LLM prompt includes anti-jailbreak protections to prevent a malicious skill from manipulating its own audit.

```bash
# Scan a local skill directory (static only)
skillspector scan ./my-skill/ --no-llm

# Scan a GitHub repository
skillspector scan https://github.com/user/my-skill

# Scan a single SKILL.md
skillspector scan ./SKILL.md

# With LLM analysis (Anthropic)
export SKILLSPECTOR_PROVIDER=anthropic
export ANTHROPIC_API_KEY=sk-ant-...
skillspector scan ./my-skill/

# JSON output for scripting
skillspector scan ./my-skill/ --no-llm --format json --output report.json

# SARIF for IDE tooling and CI
skillspector scan ./my-skill/ --format sarif --output report.sarif
```

**Risk scoring**: CRITICAL findings add 50 points, HIGH add 25, MEDIUM add 10, LOW add 5. Skills containing executable scripts get a 1.3x multiplier. Scores above 50 trigger a "DO NOT INSTALL" recommendation.

**Docker option** for air-gapped environments or CI without Python:

```bash
docker build -t skillspector .
docker run --rm -v "$PWD:/scan" skillspector scan ./my-skill/ --no-llm
```

**When to use it**: before installing any skill from an unfamiliar source, especially those with executable scripts (`scripts/`, `.sh`, `.py` alongside the SKILL.md). Running with `--no-llm` takes a few seconds and catches the majority of supply-chain and exfiltration patterns. Enable LLM analysis for skills you're considering adding to a shared team setup.

**Reported precision**: ~87% after the LLM revalidation pass. Static-only mode has higher recall but more false positives on legitimate patterns like `subprocess` in build tools.

> **See also**: [NVIDIA SkillSpector README](https://github.com/NVIDIA/SkillSpector) for the full pattern catalog and Docker deployment guide.

---

## Configuration quality

Tools that score, audit, and maintain the quality of existing AI agent configs over time, as opposed to creating them from scratch.

> **Context**: CLAUDE.md is not a one-time artifact. As a codebase evolves, the context it provides to the AI can drift: paths referenced no longer exist, domain knowledge becomes stale, new patterns emerge without being documented. The tools below address this maintenance layer.

### Caliber

A CLI that scores your AI agent config quality (0-100), generates tailored configs from codebase fingerprinting, and detects drift between your code and your CLAUDE.md. Works for Claude Code, Cursor, and Codex.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: rely-ai-org/caliber](https://github.com/rely-ai-org/caliber) |
| **Install** | `npx @rely-ai/caliber score` (zero-install) or `npm install -g @rely-ai/caliber` |
| **Language** | TypeScript (Node.js ≥20) |
| **License** | MIT |
| **Status** | Early-stage (released March 2026): APIs may evolve |

**Key features**:

- **Local scoring**: deterministic 100-point rubric across 6 categories (Existence, Quality, Grounding, Accuracy, Freshness, Bonus), no LLM calls, no API keys required
- **Drift detection**: git-based, detects when code commits outpace config updates; cache invalidates on tree signature or HEAD change
- **Config generation**: codebase fingerprinting (languages, frameworks, deps) → generates CLAUDE.md + MCP suggestions via your existing AI subscription (Claude Code seat, Cursor seat, or API key)
- **Review workflow**: score → propose → diff review → accept/decline → backup to `.caliber/backups/` → `caliber undo`
- **GitHub Action**: posts PR comments with score, grade, delta vs base branch; optional `fail-below` threshold blocks merge

```bash
# Score your current config (read-only, zero install)
npx @rely-ai/caliber score

# Generate or improve configs
npx @rely-ai/caliber init

# Detect drift after code changes
caliber refresh

# GitHub Action (fail PR if score < 75)
# uses: rely-ai-org/caliber@v1
# with: { fail-below: 75 }
```

**Score categories**:

| Category | Max | What it measures |
|----------|-----|-----------------|
| Existence | 25 | CLAUDE.md present, skills, MCP config, cross-platform parity |
| Quality | 25 | Token budget, code blocks, concreteness ratio, no duplicates |
| Grounding | 20 | % of project dirs/files referenced in config |
| Accuracy | 15 | Referenced paths exist on disk, commits since last config update |
| Freshness | 10 | Config staleness vs git history, no secrets |
| Bonus | 7 | Hooks configured, AGENTS.md, learned content present |

**Delta vs other config tools in this section**:

| Need | Existing tool | What Caliber adds |
|------|--------------|-------------------|
| Create config from scratch | AIBlueprint | N/A |
| Audit existing config quality | Nothing | Scored rubric + specific failing checks |
| Detect config drift from code | Nothing | Git-based drift detection |
| Distribute standards at org scale | Packmind | N/A |

**Limitations**: Early-stage tool (March 2026, ~65 stars at time of writing; the project has since rebranded to `ai-setup` under caliber-ai-org and reached 1,223 stars by 2026-07-27). Multi-tool support (Claude Code + Cursor + Codex + Copilot) may produce generically adequate configs rather than deeply Claude Code-specific ones. Scoring rubric is not exposed as a standalone document: the categories are deterministic but not user-visible without reading the source.

**Security note**: `caliber refresh` and `caliber watch` have write access to CLAUDE.md. Same risk class as Packmind: review generated output before accepting, particularly when using external sources (`caliber config`). Treat `.caliber/` config files with the same discipline as a secrets manager.

> **Cross-ref**: For scaffolding a config from scratch, see [AIBlueprint](#aiblueprint). For distributing and enforcing standards at org scale, see [Packmind](#packmind). For manual CLAUDE.md authorship, see [ultimate-guide.md Section 3](#31-memory-files-claudemd).

---

### context-evaluator

An OSS tool by Packmind that evaluates CLAUDE.md and AGENTS.md quality using 17 specialized AI evaluators. Available as a pre-compiled binary or Bun source install. The hosted web app documented by the project was unreachable during the 2026-09-02 check.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: PackmindHub/context-evaluator](https://github.com/PackmindHub/context-evaluator) |
| **Install** | Binary from GitHub Releases, or from source with Bun |
| **Language** | TypeScript (Bun) + React frontend |
| **License** | Apache-2.0 |
| **Status** | Active (Packmind experimental project, 2026) |

**Key features**:

- 17 evaluators split into 13 error types (existing issues) and 4 suggestion types (gaps from codebase analysis): content quality, structure/formatting, command completeness, testing guidance, security awareness, contradictory instructions, outdated paths, and more
- AGENTS.md and CLAUDE.md treated equivalently: works with Claude Code, Cursor, GitHub Copilot, and Codex formats
- Codebase fingerprinting: CLOC + folder analysis + config file detection runs first, so each evaluator prompt includes the project's actual languages, frameworks, and key folders. Issues are project-specific, not generic.
- **Unified mode**: when all files fit under 100K tokens, one agent evaluates them together and can detect cross-file contradictions. Above the threshold, agents run independently per file.
- **Automated remediation**: select issues from the web UI, choose a target format (Claude Code, Cursor, GitHub Copilot, Cursor), and the AI generates a `.patch` file. Apply manually with `git apply remediation.patch`. No changes committed without review.
- Multiple AI providers: Claude Code (default), Cursor, OpenCode, GitHub Copilot, OpenAI Codex

**Delta vs Caliber**:

| Feature | Caliber | context-evaluator |
|---------|---------|-------------------|
| No AI provider required | Yes (deterministic) | No (requires AI CLI) |
| Scoring rubric (0-100) | Yes | No |
| Git drift detection | Yes | No |
| LLM-based content review | No | Yes (17 evaluators) |
| Cross-file contradiction detection | No | Yes (unified mode) |
| Automated remediation (patch file) | No | Yes |
| Hosted web version | No | Documented upstream, but unreachable during the 2026-09-02 check |

**When to choose context-evaluator**:

- You want LLM-graded feedback on your CLAUDE.md's actual content, not a structural rubric
- Your config may have contradictory instructions, stale paths, or missing framework conventions that a deterministic score would not catch
- You want automated remediation with a reviewable diff (not an in-place rewrite)

**When to choose Caliber instead**:

- You need zero-LLM scoring for CI gates (`fail-below` threshold)
- You want git-based drift detection as code evolves

**Limitations**: Requires an AI provider with CLI access. Processing takes 1-3 minutes. No deterministic score for CI. No git drift detection.

> **Cross-ref**: For deterministic config scoring, see [Caliber](#caliber). For config generation from scratch, see [AIBlueprint](#aiblueprint). The Runtime Prompt Logging and Adaptive Unified/Parallel Mode patterns from this tool's source are documented in [Skill Design Patterns](../core/skill-design-patterns.md).

---

## Project context Bootstrapping

Tools that compile structured codebase knowledge before a Claude Code session starts, so the AI understands routes, schema, dependencies, and high-impact files from the first message, without spending tokens on file exploration.

> **Context**: Claude Code explores a codebase by calling Glob, Grep, and Read. On large projects, this costs thousands of tokens before any real work begins. The tools below pre-compile that exploration into a single structured artifact (or a set of targeted wiki articles) that Claude reads once at session start. Think of it as "loading the project into RAM before the session opens."

### codesight

A zero-dependency CLI that analyzes a codebase via AST and generates structured context maps for Claude Code and other AI tools. Saves 7-12x tokens on base scan compared to manual file exploration; up to 83-131x with targeted wiki queries (self-reported on 3 production projects).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: Houseofmvps/codesight](https://github.com/Houseofmvps/codesight) |
| **Install** | `npx codesight` (zero dependencies, zero config) |
| **Language** | TypeScript, borrows the TS compiler from your project when present |
| **License** | MIT |
| **Status** | Early-stage (released April 2026, ~386 stars at time of writing, 1,253 as of 2026-07-27), APIs may evolve |

**Core commands**:

```bash
# Scan current project — generates .codesight/ folder
npx codesight

# Generate wiki knowledge base (.codesight/wiki/) — targeted articles per topic
npx codesight --wiki

# Generate CLAUDE.md, .cursorrules, codex.md, AGENTS.md from project scan
npx codesight --init

# Show blast radius for a file (all files transitively affected by changing it)
npx codesight --blast src/lib/db.ts

# Start as MCP server (11 tools) — Claude calls it on demand
npx codesight --mcp

# Generate optimized config file for a specific AI tool
npx codesight --profile claude-code

# Watch mode — rescans on file changes
npx codesight --watch

# Open interactive HTML report in browser
npx codesight --open
```

**What gets generated**:

| File | Content |
|------|---------|
| `.codesight/CODESIGHT.md` | Combined context map: one file with full project understanding |
| `.codesight/routes.md` | Every API route with method, path, params, and what it touches (auth, db, cache, payments) |
| `.codesight/schema.md` | Every database model with fields, types, primary keys, foreign keys, relations |
| `.codesight/graph.md` | Import graph: which files import what, which files break the most things if changed |
| `.codesight/middleware.md` | Auth, rate limiting, CORS, validation, logging, error handlers |
| `.codesight/config.md` | Every env var (required vs default), config files, key dependencies |
| `.codesight/wiki/` | Persistent knowledge base: one article per topic (`auth.md`, `database.md`, `payments.md`, etc.) |

**Detection coverage**:

- Routes: 25+ frameworks auto-detected (Express, Hono, Fastify, NestJS, tRPC, FastAPI, and more)
- Schema: 10 ORMs (Drizzle, Prisma, TypeORM, Mongoose, SQLAlchemy, ActiveRecord, Ecto, Eloquent, Entity Framework, Sequelize)
- Components: React, Vue, Svelte, Flutter, SwiftUI
- Languages: TypeScript (full AST), JavaScript, Python, Go, Ruby, Elixir, Java, Kotlin, Rust, PHP, Dart, Swift, C# (regex fallback for non-TS)

**MCP integration**: once configured, Claude calls it directly without running `npx`:

```json
{
  "mcpServers": {
    "codesight": {
      "command": "npx",
      "args": ["codesight", "--mcp"]
    }
  }
}
```

Available MCP tools: `codesight_scan`, `codesight_get_wiki_index`, `codesight_get_wiki_article`, `codesight_get_routes`, `codesight_get_schema`, `codesight_get_blast_radius`, `codesight_get_hot_files`, `codesight_get_env`, `codesight_get_summary`, `codesight_lint_wiki`, `codesight_refresh`.

**How the wiki reduces token usage**:

| Question | Without wiki | With wiki |
|----------|-------------|-----------|
| "How does auth work?" | ~12K tokens (8+ file reads) | ~300 tokens (`auth.md`) |
| "What models exist?" | ~5K tokens (full CODESIGHT.md) | ~400 tokens (`database.md`) |
| New session start | ~5K tokens (full reload) | ~200 tokens (`index.md`) |

**At what scale to switch from CODESIGHT.md to wiki**: on small to medium projects (under ~1,500 files), loading `CODESIGHT.md` at session start via CLAUDE.md is practical. On large projects (a 1,700-file Next.js + tRPC monorepo generates a 35K-token CODESIGHT.md), loading the full file becomes counterproductive. Use `--wiki` + MCP server instead: Claude pulls one targeted article (~200-400 tokens) per question rather than loading the entire map upfront.

**Limitations and caveats**:

- Benchmarks are self-reported on 3 production projects, with no independent verification at time of writing
- AST precision applies to TypeScript only; other languages use regex-based fallback
- `--init` generates a CLAUDE.md automatically; it can overwrite an existing one. Back up your CLAUDE.md before running this on a project with an established config
- Early-stage tool (April 2026): API surface may change across releases
- MongoDB projects correctly report 0 schema models (no SQL ORM declarations)
- Cloudflare Workers using raw HTTP handlers (no recognized framework) report 0 routes: the worker runtime falls outside the 25+ supported framework list
- Next.js App Router projects report 0 routes: file-based routing has no explicit route declarations for static analysis to parse; routes are inferred from file paths, not code patterns
- Rust projects produce near-empty output: no AST support, regex fallback captures only top-level module imports (`src/main.rs` → `mod X`); routes, structs, and business logic are invisible. Not useful on Rust codebases

**CI integration** (keeps context fresh on every push):

```yaml
name: codesight
on: [push]
jobs:
  scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: npm install -g codesight && codesight
      - uses: actions/upload-artifact@v4
        with:
          name: codesight
          path: .codesight/
```

> **Cross-ref**: For CLAUDE.md manual authorship and path-scoping, see [ultimate-guide.md Section 3](../ultimate-guide.md). For context window management strategies, see [context-engineering-tools.md](./context-engineering-tools.md). For MCP server configuration, see [mcp-servers-ecosystem.md](./mcp-servers-ecosystem.md).

---

## Engineering standards distribution

Tools that solve the organizational-scale problem: keeping engineering standards in sync across dozens of repositories and multiple AI coding agents.

> **Context**: The guide covers CLAUDE.md authorship at the project level (Section 3 in the Ultimate Guide). The tools below address the next level: distributing and maintaining those standards across an entire engineering org.

### Packmind

An open-source "ContextOps" platform (Packmind's term for treating engineering context as a managed artifact with a lifecycle). Captures standards once, distributes as AI-readable context to every AI coding agent the team uses.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: PackmindHub/packmind](https://github.com/PackmindHub/packmind) |
| **Install** | `npx @packmind/cli init` |
| **License** | Apache-2.0 (CLI); SaaS layer at packmind.com (pricing unspecified) |
| **Self-hosted** | Docker / Kubernetes |
| **Language** | TypeScript |

**Key features**:

- Single playbook → generates `CLAUDE.md` + slash commands + skills for Claude Code, `.cursor/rules/*.mdc` for Cursor, `.github/copilot-instructions.md` for Copilot, `AGENTS.md` for generic agents
- MCP server: create and manage standards directly from within a Claude Code session
- Continuous learning loop (claimed): bug fixed → root cause captured via Skill+MCP → playbook update proposed → human validates → distributed across repos
- Knowledge ingestion from team tools via MCP servers: GitHub PR comments, Slack, Jira, GitLab MRs, Confluence, Notion ([demo use cases](https://github.com/PackmindHub/demo-use-case-skills))

**Mental model**: Think of Packmind as the org-level version of the `.claude/rules/` modular pattern. Where `.claude/rules/*.md` keeps a single project consistent, Packmind keeps 40 repositories consistent, and syncs to every AI tool the team uses, not just Claude Code.

**Security note**: Centralizing CLAUDE.md distribution means a compromised Packmind repository can propagate malicious instructions to every developer's AI session simultaneously. Treat the Packmind configuration as a sensitive artifact, apply the same access controls as you would a secrets manager, and review proposed playbook updates carefully before merging.

> **Cross-ref**: For CLAUDE.md authorship at project scale, see [Section 3.5 - Team Configuration at Scale](#35-team-configuration-at-scale). For the Packmind MCP server, see [mcp-servers-ecosystem.md - Orchestration](./mcp-servers-ecosystem.md#orchestration).

---

## Hook utilities

Tools that extend Claude Code's hook system with additional logic, conditional execution, or automation patterns. For DIY hook examples, see [the hooks section in the ultimate guide](../ultimate-guide.md).

### gitdiff-watcher

A Stop hook utility that enforces quality gates before Claude hands back control. Runs shell commands (build, tests, linting) only when relevant files have changed, making CLAUDE.md quality rules deterministic.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: fcamblor/gitdiff-watcher](https://github.com/fcamblor/gitdiff-watcher) |
| **Install** | `npx @fcamblor/gitdiff-watcher@0.1.0` (no global install needed) |
| **Language** | Node.js |
| **Version** | 0.1.0: work in progress, APIs may change |
| **Author** | Florian Camblor |

**The problem it solves**: CLAUDE.md rules like "tests must pass before handoff" are non-deterministic. As context grows, these rules compete with recent tool outputs for the model's attention and can be deprioritized, so Claude sometimes returns control with broken code even when the rule is explicit. A Stop hook runs outside the LLM context, making it structurally impossible to skip.

**How it works**:

1. Takes a glob pattern (`--on`) and one or more shell commands (`--exec`)
2. On each Stop event, SHA-256 hashes all files matching the glob that appear in `git diff` (staged + unstaged)
3. Compares against the previous snapshot stored in `.claude/gitdiff-watcher.state.local.json`
4. If no relevant changes: exits 0 silently (no command runs)
5. If changes detected: runs all `--exec` commands
6. If any command fails (exit code 2): Claude receives the stderr and retries; the snapshot is NOT updated, so the check runs again next turn
7. On full success: updates the snapshot

**Example configuration** (`.claude/settings.json`):

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "npx @fcamblor/gitdiff-watcher@0.1.0 --on 'src/**/*.{ts,tsx}' --exec 'npm run build'",
            "timeout": 300,
            "statusMessage": "Checking TypeScript build..."
          },
          {
            "type": "command",
            "command": "npx @fcamblor/gitdiff-watcher@0.1.0 --on 'src/**/*.{ts,tsx}' --exec 'npm test -- --passWithNoTests'",
            "timeout": 300,
            "statusMessage": "Checking tests..."
          }
        ]
      }
    ]
  }
}
```

Multiple hooks run in parallel (Claude Code spawns one subagent per hook entry).

**Key behaviors**:

- **Conditional**: only fires when matching files changed, so there's no wasted CI time on unrelated edits
- **Retry-safe**: failed runs preserve the snapshot, so the same check runs on the next attempt
- **Parallel**: multiple `--exec` commands within one hook entry run sequentially; use separate hook entries for parallel execution
- **Silent on no-op**: exits 0 without output when no relevant changes are detected

**Limitations**:

- v0.1.0 (explicitly "work in progress"), CLI options and state file format may change
- Uses `git diff (staged + unstaged)` for file detection, so files not tracked by git are not visible to the watcher
- Retry loops: a misconfigured check that always fails will cause Claude to retry indefinitely; add a `--exec-timeout` and ensure your commands have correct exit codes
- Each Stop hook failure starts a new Claude turn, consuming context. Near the 200K limit, repeated failures accelerate context consumption

**When to use gitdiff-watcher vs a native Stop hook**:

The same quality gate can be written in ~20 lines of bash without gitdiff-watcher. Use gitdiff-watcher when you want the file-change conditional logic and state persistence without writing it yourself, or when you need parallel checks across a polyglot codebase (e.g., TypeScript build + Kotlin tests simultaneously).

> **Cross-ref**: Stop hook mechanics at [ultimate-guide.md hooks section](../ultimate-guide.md). For PostToolUse build checks (fires after every file edit, not at handoff), see the hooks section example at line ~8262.

---

## Terminal rendering (mods)

Claude Code 2.1.287 added [mods](../ultimate-guide.md#claude-mods-v21287): plugins whose handlers run inside Claude Code and can redraw what it shows. A rendering mod keeps Claude Code's own terminal interface and changes how replies look. That is the difference with the [alternative UIs](#alternative-uis) below, which replace the interface. Disabling the mod's plugin in `/plugin` brings back the default renderer.

### prismantis

A Claude Code mod that redraws replies in the terminal: colored tables, syntax-highlighted code, mermaid diagrams and charts, text figures, and copy buttons on each block. It also redraws tool rows (edits become diff cards), slash-command output and your own prompts. The author of this guide uses it and recommends it.

| Attribute | Details |
|-----------|---------|
| **Source** | [NahumLitvin/prismantis on GitHub](https://github.com/NahumLitvin/prismantis), and the maintainer's launch post [prismantis: real charts, tables and code in Claude Code's terminal](https://www.catchkill9.dev/posts/prismantis.html) |
| **Version** | 0.38.2 (October 30, 2026), 64 GitHub releases since October 2, 2026 |
| **Requires** | Claude Code 2.1.287 or later |
| **License** | MIT |
| **Signals** | 266 stars and 24 contributors on October 31, 2026; listed in Awesome Claude Code ([notification issue #209](https://github.com/NahumLitvin/prismantis/issues/209), October 18, 2026) |
| **Tested on** | macOS terminal by hand, per the README; CI runs the tests on macOS, Linux and Windows. The Desktop app, VS Code and mobile are not checked by hand yet |

**Install** (inside Claude Code):

```text
/plugin marketplace add NahumLitvin/prismantis
/plugin install prismantis@prismantis
```

Then `/prismantis setup` walks you through the theme and styles with drawn previews, `/prismantis demo` tours the main features, and `/prismantis theme <name>` switches between the 17 themes (16 palettes plus `mono`).

**Update** (from a shell), then run `/reload` in every open session, since a session keeps the version it loaded:

```bash
claude plugin marketplace update prismantis && claude plugin update prismantis@prismantis
```

**Configure** through the prismantis rows in `/config`, or under `pluginConfigs` in `~/.claude/settings.json`, then `/reload`. Project settings are not read for plugin options, so a value applies to every project.

#### Copying output to Slack, GitHub or a doc

| Block | Button | What lands on the clipboard |
|-------|--------|-----------------------------|
| Table | `⧉ md` | The original Markdown |
| Table | `⧉ art` | A boxed text table that pastes well into Slack |
| Table | `⧉ html` | A formatted table plus a tab-separated copy. Local macOS terminal, or a Linux graphical session with CopyQ running |
| Table, diagram, figure | `▣ png` | A PNG of the drawn art, in a local macOS or Windows terminal |
| Diagram, figure | `⧉ source` / `⧉ art` | The mermaid or figure source, or the drawn text |
| Code, list, quote | `[ ⧉ copy ]` | Code without its fences, a list as Markdown, a quote without its `> ` markers |
| Reply with several blocks | `⧉ copy reply` | The whole reply as Claude wrote it |

Without a mouse, `/prismantis copy` copies the last reply and `/prismantis copy code` its last code block. Use the commands in terminals that copy on select (the README names Warp), where clicking a button can grab the word "copy" instead.

Selecting a list with the mouse used to copy the drawn `•` and `◦` glyphs, which Slack displays as text rather than as a list. Since 0.38.0, `listMarker: dash` draws `-` at every level, so a selected list pastes as a Markdown list. Numbered lists keep their numbers.

```json
{
  "pluginConfigs": {
    "prismantis@prismantis": {
      "options": { "listMarker": "dash" }
    }
  }
}
```

#### What `diagramHints` costs, and when to turn it off

Claude rarely writes a chart unless it knows the terminal can draw one. With `diagramHints` on, the default, prismantis attaches a note that only the model reads to each prompt you type and to each prompt another plugin sends. The note says which elements render, asks for commands in fenced blocks, and explains when a figure works better than a mermaid diagram. The README puts it at about 630 tokens per prompt, and about 710 with `latex` on, counted with Claude's tokenizer. These are the maintainer's figures; this guide has not measured them. The note is skipped for the first prompt of a headless `claude -p` run and for background notifications.

The note changes what Claude writes, not only what it costs. Turn it off with `"diagramHints": false` and `/reload` when:

- You draft text to paste elsewhere (a Slack message, a PR description, an email). Mermaid blocks and figures arrive there as source, and `⧉ art` or `▣ png` only help one block at a time.
- The per-prompt overhead matters more to you than the pictures, for example in long sessions where you watch context usage.

Rendering stays on without the hints: tables, code and any diagram Claude still writes are drawn as before. Because plugin options are read from user settings only, the switch applies to every project until you turn it back on.

#### Security

A mod is unsandboxed code running in Claude Code's process (see the security note in the [mods section of the main guide](../ultimate-guide.md#claude-mods-v21287)). The README states that prismantis makes no network calls and starts a program only for the `⧉ html` and `▣ png` clipboard helper, on a click, and for the LaTeX renderer when `latex` is on. To check what a version declares before installing it:

```bash
git clone https://github.com/NahumLitvin/prismantis
claude plugin validate ./prismantis
```

On commit `dc51f35` (v0.38.2), validation passed. The `calls:` line listed `$.process.run` through the clipboard helper and the LaTeX typesetter, the `hooks:` line included `tool.call` and `prompt.submit`, and `env writes:` was empty. A text search of the shipped `hooks/` code for `fetch`, `http`, `https`, `net` and `WebSocket` found nothing. That is a static check of one version, not a code audit.

#### Maintainer responsiveness

On October 30, 2026 at 06:10 UTC, the author of this guide opened [issue #319, copy-friendly list bullets for pasting into Slack](https://github.com/NahumLitvin/prismantis/issues/319). The maintainer published [release v0.38.0 with the `listMarker` option](https://github.com/NahumLitvin/prismantis/releases/tag/v0.38.0) at 08:53 UTC, then answered and closed the issue at 09:05 UTC. One dated data point, not a support commitment.

**When to use**: you read tables, diffs and diagrams in Claude's replies and want them drawn rather than shown as Markdown source, or you often copy Claude's output into Slack, GitHub or a doc. **Skip it** for headless `claude -p` work, where nothing is drawn, or on machines where administrators allow only managed mods (`allowManagedModsOnly`).

Evaluation: [prismantis evaluation](../../docs/resource-evaluations/prismantis-terminal-rendering-mod.md).

---

## Alternative UIs

### Claude chic

A styled terminal UI for Claude Code built on Anthropic's claude-agent-sdk. Replaces the default Claude Code TUI with a visually enhanced experience.

| Attribute | Details |
|-----------|---------|
| **Source** | [Blog: matthewrocklin.com](https://matthewrocklin.com/introducing-claude-chic/) / [PyPI: claudechic](https://pypi.org/project/claudechic/) |
| **Install** | `uvx claudechic` |
| **Language** | Python (Textual + claude-agent-sdk) |
| **Status** | Alpha |

**Key features**:

- Color-coded messages (orange: user, blue: Claude, grey: tools)
- Collapsible tool usage blocks
- Git worktree management from within the UI
- Multiple agents in a single window
- `/diff` viewer, vim keybindings (`/vim`), shell commands (`!ls`)
- Proper Markdown rendering with streaming

**Limitations**: Alpha status - expect breaking changes. Python dependency chain. Requires claude-agent-sdk. macOS/Linux only.

---

### Toad

A universal terminal frontend for AI coding agents. Supports Claude Code alongside Gemini CLI, OpenHands, Codex, and 12+ other agents via the Agent Client Protocol (ACP).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: batrachianai/toad](https://github.com/batrachianai/toad) / [willmcgugan.github.io/toad-released](https://willmcgugan.github.io/toad-released/) |
| **Install** | `curl -fsSL batrachian.ai/install \| sh` or `uv tool install -U batrachian-toad --python 3.14` |
| **Author** | Will McGugan (creator of Rich & Textual) |
| **Language** | Python (Textual) |

**Key features**:

- Unified interface across 12+ agent CLIs
- Full shell integration with tab completion
- `@` file context injection with fuzzy search
- Side-by-side diffs with syntax highlighting
- Jupyter-inspired block navigation
- Flicker-free character-level rendering

**Limitations**: macOS/Linux only (Windows via WSL). Agent support varies by ACP compatibility. No built-in session persistence yet (on roadmap).

---

### Conductor

A macOS desktop app that coordinates coding agents in Git workspaces, with local or cloud execution, diff review, and a pull-request workflow. Documentation reviewed on October 17, 2026.

| Attribute | Details |
|-----------|---------|
| **Source** | [conductor.build](https://conductor.build) |
| **Docs** | [Conductor documentation](https://www.conductor.build/docs) |
| **Install** | Download from [conductor.build](https://conductor.build) |
| **Platform** | macOS client; local workspaces or cloud Linux sandboxes |
| **Agents** | Claude Code, Codex, Cursor, OpenCode |
| **Author** | Melty Labs |

**Workflow**: create a workspace for a feature or fix, run an agent, inspect its changes, send line-level feedback, then create or review a PR. A workspace keeps its branch, files, terminal, and conversation together. The [diff viewer](https://www.conductor.build/docs/reference/diff-viewer) supports file and commit review; [Checks](https://www.conductor.build/docs/reference/checks) brings together PR state, CI, comments, and todos where available. Checks can block or discourage merging depending on the workflow; their presence does not prove that a required test ran.

**Local and cloud**: local workspaces use Git worktrees on the Mac. [Cloud workspaces](https://www.conductor.build/docs/cloud) run in Linux sandboxes with configured dependencies and environment variables, and can continue while the laptop is closed until the workspace sleeps. Organizations can share cloud workspaces and chats. This extends execution beyond the desktop; it does not add a Windows or Linux desktop client.

**Permission boundary**: a [Git worktree](https://www.conductor.build/docs/concepts/git-worktrees) separates working files while sharing Git history and references. Local agents run with the user's account permissions. Cloud execution uses Vercel sandboxes, but users can explicitly allow cloud agents to act on their local machine. Review that setting before treating the cloud workspace as isolated from the Mac. See [security and permissions](https://www.conductor.build/docs/reference/security-and-permissions).

**When to test it**: you use a Mac and want agent execution, diff feedback, and PR checks in one workspace, including a cloud option. It is a proprietary product; agent-provider access and cloud availability have their own requirements. These are documented capabilities, not a measured productivity gain.

### Desktop agent workspace comparison

These tools host or coordinate existing coding agents. Their workspace features do not establish ownership of the underlying model-and-tool loop. The table highlights a reason to test each one rather than repeating a complete feature inventory. Sources reviewed on October 17, 2026, with an Escouade 1.8.8 runtime follow-up on October 22 and an Orca documentation review on October 27.

| Tool | Distinct workflow to evaluate | Constraint that affects adoption |
|---|---|---|
| [Conductor](#conductor) | Local or cloud workspaces with diff feedback and PR checks | macOS client; local-machine access can be enabled for cloud agents |
| [Orca (Stably)](https://github.com/stablyai/orca) | Link worktrees to hosted reviews; send failing GitHub check names and links to an agent, annotate diffs, and supply browser element context | MIT; macOS, Windows, Linux. Terminal permission bypass and separate servers per Codex terminal (0.157+) are documented defaults; inspect permissions and session-sharing settings. Documentation reviewed, no runtime trial; see the [Orca evaluation](../../docs/resource-evaluations/agent-workspace-cockpits.md#orca) |
| [Emdash](https://github.com/generalaction/emdash/blob/761520624f1cafa740f5c88ddaf083b4fde2cc59/README.md) | Run installed agent CLIs locally or on your own SSH/SFTP machines, with a worktree per task | macOS, Windows, Linux; Apache-2.0. For supported agents it installs lifecycle hooks in user-level configuration. Review those changes; agent CLIs may still send prompts and context to their providers |
| [Superset](https://github.com/superset-sh/superset/blob/e547103d8570a39327c051b80144e45c59203052/README.md) | Review diffs, send PR-line feedback to an agent, and preview each worktree's dev server in a browser pane; select UI elements to supply context | macOS primary, Linux experimental, Windows unavailable in this snapshot. [Elastic License 2.0](https://github.com/superset-sh/superset/blob/e547103d8570a39327c051b80144e45c59203052/LICENSE.md), source-available; remote/cloud/mobile capabilities have separate requirements |
| [Escouade](https://github.com/guillaume-gagnaire/escouade/blob/9383ada96cf91190fc719a1fcac7ac72ab00c7c4/README.md) | FR/EN Kanban with acceptance criteria, dependencies and retries; a three-ticket local trial verified worktree creation, dependency scheduling, restart/resume, and test-gated merges through MCP | Windows, macOS, Linux; 1.8.8 documents Claude Code, Codex, OpenCode, and Copilot CLI, but the trial used only Claude Code. GPL-3.0-or-later; versions through 1.7.7 were MIT. Enable tests explicitly and review MCP delivery authority |
| [Nimbalyst](./agentic-tools.md#47-nimbalyst) | Edit and review plans, diagrams, and implementation together | See the existing profile for supported agents and limitations |
| [Vibe Kanban](./agent-harness-landscape.md#vibe-kanban-maintenance-status) | Existing Kanban control plane over external coding agents | Bloop announced its shutdown and a community/local continuation; check the dated maintenance note before relying on remote services |

For example, evaluate Superset on a UI change that needs both browser inspection and code review; evaluate Emdash when the repository must stay on an SSH machine. For Escouade, verify a ticket's tests and diff independently of the agent's acceptance-criteria report. Worktrees separate Git working files; they do not sandbox processes or prevent merge conflicts.

**Escouade trial result**: the pilot's final branch passed 19 project tests and 3 evaluator-authored acceptance tests. A deliberately failing test blocked delivery. The trial also encountered a Markdown-delimiter bug in agent reports, an incomplete MCP file summary, and macOS signature-verification failures requiring a source build. It did not measure a speed advantage or assess visual usability; see the [runtime method, findings, and adoption limits](../../docs/resource-evaluations/agent-workspace-cockpits.md#escouade-runtime-trial-october-22-2026).

**Escouade file-copy caveat**: an earlier standalone probe of the [October 17 revision](https://github.com/guillaume-gagnaire/escouade/blob/b74b6526b3ba94df049a9a8ad1466e37706fe175/src-tauri/src/testlaunch.rs#L126) reproduced an overwrite outside the worktree through a destination symlink. This helper finding was not retested on 1.8.8; automatic copying was disabled in the runtime trial. Use a disposable repository and disable automatic secret-file copying; see the [evidence and reproduction boundary](../../docs/resource-evaluations/agent-workspace-cockpits.md#escouade).

The [source evaluation](../../docs/resource-evaluations/agent-workspace-cockpits.md) records the selective additions, Orca's Codex continuity and permission boundaries, and why Opcode did not receive another profile. Existing Nimbalyst and Claudio coverage is referenced there rather than duplicated.

---

### Agent orchestrator (AO)

An open-source desktop app and CLI that coordinate existing coding agents, project worktrees, and PR delivery state. Its daemon observes CI and review events and can send feedback to the associated agent session.

| Attribute | Details |
|-----------|---------|
| **Source** | [OrchestratorInc/agent-orchestrator](https://github.com/OrchestratorInc/agent-orchestrator), previously referenced as AgentWrapper and ComposioHQ |
| **Install** | Use the [official desktop releases](https://github.com/OrchestratorInc/agent-orchestrator/releases); the October trial used the embedded daemon through its CLI |
| **License** | Apache-2.0 at repository root |
| **Platform** | Desktop builds for Windows, macOS and Linux; only macOS CLI/daemon operation was exercised here |
| **Trial** | October 27, 2026: AO v0.14.6, Codex CLI 0.159.2, one synthetic repository and PR |

**Verified in the trial**: AO created the Codex worktree, tracked the PR and final commit, and automatically forwarded a failing GitHub check to Codex. The agent fixed a locally reproduced bug. AO also ingested an inline review comment with its file and line, but delivery to Codex was not observed for more than five minutes after ingestion, including after an approval ended. A manual wake-up was needed to complete the review correction; five local tests then passed.

**Remote CI remained blocked**: GitHub did not start the job because of account billing or a spending limit. AO's notification contained a log-fetch error rather than that diagnosis. Local passing tests do not establish remote CI success. The private trial records are evaluator evidence, not publicly reproducible CI artifacts.

**Inspect defaults before adoption**: the tested [Codex permission mapping](https://github.com/OrchestratorInc/agent-orchestrator/blob/v0.14.6/backend/pkg/agentruntime/command.go#L198) makes AO's `default` bypass approvals and sandbox. The trial selected `accept-edits` and separately configured Codex with `workspace-write` and `on-request` approvals. The release's [telemetry documentation](https://github.com/OrchestratorInc/agent-orchestrator/blob/v0.14.6/docs/telemetry.md) also describes account-linked data and a privacy setting to disable remote collection; the earlier description of wholly anonymous telemetry is not retained.

**When to evaluate AO**: test it for consolidated PR/CI/review supervision. Require a real remote red-to-green test and review delivery after an approval before relying on an unattended loop. This trial did not compare speed, cost, graphical usability, or reliability against Codex Desktop, Conductor, Orca, or Escouade. It also does not establish the historical “retry CI twice, then escalate” claim.

Full evaluation and evidence limits: [`Agent Orchestrator with Codex`](../../docs/resource-evaluations/agent-orchestrator-composio.md).

---

### Piebald

A cross-platform desktop and web app for agentic AI development. Maintains full compatibility with Claude Code's hooks system and AGENTS.md conventions while adding multi-provider support and a full GUI environment.

| Attribute | Details |
|-----------|---------|
| **Source** | [piebald.ai](https://piebald.ai) / [docs.piebald.ai](https://docs.piebald.ai) |
| **GitHub** | [github.com/Piebald-AI](https://github.com/Piebald-AI) |
| **Platform** | Windows / macOS / Linux + Web |
| **Pricing** | Free (Basic) / $20/month (planned) |
| **Version** | v0.3.1 (May 2026) |

**Key features**:

- **Multi-provider**: Claude Pro/Max, GitHub Copilot, Amazon Bedrock, Google Antigravity, Qwen, and any OpenAI/Anthropic/Google-compatible endpoint (bring your own subscription)
- **Claude Code compatibility**: Explicit support for hooks, AGENTS.md, MCP servers, permission modes, subagents, and chat compaction
- **Dev environment**: Git worktrees (first-class), integrated terminal, file browser, Git browser, and code editor (Pro)
- **Chat management**: Branching/forking, message queuing, slash commands, context management, desktop notifications
- **Configuration**: VS Code theme import, localization (i18n), color/font customization, web mode

**Windows support**: Piebald offers a native Windows GUI. Emdash and Escouade also document Windows builds; compare their workflows in the [desktop workspace table](#desktop-agent-workspace-comparison).

**Relation to Piebald-AI org**: The same team maintains [claude-code-system-prompts](https://github.com/Piebald-AI/claude-code-system-prompts), the most comprehensive public reverse-engineering of Claude Code's internal system prompts, cited throughout this guide.

**Limitations**: Proprietary, not open source. File browser and code editor require Pro tier.

**Note on Agent View**: Since v2.1.139, Claude Code has native multi-session management via `claude agents` (see [§9.17](#917-scaling-patterns-multi-instance-workflows)). Piebald remains the relevant choice for multi-provider workflows, Windows, and users who prefer a full GUI over the CLI.

---

### Claude Code GUI (VS Code extension)

A third-party VS Code extension (not Anthropic's official extension) that adds a graphical layer on top of Claude Code.

| Attribute | Details |
|-----------|---------|
| **Source** | [VS Code Marketplace: MaheshKok.claude-code-gui](https://marketplace.visualstudio.com/items?itemName=MaheshKok.claude-code-gui) |
| **Install** | VS Code Marketplace → search "Claude Code GUI" |

**Note**: This is **not** the official [Claude Code for VS Code](https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code) extension by Anthropic. The official extension provides inline diffs, @-mentions, and plan review directly in the editor.

**Limitations**: Third-party, not Anthropic-maintained. Feature set may overlap with or lag behind the official extension.

---

## Model routing

These tools choose which model and effort a coding task gets, instead of leaving one default for the whole session. [AI unit economics](../ops/ai-unit-economics.md#route-by-complexity) explains the three routing levels and why a saving has to be measured on your own tasks.

### Agent Router

A local Rust CLI that picks the model, effort and skills for each phase of a Claude Code or Codex task (plan, execute, verify) and explains the choice. Permissions, budget, risk and missing host evidence remove candidates before any score is computed, and the same inputs replay to the same decision receipt. Each approved phase runs as a separate host process, in an OS sandbox, with writes confined to a Git worktree; it does not switch the model of the conversation you are in.

> **Status**: public since 2026-10-28 as an experimental source candidate (tag `v0.0.1`, no packaged release). The README status of 2026-10-27 says offline routing works and automatic daily Claude Code or Codex use is not yet qualified.
>
> **Disclosure**: Agent Router is written by the author of this guide.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: FlorianBruniaux/agent-router](https://github.com/FlorianBruniaux/agent-router) |
| **License** | Apache-2.0 |
| **Install** | Build from source with Rust 1.85+: `cargo build --locked -p agent-router-cli`; the install guide also covers a pinned Cargo Git install and a locally generated Homebrew formula. No crates.io package, public tap or signed release asset |
| **Hosts** | CLI adapters for Claude Code and Codex; optional OpenCode and Copilot adapters whose native installations remain unverified |
| **Platforms** | macOS (Seatbelt) and Linux (Bubblewrap); Windows native execution is not implemented |

**Limitations**: the README establishes no general cost or quality gain, and human validation of the evaluation corpus is still open work. Routing runs offline, but a run still needs the host CLI and its credentials.

---

## Multi-agent orchestration

This section covers tools for running **multiple Claude Code instances in parallel**. For detailed documentation, see:

- **[AI Ecosystem](./ai-ecosystem.md)** - Gas Town, multiclaude, agent-chat, claude-squad
- **[Ultimate Guide Section 9](../ultimate-guide.md)** - Multi-instance workflows, git worktrees, orchestration frameworks
- **[Agent Tools: Beyond Claude Code](./agentic-tools.md)** - Hermes Agent, Codex CLI, Devin, CrewAI, LangGraph, and other tools that are not Claude-Code-specific

**Quick reference**:

| Tool | Type | Key Feature |
|------|------|-------------|
| [Gas Town](https://github.com/steveyegge/gastown) | Multi-agent workspace | Steve Yegge's agent-first workspace manager |
| [multiclaude](https://github.com/dlorenc/multiclaude) | Multi-agent spawner | tmux + git worktrees (559 stars, 2026-07-27) |
| [agent-chat](https://github.com/justinabrahms/agent-chat) | Monitoring UI | Real-time SSE monitoring for Gas Town/multiclaude |
| [Multica](./agentic-tools.md#49-multica) | Issue-driven control plane | Server-side coordination with local daemon execution across 26 agent CLI integrations |
| [abtop](https://github.com/graykode/abtop) | Fleet TUI monitor | htop-style: tokens, context %, rate limits, ports, subagent tree (3,393 stars, 2026-07-27) |
| [Conductor](#conductor) | Desktop app | macOS parallel agents (also listed above) |
| [Piebald](#piebald) | Desktop/web app | Multi-provider + Windows + hooks compat (also listed above) |
| [YYLO](#yylo) | Task and merge lifecycle CLI | Typed task → worktree → merge-gate boundaries for coding agents (60 stars, 2026-09-17) |
| [swe-mux](https://github.com/jatoran/swe-mux) | Desktop/web workspace | Live per-session status for Claude Code, Codex, OpenCode and Pi, the same sessions on your phone over Tailscale, sessions survive restarts (Apache-2.0, 2026-09-23) |
| [agent-manager](https://github.com/wainmann/agent-manager) | Multi-agent session TUI | Runs your installed Claude Code, Codex, OpenCode, Gemini CLI and other agent CLIs as-is, each in its own tmux session, with live status, optional per-session Git worktrees and a diff review that sends line comments back to the agent (540 stars, 2026-09-29) |
| [Concord](#concord) | Coordination layer (MCP server) | Agents in one repo claim tasks and files, get overlap warnings before editing, and prompt each other across harnesses (562 stars, 2026-10-20) |

---

### abtop

A Rust TUI that shows all active Claude Code and Codex CLI sessions in one screen, like htop but for agent fleets.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: graykode/abtop](https://github.com/graykode/abtop) |
| **Install** | `curl --proto '=https' --tlsv1.2 -LsSf https://github.com/graykode/abtop/releases/latest/download/abtop-installer.sh \| sh` or `cargo install abtop` |
| **Language** | Rust (ratatui) |
| **License** | MIT |
| **Platform** | macOS, Linux (WSL for Windows) |

**Key features**:

- Auto-discovery of Claude Code and Codex CLI sessions from local process/file state: no API key, no auth
- Per-session bars: token usage, context window %, rate limit quota
- Orphan port detection with one-key kill (`X`)
- Subagent tree (Claude Code only)
- tmux integration: press `Enter` to jump directly to the session pane
- `--once` flag for snapshot output (CI-friendly)
- `--setup` to install a rate-limit collection hook
- 10 built-in themes including 4 colorblind-friendly variants (`high-contrast`, `protanopia`, `deuteranopia`, `tritanopia`)

**Usage**:

```bash
abtop                    # Launch TUI (requires 120x40 terminal, degrades gracefully to 80x24)
abtop --once             # Print snapshot and exit
abtop --setup            # Install rate limit collection hook
abtop --theme dracula    # Launch with a specific theme
```

**Recommended setup with tmux**:

```bash
tmux new -s work
# pane 0: abtop
# pane 1: claude (project A)
# pane 2: claude (project B)
# Press Enter in abtop to jump to the active agent's pane
```

**Supported features by agent**:

| Feature | Claude Code | Codex CLI |
|---------|:-----------:|:---------:|
| Token tracking | ✅ | ✅ |
| Context window % | ✅ | ✅ |
| Rate limit | ✅ | ✅ |
| Subagents | ✅ | ❌ |
| Memory status | ✅ | ❌ |

> **When to use**: running 3+ concurrent agents across projects, hitting rate limits without knowing which session is responsible, or needing to spot orphaned ports left by a previous agent run.

---

### YYLO

A command-line orchestrator for coding agents that owns the delivery layer: typed task, validation, and merge boundaries around per-task git worktrees. YYLO (commands `yylo` and `yy`) delegates the inner agent loop to existing coding-agent CLIs such as Pi and Codex CLI, and manages the lifecycle around them.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: yylo-dev/yylo](https://github.com/yylo-dev/yylo) |
| **Install** | `npm install --global '@yylo/cli@latest'` |
| **Language** | Python (npm-distributed CLI) |
| **License** | MIT |
| **Commands** | `yylo` and `yy` (equivalent); `ypl` is `yy pi --live` |

**Key features**:

- `task start` freezes the protected target SHA, creates a dedicated branch/worktree per task, and completes configured dependency hydration before reporting `WORKING`
- `task preflight` is read-only and catches closure defects before expensive gates; `task finish` requires a clean committed tip and queues the task; it does not merge
- `merge land` composes exactly one immutable task source in a private detached candidate and lands it with Git expected-old ref protection; a moved target forces recomposition and renewed checks
- Merge launches no models, chooses no reviewers, and schedules no suites: tests and semantic reviews stay explicit project checks outside the merge step
- Receipt-backed machine output (`--format json|ndjson --raw`) for task, merge, and integration commands, with retained evidence

**Usage**:

```bash
npm install --global '@yylo/cli@latest'
yy init --task "Document the onboarding path" --subagent pi
yy task start TASK_ID       # freeze target SHA, create the task worktree
yy task preflight TASK_ID   # read-only closure checks before finishing
yy merge status             # observe the queue
```

**Limitations**: Early adoption, 60 stars and roughly 900 npm downloads per month as of September 2026. Merge composes and lands work; it does not review it, and there is no OS-level sandbox below the agent runtimes. English documentation only.

> **When to use**: when several coding agents work in parallel on one repository and you want the typed task → worktree → merge-gate boundary that dispatch-first orchestrators leave to the operator. Symphony's spec states "if you want a review loop or a merge gate, you build that yourself"; YYLO is a ready-built merge-gate layer, while the review loop itself stays with your project's own checks.

---

### Concord

An MCP server that gives coding agents working in the same repository a shared work state: who is present, which task and files each agent has claimed, overlap warnings before anyone edits, prompts and replies between agents running in different harnesses, and handoffs with review evidence. Concord does not spawn agents or create worktrees; it sits beside whatever runs them (a terminal, a worktree runner, a desktop app).

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: Get-Concord-AI/concord-mcp](https://github.com/Get-Concord-AI/concord-mcp) |
| **Install** | `npm install -g @concord-ai/concord-mcp`, then `concord setup` in the repository |
| **Language** | TypeScript (Node.js 22.12+) |
| **License** | MIT |
| **Clients** | Claude Code, Codex, Cursor, Gemini CLI, Grok Build, Goose, Google Antigravity; any MCP client can use the tools |

**Key features**:

- `concord setup` registers the server for Claude Code, Cursor, Gemini, Grok and Codex and writes tool instructions into `CLAUDE.md`, `AGENTS.md` and `.cursor/rules/`, merging into existing config; it is safe to re-run
- Five MCP tools: `start_work` claims a task and its expected files or modules and returns overlaps with other agents' active claims; `inspect_work` shows who is present, active work and stale claims; `update_work` records context or sends a prompt or reply to another agent; `transfer_work` assigns, hands off and reassigns; `finish_work` records evidence and marks work review-ready or complete
- Linked git worktrees resolve to the primary checkout, so every worktree of a repository shares one Concord workspace: sessions started by a worktree runner see each other's claims before their branches meet
- Ownership changes are versioned: if two agents act on the same task version, only the first transition succeeds, and every change is kept in an append-only history
- State is a SQLite database in the repository's `.concord/` directory, which ignores itself through its own `.gitignore`; `HANDOFF.md` and `REVIEW_PACKET.md` are exported for humans
- Optional Claude Code `PreToolUse` hook (`concord setup --claude-hooks`) that warns when an edit touches a file claimed by another active task, and blocks it when the session's own task is set in `CONCORD_TASK`

**Usage**:

```bash
npm install -g @concord-ai/concord-mcp
cd your-repo && concord setup   # register the MCP server and agent instructions, then restart agent sessions
concord status                  # roster, active work, overlaps, stale claims, review-ready tasks
concord dashboard               # read-only live TUI of agents, tasks and alerts
concord adapters status         # which installed agents can receive live prompts, and how
```

**Limitations**: Young project: v0.14.2, 562 stars and about 3,400 npm downloads in the 30 days to 2026-10-18. Coordination is cooperative: agents have to call the tools (setup installs instructions asking them to), and outside the opt-in Claude Code hook nothing stops an agent from editing a claimed file. Live prompt delivery depends on the receiving harness; Goose sessions cannot receive prompts yet, and a prompt to an unreachable agent fails rather than being rerouted. State is local to one checkout and its worktrees unless you sign in to the optional Concord Cloud mode. Telemetry is on by default: operation names, outcomes and timings, with no code, file paths, messages or task content; the server stores the request IP and a derived country with no automatic expiry. Disable it with `CONCORD_TELEMETRY_DISABLED=1` (or `DO_NOT_TRACK=1`). The first interactive `concord setup` also offers a global mode (default yes) that registers Concord at user level and adds a short section to user instruction files such as `~/.claude/CLAUDE.md`; `concord setup --no-global` removes exactly what it added.

> **When to use**: when two or more agents, often in different harnesses (say Claude Code and Codex), work in the same repository at the same time and you want them to divide the work before they edit rather than discover the collision at merge time. Worktree runners such as multiclaude or claude-squad keep each agent's files apart; Concord adds the shared view of who is doing what across those worktrees. It complements them and does not replace them.

---

## External orchestration frameworks

> **Architectural distinction**: The tools above (Gas Town, multiclaude) run multiple Claude Code instances side by side. External orchestration frameworks go further: they replace or augment Claude Code's internal orchestration layer with their own runtime, adding swarm coordination, persistent memory, and specialized agent pools on top. Use native Claude Code capabilities (Task tool, sub-agents) first; reach for these frameworks when you've exhausted them.

### Ruflo (formerly claude-flow)

**GitHub**: [github.com/ruvnet/ruflo](https://github.com/ruvnet/ruflo) (66.3K stars as of 2026-07-27, up from 18.9K+ in March 2026)
**npm**: `ruflo` (formerly `claude-flow`) | **License**: MIT

The most adopted external orchestration framework for Claude Code. Transforms it into a multi-agent platform with hierarchical swarms (queen + workers), 98 specialized agents (coders, testers, reviewers, architects, security auditors), and persistent memory via SQLite (AgentDB).

**Two install paths** (very different surface areas):

| | Plugin path | CLI path |
|---|---|---|
| What you get | Slash commands + agent definitions per plugin | Full loop: 98 agents, 30 skills, MCP server, hooks, daemon |
| Files in workspace | Zero | `.claude/`, `.claude-flow/`, `CLAUDE.md`, helpers, settings |
| MCP server registered | No | Yes (`memory_store`, `swarm_init`, `agent_spawn`, etc.) |
| Best for | Trying a single plugin without committing | Production use |

```bash
# Plugin path
/plugin marketplace add ruvnet/ruflo
/plugin install ruflo-core@ruflo    # or any of the 33 available plugins

# CLI path (full install — inspect source first)
npx ruflo@latest init wizard
# Do NOT use the curl|bash variant: it pulls from the old repo name (claude-flow) and bypasses package manager security
```

**Core features**:
- Q-Learning router directing tasks to the right agent based on past patterns
- 30+ built-in skills, 27 hooks integrating natively with Claude Code
- MCP server with 314 tools (CLI path only)
- SQLite-backed session persistence with cross-agent memory sharing (AgentDB)
- **Agent federation**: zero-trust cross-machine collaboration via mTLS and ed25519 identity, with PII stripped before egress and behavioral trust scoring per peer. Unlike LangGraph or CrewAI (single-instance by default), Ruflo agents can coordinate across machines and organizations without sharing raw data. Controlled via 9 MCP tools and 10 CLI commands.
- 33 native plugins at the Claude Code marketplace (swarm, RAG memory, security, browser testing, IoT, and more)
- Optional web UI at [flo.ruv.io](https://flo.ruv.io/) and a GOAP goal planner at [goal.ruv.io](https://goal.ruv.io/)
- Non-interactive CI/CD mode

> **Note on claims**: The project publishes performance metrics (SWE-Bench scores, speed multipliers, 22M+ ecosystem downloads) without fully independent methodology. A SOTA benchmark gist comparing against LangGraph, AutoGen, and CrewAI exists but independent reproduction is not confirmed. Treat all figures as unverified.

> **Note on maturity**: Rebranded from claude-flow in early 2026. The npm package is now `ruflo` (confirmed). Inspect the source before deploying in production.

**When to use**: When Claude Code's native Task tool and sub-agents are insufficient, typically for complex multi-step pipelines requiring persistent state across many sessions, or for teams needing agents to coordinate across machines via federation.

---

### Athena flow

**GitHub**: [github.com/lespaceman/athena-flow](https://github.com/lespaceman/athena-flow) | **License**: MIT (claimed)
**Status**: Watch, published March 2026, not yet audited

A different architectural approach: instead of augmenting Claude Code's agent layer, Athena Flow sits at the **hooks layer**. It intercepts hook events via Unix Domain Socket (NDJSON), routes them through a persistent Node.js runtime, and provides a TUI for real-time observability and workflow control.

```
Claude Code → hook-forwarder → Unix Domain Socket → Athena Flow runtime → TUI
```

First shipped workflow: autonomous E2E test builder (Playwright CI-ready output). Roadmap: visual regression, API testing, Codex support.

**Not recommended yet**: source audit pending, project too new to assess stability. Revisit in 4-6 weeks.

---

### Pipelex + MTHDS

**GitHub**: [github.com/Pipelex/pipelex](https://github.com/Pipelex/pipelex), 693 stars (2026-07-27, was 623 in March 2026)
**License**: MIT | **Language**: Python | **Standard**: [mthds.ai](https://mthds.ai)

> **Architectural distinction**: Pipelex n'orchestre pas des agents Claude Code : il fournit un **DSL déclaratif** (fichiers `.mthds`) pour définir des AI methods réutilisables. Là où Ruflo gère des swarms d'agents, Pipelex gère des pipelines multi-LLM typés et git-versionables.

Runtime Python pour le standard ouvert MTHDS. Une "AI method" est un workflow multi-étapes qui chaîne LLMs, OCR, et génération d'image, chaque étape typée et validée avant exécution. Les méthodes sont git-versionables, partageables via le hub communautaire [mthds.sh](https://mthds.sh), et peuvent être auto-générées par Claude Code.

**Intégration Claude Code** (Path A recommandé) :
```bash
pip install pipelex
npm install -g mthds
```
```
# Dans Claude Code :
/plugin marketplace add mthds-ai/skills
/plugin install mthds@mthds-ai-skills
/exit  # Relancer Claude Code

# Générer une méthode :
/mthds-build Analyse des CVs → scorecard + questions d'entretien

# Exécuter :
/mthds-run
```

**Cas d'usage** : workflows répétables à fort volume : traitement de documents, scoring de candidats, classification d'emails, analyse de contrats. Pas adapté à l'exploration créative open-ended où les agents natifs Claude Code restent plus appropriés.

**Status** : Watch, 8 mois d'existence, standard MTHDS pas encore validé à grande échelle. Surveiller la traction d'ici Q3 2026.

---

## Knowledge graph

### Graphify

A CLI tool that maps a codebase (plus any mix of docs, PDFs, images, and videos) into a queryable knowledge graph. Instead of asking Claude Code to re-read files every session to understand structure, you build the graph once and query it. The payoff: far fewer tokens spent on orientation, and surfaced connections that grep and manual browsing miss.

**GitHub**: [github.com/safishamsi/graphify](https://github.com/safishamsi/graphify)
**PyPI**: `graphifyy` (note the double-y: the single-y package is a different, unrelated project)
**License**: MIT | **Language**: Python 3.10+

| Attribute | Details |
|-----------|---------|
| **Install** | `uv tool install graphifyy` (recommended) or `pipx install graphifyy` |
| **Platforms** | Claude Code, Cursor, Copilot CLI, Aider, Codex, Gemini CLI, OpenCode, and 8+ more |
| **Verified** | May 2026 (v0.8.9) |

**Outputs per run:**

| File | Contents |
|------|---------|
| `graphify-out/graph.html` | Interactive visualization with clickable nodes and filtering |
| `graphify-out/GRAPH_REPORT.md` | Key concepts, surprising connections, suggested questions |
| `graphify-out/graph.json` | Structured graph data reused on every query |

**Under the hood: cache files in `graphify-out/`:**

Beyond the 3 public files, Graphify keeps a cache layer that powers incremental rebuilds. These hidden files appear after the first run:

| File | Role |
|------|------|
| `.graphify_ast.json` | Raw AST from tree-sitter, all code, no API call, often 15-20 MB |
| `.graphify_detect.json` | Output of `collect_files()`: the full file manifest |
| `.graphify_chunk_XX.json` | Batches of files sent to the AI API for semantic extraction |
| `.chunk_manifest_XX.json` | Which files belong to each chunk, used by `--update` to isolate changes |
| `.graphify_semantic.json` | Semantic embeddings after entity deduplication |
| `.graphify_uncached.txt` | Files not yet cached in the last run |
| `cache/` | Content hashes per file for change detection |

On `--update`: Graphify compares current content hashes against the cache, identifies which files changed, re-processes only their chunks via the AI API, then reconstructs `graph.json` from unchanged chunks plus the new ones. Files that haven't changed cost zero API tokens.

**Init in a project:**

```bash
# 1. Build the graph from project root
graphify .

# 2. Register with Claude Code — installs the /graphify skill
graphify install --platform claude

# 3. Commit the output so teammates start with a pre-built map
git add graphify-out/ && git commit -m "chore: add graphify knowledge graph"
# Or exclude it entirely: echo "graphify-out/" >> .gitignore

# 4. Subsequent runs: --update uses semantic caching by content hash
#    Only changed files get re-processed — saves API cost on large repos
graphify . --update
```

**Querying the graph:**

```bash
graphify query "what connects auth to the database?"
graphify path "UserService" "DatabasePool"
```

Once registered with Claude Code, the installed skill lets Claude read `graph.json` directly instead of crawling files, so queries happen inside the conversation without re-reading source.

**Key analytical features:**

- **God nodes**: highly-connected architectural hubs, the components that everything else depends on
- **Surprising connections**: cross-module links ranked by an unexpectedness score
- **Design rationale extraction**: pulls the WHY from inline comments and docstrings, not just the WHAT
- **Confidence tagging**: every relationship is tagged `EXTRACTED` (explicit import/call), `INFERRED` (deduced from context), or `AMBIGUOUS` (flagged for review)

**File support**: 31 programming languages, Markdown, RST, YAML, HTML, PDFs. Videos and audio: `pip install graphifyy[video]` (local faster-whisper, no external API call). Office documents: `pip install graphifyy[office]`.

**MCP server mode:**

```bash
# Exposes: query, shortest_path, god_nodes, neighbor_traversal tools
graphify mcp
```

For large codebases (graph.json above ~5 MB), MCP mode is significantly more efficient. Without it, Claude loads `GRAPH_REPORT.md` first for orientation, then pulls targeted sections of `graph.json` as needed. With MCP running, Claude calls `god_nodes`, `query "auth flow"`, or `shortest_path` directly and receives only the relevant subgraph, no full graph load into context. A 22 MB `graph.json` loaded in full costs far more tokens than 4-5 targeted MCP tool calls returning the same answer.

**How Claude uses the installed skill:**

After `graphify install --platform claude`, the skill injects a rule: if `graphify-out/` exists in the current project, treat architecture questions as graph queries rather than file reads. The resolution order in practice:

1. Claude reads `GRAPH_REPORT.md` first, compact (typically 150-200 KB), gives orientation on god nodes and surprising connections
2. For specific queries, Claude consults targeted sections of `graph.json`
3. With MCP server running: Claude calls `query`, `shortest_path`, `god_nodes`, or `neighbor_traversal` tools directly, far cheaper at scale

Without Graphify: Claude re-reads source files every session to understand structure, burning tokens on orientation. With Graphify: that cost is paid once at build time, then amortized across all sessions.

**Additional exports**: Wikipedia-style wiki with cross-community wikilinks, Obsidian vault with Canvas layouts, D3 collapsible-tree HTML, Mermaid call-flow diagrams with interactive zoom/pan, Neo4j graph push.

**Privacy**: Code files are processed locally via tree-sitter, no API calls for code analysis. Documents and PDFs are sent to your configured AI model API. For fully local inference: `pip install graphifyy[ollama]`.

**Team workflow**: Committing `graphify-out/` to git gives every teammate a shared map on clone. Graphify ships a git merge driver that prevents conflict markers in `graph.json`, and optional git hooks for automatic rebuilds on commit.

**Pipeline:** `detect() → extract() → build_graph() → cluster() → analyze() → report() → export()`: each stage isolated, no shared state. Adding a language requires registering an extractor in `extract.py` plus tree-sitter dependencies.

**Limitations:**

- Package name `graphifyy` (double-y) is the main friction point: `pip install graphify` installs an unrelated tool without any error
- Doc/PDF extraction makes AI API calls; cost scales with documentation volume, not code size
- v0.8.x evolves fast; some CLI flags shift between minor versions, check the changelog before upgrading

**When to use**: Large or unfamiliar codebases where Claude Code burns tokens re-reading files just to understand structure. Build the graph once, then query it. High-value for legacy code onboarding, monorepo navigation, and pre-PR architecture review.

---

## Skills observability

### Skillsight

The only open-source tool for team-level skills usage analytics. Ingests Claude Code OTEL telemetry and shows which skills are actually invoked (by whom, how often, in which sessions) rather than which skills you think are being used.

| Attribute | Details |
|-----------|---------|
| **Source** | [GitHub: PackmindHub/skillsight](https://github.com/PackmindHub/skillsight) |
| **Author** | Cédric Teyton (Packmind) |
| **License** | Apache 2.0 |
| **Version** | 0.2.1 (active, 101 commits) |
| **Stack** | Bun + Hono + PostgreSQL + React 18 (self-hosted Docker) |
| **Ingestion** | OTLP HTTP push from Claude Code, or Loki pull from Grafana Cloud |

**What it tracks:** skill invocations per user and session, plugin catalog (synced from Git marketplaces), cohort segmentation, audit log, real-time event stream.

**Two ingestion modes:**

*Direct OTLP push*: Claude Code sends telemetry straight to Skillsight. Lower latency, simpler setup:

```json
// ~/.claude/settings.json
{
  "env": {
    "OTEL_LOGS_EXPORTER": "otlp",
    "OTEL_EXPORTER_OTLP_LOGS_ENDPOINT": "http://your-skillsight:4200/api/v0/telemetry/v1/logs",
    "OTEL_EXPORTER_OTLP_LOGS_HEADERS": "Authorization=Bearer <your-ingestion-token>",
    "OTEL_EXPORTER_OTLP_PROTOCOL": "http/json",
    "OTEL_LOG_TOOL_DETAILS": "1",
    "OTEL_LOGS_EXPORT_INTERVAL": "5000"
  }
}
```

*Loki pull*: Skillsight polls a Grafana Cloud Loki endpoint on a configurable schedule. Useful if you already aggregate logs there.

The ingestion token is created from the Skillsight UI (`/tokens`) and has a separate JWT type from session tokens: it can only write telemetry, not access the admin interface.

**Setup (direct push):**

1. `docker compose up -d`: starts Skillsight on port 4200 + Postgres
2. Login at `http://localhost:4200` with the initial admin credentials
3. Navigate to the Onboarding page: it generates a complete settings.json snippet with a pre-created ingestion token
4. Copy the snippet into `~/.claude/settings.json` or your project `.claude/settings.json`
5. Run a Claude Code session: events appear in the dashboard within 5 seconds

**Deployment caveats (read before going to production):**

- **Never deploy without overriding `JWT_SECRET` and `ADMIN_PASSWORD_INITIAL`**: the shipped defaults are literal public strings (`change-me-in-production...` and `admin`). No boot-time warning is issued. Any instance reachable from the internet with these defaults is trivially compromised.
- **Set `PUBLIC_BASE_URL`** in your `.env`: this variable controls both CORS policy and the endpoint shown in the Onboarding snippet. Without it, the CORS is permissive (echoes request origin) and the snippet shows `https://your-domain.com`.
- **Run Drizzle migrations manually on upgrades**: the container does not run `drizzle-kit migrate` automatically at startup (as of v0.2.1). If upgrading from 0.1.x, run migrations before starting the new container or the app will crash against a stale schema.

These are known issues under active development. The fixes are straightforward; track resolution at the repo.

**Limitations:**

- Self-hosted only: no SaaS offering
- Marketplace source management is API-only (no UI yet, no curl examples in the docs)
- Image name mismatch in README (`skills-obs` vs actual `skillsight`): follow the `docker-compose.yml`, not the README curl snippet
- v0.2.x: young project, some rough edges in docs; the CLAUDE.md is however genuinely useful for contributors

**When to use:** You want to know which skills your team actually invokes in practice vs which ones you deployed. Useful for skills library ROI, onboarding effectiveness measurement, and identifying dead skills.

> **Related:** [Packmind ContextOps Platform](#engineering-standards-distribution): the same author's tool for *distributing* standards to AI agents. Skillsight tells you which skills are used; Packmind helps you author and sync them.
> **Evaluation:** [2026-05-18-skillsight-packmind.md](../../docs/resource-evaluations/2026-05-18-skillsight-packmind.md)

---

## Plugin ecosystem

Claude Code's plugin system supports community-built extensions. For detailed documentation:

- **[Ultimate Guide Section 8](../ultimate-guide.md)** - Plugin system, commands, installation
- **[claude-plugins.dev](https://web.archive.org/web/20261105112617/https://claude-plugins.dev/)** - 11,989 plugins, 63,065 skills indexed
- **[claudemarketplaces.com](https://claudemarketplaces.com)** - Auto-scan GitHub for marketplace plugins
- **[agentskills.io](https://agentskills.io)** - Open standard for agent skills (26+ platforms)

**Notable skill packs**:
- **[Superpowers](https://github.com/obra/superpowers)**: Complete software development methodology suite (262K stars, 23.4K forks as of 2026-07-27, up from 95K+ stars / 7.5K forks earlier; MIT). 7 context-aware skills covering the full development arc: spec elicitation through Socratic brainstorming, detailed implementation planning (2-5 min tasks with exact file paths), subagent-driven development with two-stage review (spec compliance then code quality), mandatory TDD enforcement (code written before a test gets deleted), code review, git worktree management, and branch lifecycle completion (merge/PR/discard decision). Skills trigger automatically based on context: no manual invocation needed. Install: `/plugin install superpowers@claude-plugins-official`. Created by Jesse Vincent (Prime Radiant), MIT. Also supports Cursor, Codex, OpenCode, and Gemini CLI.
- **[gstack](https://github.com/garrytan/gstack)**: evolving workflow pack spanning demand discovery (`/office-hours`), product and engineering review, code review, `/qa`, release (`/ship`) and `/retro`. `/landing-report` makes the ship queue visible. See [Cognitive Mode Switching](../workflows/gstack-workflow.md) for a selected path, not a complete skill inventory. The pack documents controls; it does not establish a Lean outcome or measured delivery gain. Created by Garry Tan. For AI agents that simulate executive roles rather than reviewing product decisions, see [AI Executive Agents](./ai-executive-agents.md).
- **[Matt Pocock's skills](https://github.com/mattpocock/skills)**: individually scoped, composable engineering skills. `/triage` handles incoming work, `/to-spec` preserves decisions when work spans sessions, `/to-tickets` makes independently testable vertical slices, and `/tdd`, `/code-review` and `/retro` close the learning loop. The author explicitly advises skipping `/to-spec` when the work fits one session. Treat these as possible Lean controls and measure their effect on WIP, wait and accepted outcomes before calling the workflow Lean.
- **[Ponytail](https://github.com/DietrichGebert/ponytail)**: "Lazy senior dev" mode for AI agents. Before writing code, the agent stops at the first rung that holds: does this need to exist? → stdlib? → native platform feature? → installed dependency? → one line? → only then the minimum that works. Its README (read 2026-09-30) reports about 54% less code on average (up to 94% on one task), 22% fewer tokens, and about 20% lower cost on 12 feature tasks with Haiku 4.5 (n=4), and states that the earlier 80-94% figure was a per-task ceiling rather than an average. A third-party run by Stet measured +20% then -2% workload cost over two repetitions, with more test losses than wins (see [independent benchmarks](./context-engineering-tools.md#independent-benchmarks)). Three intensity levels: `lite` (suggest the lazier path, let the user pick), `full` (enforce the ladder, default), `ultra` (YAGNI extremist, challenges the requirement in the same response). Deliberate shortcuts are marked with a `ponytail:` comment naming the ceiling and upgrade path; `/ponytail-debt` harvests them into a ledger so "later" stays visible. Four commands: `/ponytail [lite|full|ultra|off]`, `/ponytail-review` (over-engineering review of current diff), `/ponytail-audit` (whole-repo scan), `/ponytail-debt` (shortcut ledger). Install: `/plugin install ponytail@ponytail`. MIT. Supports 13 agents: Claude Code, Codex, GitHub Copilot CLI, Gemini CLI, Antigravity CLI, OpenCode, pi, OpenClaw, Cursor, Windsurf, Cline, Kiro, and VS Code with the Codex extension.
- **[fable-mode](https://github.com/mrtooher/fable-mode)**: Execution discipline skill for complex tasks, structured as a 4-step loop: (1) write a numbered stage map with expected outputs before touching anything, (2) delegate independent stages to parallel subagents where the runtime allows, (3) verify each stage with a check that can actually fail (tests, diffs, sources read, not self-assessment), (4) self-critique as a skeptical reviewer before delivery. Named after the Claude Fable model but works on any model; honest that it shapes procedure, not capability ceiling. Three variants: `fable-mode` (inline on current model), `fable-sonnet` (pins a Sonnet subagent), `fable-haiku` (pins a Haiku subagent for cost-sensitive work). Includes 4 worked examples across domains (API null-path bug, mis-attributed research claim, SQL nulls silently dropped from an AVG, multi-session refactor with no done criteria), each showing exactly where the failable check catches what one-shot misses. Two operational rules worth noting: surface accumulated warnings at threshold 3 rather than one by one; anchor sed replacements on word boundaries to avoid corrupting compound words. Install: copy the skill directory to wherever your Claude environment loads skills from (no plugin registry entry yet). No license. 802 stars, 86 forks as of 2026-07-27 (was 477 stars, 54 forks at 5 days post-launch in June 2026).

---

## Known gaps

As of February 2026, the community tooling ecosystem has notable gaps:

| Gap | Description |
|-----|-------------|
| **Skills usage analytics** | ✅ **FILLED**: [Skillsight](https://github.com/PackmindHub/skillsight) (Packmind, launched May 2026): self-hosted OTEL dashboard showing which skills are actually invoked per user/session. Deploy with caveats (see [Skills Observability](#skills-observability)). |
| **Visual skills editor** | No GUI for creating/editing `.claude/skills/`: must edit YAML/Markdown manually |
| **Visual hooks editor** | No GUI for managing hooks in `settings.json`: requires JSON editing |
| **Unified admin panel** | Partial overlap: Opcode documents session, usage, MCP, and instruction management. This refresh did not validate an end-to-end administration workflow; see the [cockpit evaluation](../../docs/resource-evaluations/agent-workspace-cockpits.md#opcode) |
| **Session replay** | ✅ **FILLED**: [Entire CLI](#entire-cli) stores each agent session as a checkpoint linked to its commit, explainable with `entire checkpoint explain` and resumable with `entire session resume` |
| **Automated `.claude/` security scanning** | ✅ **FILLED**: [AgentShield](https://github.com/affaan-m/agentshield) (launched Feb 2026): 102-rule scanner with A–F grading, `--fix`, and GitHub Action integration |
| **Agent-native issue tracking** | No established tool for markdown-based, git-committable issue tracking with Claude Code. [fp.dev](https://fp.dev/) is an early-stage solution (local-first, `/fp-plan` + `/fp-implement` skills, diff viewer) but lacks adoption signals and requires Apple Silicon for the desktop app. The Tasks API covers state persistence but issues aren't git-committable. |
| **Per-MCP-server profiler** | No way to measure token cost attributable to each MCP server individually |
| **Cross-platform config sync** | No tool syncs Claude Code config across machines (must manual copy `~/.claude/`) |
| **Programmatic sandboxed orchestration** | Watch: [Sandcastle](https://github.com/mattpocock/sandcastle) (`@ai-hero/sandcastle`, Matt Pocock): TypeScript API for running agents in Docker/Podman/Vercel containers with branch strategy management and prompt templating. Unique niche but not guide-ready at v0.5.x (active bugs, TypeScript-only, requires separate `ANTHROPIC_API_KEY`, Docker/Podman hard dependency). Revisit at v1.0. |
| **Cross-platform agent-human chat bridge with governance** | Watch: [Switch](https://github.com/sandbox-quantum/switch) (Flint AI / SandboxAQ): Matrix-based bus connecting heterogeneous agents (Claude Code, Codex, OpenCode, anything speaking its protocol) and humans in the same room, relayed bidirectionally into Slack, Microsoft Teams, Discord, Telegram, and Mattermost, with a centralized owner-inheritance authorization model. No comparable multi-platform, multi-framework bridge exists elsewhere in this list; agent-chat above is the closest name match but is a read-only local dashboard, not a live external bridge. Pre-1.0 (`0.21.0`), 252 stars at 6 weeks, bus factor close to 1. Evaluation: [switch-agent-human-chat-bridge.md](../../docs/resource-evaluations/switch-agent-human-chat-bridge.md). |

---

## Recommendations by persona

| Persona | Recommended Tools | Rationale |
|---------|-------------------|-----------|
| **Solo developer** | ccusage + claude-code-viewer | Cost awareness + session history review |
| **Small team (2-5)** | ccusage + Conductor or multiclaude | Cost tracking + parallel development |
| **Enterprise** | ccusage (MCP) + custom dashboards | Programmatic cost data + audit trails |
| **Python-centric** | ccburn + Claude Chic | Native Python ecosystem tools |
| **Multi-agent user** | Toad or Conductor | Unified agent management |
| **Config-heavy setup** | claude-code-config + AIBlueprint + Caliber | TUI config management + scaffolding + drift detection |
| **Codebase newcomer / monorepo** | Graphify | Build graph once, query structure instead of re-reading files every session |
| **Team skills adoption** | Skillsight | Measure which skills are actually invoked across the team, identify dead skills |
| **Reads Claude's output in the terminal, shares it in Slack or docs** | prismantis | Tables, diffs and mermaid diagrams drawn in color instead of Markdown source; copy buttons and `listMarker: dash` for clean pastes |
| **Over-engineering fighter** | Ponytail | Force the laziest solution that works; its README reports about 54% less code on average, and third-party cost results are mixed |

---

## Related resources

- [Observability](../ops/observability.md) - DIY session monitoring, logging hooks, cost tracking scripts
- [AI Ecosystem](./ai-ecosystem.md) - Complementary AI tools (Perplexity, Gemini, NotebookLM)
- [MCP Servers Ecosystem](./mcp-servers-ecosystem.md) - Validated community MCP servers
- [Architecture](../core/architecture.md) - How Claude Code works internally
- [Ultimate Guide Section 8](../ultimate-guide.md) - Plugin system and marketplaces

## Go further

- [AI Ecosystem](./ai-ecosystem.md) - complementary AI tools and integrations
- [Examples](../../examples/README.md) - ready-to-use Claude Code templates
