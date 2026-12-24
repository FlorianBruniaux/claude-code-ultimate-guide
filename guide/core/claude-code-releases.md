---
title: "Claude Code Release History"
description: "Condensed changelog of official Claude Code releases with highlights and breaking changes"
tags: [reference, release]
canonicalURL: "https://cc.bruniaux.com/releases/"
keywords:
  - "claude code release history"
  - "when was claude code released"
  - "what is the most recent version of claude code"
  - "anthropic claude changelog june 2026 release notes"
---

# Claude Code release history

> Condensed changelog of Claude Code official releases.
> **Full details**: [github.com/anthropics/claude-code/CHANGELOG.md](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)
> **Release dates**: UTC publication dates from the [official npm package metadata](https://registry.npmjs.org/@anthropic-ai%2Fclaude-code). Only versions with upstream changelog entries are included.
> **Machine-readable**: [claude-code-releases.yaml](../../machine-readable/claude-code-releases.yaml)

**Latest**: v2.1.358 | **Updated**: 2026-12-24

---

## Quick jump

- [v2.1.358](#v21358-2026-12-24): Windows auto mode checks `rm` in Git Bash when its target is not written out
- [v2.1.357](#v21357-2026-12-23): maintenance release
- [v2.1.356](#v21356-2026-12-22): maintenance release
- [v2.1.355](#v21355-2026-12-22): maintenance release
- [v2.1.354](#v21354-2026-12-21): ⭐ Opus 5.6 and Sonnet 5.6 as default models, connector file transfers, `sandbox.filesystem.ask` and corrected `/usage` totals
- [v2.1.353](#v21353-2026-12-18): ⭐ skills from MCP servers generally available, `earlier_results` in JSON output and auto mode told your block rules
- [v2.1.352](#v21352-2026-12-17): ⭐ `/code-review --stack`, MCP parameter permission rules, `pluginRedirects` and `/v1/messages/` proxy paths
- [v2.1.351](#v21351-2026-12-16): maintenance release
- [v2.1.350](#v21350-2026-12-16): maintenance release
- [v2.1.349](#v21349-2026-12-16): MCP event subscriptions (beta), Claude Platform docs plugin, 64 concurrent subagents and a new sandbox network prompt
- [v2.1.348](#v21348-2026-12-15): `attachments` in `UserPromptSubmit` hooks, `MEMORY.md` no longer strict instructions and fullscreen selection keys
- [v2.1.347](#v21347-2026-12-14): ⭐ `/eval-builder`, allow prompt after an auto mode block, `rm` guard for home and system folders and `CLAUDE_CONFIG_DIR` breaking change
- [v2.1.346](#v21346-2026-12-11): `sandbox.allowNewRepositories`, OpenTelemetry error status and system prompts, `claude mcp get` redaction and a read-only Claude Code in the sandbox
- [v2.1.345](#v21345-2026-12-10): ⭐ resumable workflows, Shift-click selection, `/changelog` and stricter auto mode approvals
- [v2.1.341](#v21341-2026-12-09): `customHeadersHelper`, faster compaction and saved logins hidden from sandboxed commands
- [v2.1.340](#v21340-2026-12-08): `lockedEffortLevel`, background computer use on macOS, `mv` prompts in accept edits mode and a 64 KB frontmatter limit
- [v2.1.339](#v21339-2026-12-07): ⭐ account-change prompt with `CLAUDE_CODE_DISABLE_ACCOUNT_DIALOG`, Haiku 5.5 on cloud providers and ahead-of-time binaries
- [v2.1.337](#v21337-2026-12-04): `/plugin install` from a git address, skills in the background and `claude -p` exiting 1 on unchecked actions
- [v2.1.336](#v21336-2026-12-03): Enterprise Admin Console hooks and base URLs, faster Glob and status line percentages against the auto-compact window
- [v2.1.335](#v21335-2026-12-02): ⭐ `claude mcp add --web`, `Interrupt` hook event and click-to-view files in fullscreen
- [v2.1.334](#v21334-2026-12-01): folder-level REVIEW.md, `/model` search and auto-compact near 400K on 1M models
- [v2.1.333](#v21333-2026-11-30): ⭐ `REVIEW.md` in `/code-review`, stopping single workflow agents, new mod APIs and compaction change
- [v2.1.332](#v21332-2026-11-24): ⭐ skills from MCP servers (beta), `PreSkillShellCommand` hook and model alias changes on cloud providers
- [v2.1.331](#v21331-2026-11-23): Code Mode on cloud providers, plugin `optionalDependencies` and announced marketplace auto-update
- [v2.1.330](#v21330-2026-11-20): ⭐ Enterprise Admin Console sign-in, easel chart mod, 30-day scheduled tasks and stricter `rm` prompts
- [v2.1.329](#v21329-2026-11-19): hook source in the trust dialog, scheduled tasks in `/tasks`, Code Mode hook-error change and branch-wide `/code-review`
- [v2.1.328](#v21328-2026-11-18): ⭐ auto mode for Opus 4.6 and Sonnet 4.6 on third-party providers, blocking `mcp_tool` hooks and managed hook changes
- [v2.1.327](#v21327-2026-11-17): `claude mcp add-json` from stdin, `/status` config diagnostics and stricter working-directory checks
- [v2.1.326](#v21326-2026-11-16): Code Mode with agent teams, stricter permissions and a Remote Control proxy change
- [v2.1.325](#v21325-2026-11-13): zstd response decoding fix, subagent model fixes and gateway compaction fixes
- [v2.1.323](#v21323-2026-11-12): ⭐ experimental Code Mode, plugin version ranges and MCP client changes
- [v2.1.322](#v21322-2026-11-10): fast mode on Vertex AI in the global, us and eu regions
- [v2.1.321](#v21321-2026-11-09): ⭐ Claude Fable 5.2 default Fable model, `claude remote-control --settings`, MCP OAuth secret-redirect and sandbox-bypass fixes
- [v2.1.319](#v21319-2026-11-06): ⭐ `permissions.denyInsteadOfPrompting`, MCP tasks in the background, auto mode without the built-in classifier fallback and `/loop` without keepalive
- [v2.1.318](#v21318-2026-11-03): sign-in expiry in `claude auth status` and `claude -p`, `deniedMcpServers` URL matching on connectors, IDE extension no longer auto-installed
- [v2.1.317](#v21317-2026-11-02): email-address send check, `onFailure: "block"` for SDK hook callbacks, OTel plan and seat attributes, Read unchanged-file stub removed
- [v2.1.316](#v21316-2026-10-31): `CLAUDE_CODE_SUBAGENT_EFFORT`, Opus 4.8 fast mode deprecation, `--restricted` upload and PowerShell hook exit-code fixes
- [v2.1.314](#v21314-2026-10-30): ⭐ `permissions.blockWritesOutsideWorkingDirectories`, idle compaction in VS Code and Desktop, sandbox on resumed worktrees and `--setting-sources` fixes
- [v2.1.312](#v21312-2026-10-27): `oidc.user_id_claim`, large CLAUDE.md overwrite guard, `claude_code.safety_event` dropped and shorter system prompt for unrecognized cloud model names
- [v2.1.311](#v21311-2026-10-26): `ultrathink` at xhigh on current models, compaction instead of the 1M-credit stop, `SubagentStop` and no-retry fixes, signed model catalog on cloud providers
- [v2.1.310](#v21310-2026-10-23): Monitor tool on Bedrock, Vertex and Foundry, gateway beta-value fallback and a Windows quoted-command hook fail-open fix
- [v2.1.309](#v21309-2026-10-22): ⭐ sandboxed Bash no longer runs shell startup files outside the sandbox, Bash permission and worktree-isolation fixes, `sed -i` as a normal Bash edit and `claude ultrareview` workspace trust
- [v2.1.308](#v21308-2026-10-22): maintenance release
- [v2.1.307](#v21307-2026-10-21): `claude_code.safety_event` OpenTelemetry event, HTTP MCP double-send fix and `@claude review stop`
- [v2.1.306](#v21306-2026-10-21): cloud-session `claude -p` login and "prompt is too long" misreport fixes
- [v2.1.305](#v21305-2026-10-20): `sandbox.allowNestedUserNamespaces`, tool-search regression fix on Vertex and Bedrock, `allowedMcpServers` stops filtering some managed stdio servers
- [v2.1.304](#v21304-2026-10-19): `/auto-mode-setup`, Code Review levels, `--worktree` exit and mounted-drive `rm -r` fixes, tool search on by default behind custom gateways
- [v2.1.303](#v21303-2026-10-18): maintenance release
- [v2.1.302](#v21302-2026-10-16): `CLAUDE_CODE_AUTO_MODE_MODEL`, idle compaction toggle in `/config`, `claude -p` default mode on third-party providers and fork subagents on by default outside the terminal
- [v2.1.301](#v21301-2026-10-15): retry watchdog usage-limit cap, classifier fields on `tool_decision` events, `WorktreeCreate` worktree removal and Grep/Glob failure fixes
- [v2.1.300](#v21300-2026-10-14): cache-write split in OpenTelemetry, validated hook `updatedInput`, SessionEnd and MCP schema 400 fixes
- [v2.1.299](#v21299-2026-10-14): ⭐ idle compaction before prompt cache expiry, sandbox symlink and `--plugin-dir` escape fixes, MCP allow rules scoped to the named server
- [v2.1.296](#v21296-2026-10-09): subagent `autoCompactWindow`, Read `allow_large`, `BASH_ARGV0` permission fix and Edit refusing non-UTF-8 files
- [v2.1.295](#v21295-2026-10-08): `onFailure: "block"` hooks, OSC 7501 terminal status, `[1m]` beta fallback and a 32-skill subagent preload cap
- [v2.1.294](#v21294-2026-10-08): instruction-style `prompt` and `agent` hooks block what they describe
- [v2.1.293](#v21293-2026-10-07): ⭐ Claude Haiku 5.5 becomes the default Haiku model, compaction redo fix and HTTP MCP memory leak fix
- [v2.1.292](#v21292-2026-10-06): `claude plugin install --marketplace`, Agent tool `effort` parameter, UNC-path permission fix and stdio MCP protocol 2026-07-28 by default
- [v2.1.291](#v21291-2026-10-06): cloud-session permission-answer regression fix
- [v2.1.290](#v21290-2026-10-05): `claude attach`/`logs` by name, Bash permission-check fixes, WebFetch `offset` and an hourly WebSearch budget
- [v2.1.289](#v21289-2026-10-03): Fixed managed-machine permission rules bypassed by user-installed mods, Bash deny/ask rules under sandbox auto-allow, and Read deny rules through IDE symlinks
- [v2.1.288](#v21288-2026-10-02): Added mod selection access via $.ui.selection(), draft recovery with Up after Ctrl+C, and MCP re-authentication prompts for additional OAuth scopes
- [v2.1.287](#v21287-2026-10-01): Claude Mods and the "You should know" side agent, 1M context by default on Bedrock, Vertex and Foundry, MCP URL prompts and `rm` safeguard fix
- [v2.1.286](#v21286-2026-09-30): permission-prompt stack count, single retry budget per model call, stricter `--bare`, resume and secret-redaction fixes
- [v2.1.285](#v21285-2026-09-29): `allowedProviders`, `claude --desktop`, time-limited background commands, 1M context behind custom base URLs and permission-check fixes
- [v2.1.284](#v21284-2026-09-28): Sonnet 5.5, auto mode by default in interactive sessions, Ultracode toggle and stream and compaction recovery fixes
- [v2.1.283](#v21283-2026-09-25): `deniedModels` and exact `availableModels` matching, `/doctor prompt-audit` and MCP lifecycle fixes
- [v2.1.282](#v21282-2026-09-24): `maxProseWidth`, project-level OpenTelemetry variables ignored and managed-settings validation fixes
- [v2.1.281](#v21281-2026-09-23): MCP browser flows and validation, gateway controls, send-now backgrounds tools and tighter auto-mode review
- [v2.1.280](#v21280-2026-09-22): Opus 5.5, Opus default on Pro and Team Standard, symlink-write permission fix and VS Code dialogs
- [v2.1.278](#v21278-2026-09-19): server-side auto mode classifier by default, with no classifier-overhead charge
- [v2.1.277](#v21277-2026-09-18): AGENTS.md as project instructions, subagent results framed as subagent output and the TaskOutput tool removed
- [v2.1.276](#v21276-2026-09-18): proxy and gateway 400 regression fix
- [v2.1.275](#v21275-2026-09-17): claude.ai skill and plugin sync, send-now key and plugin URL credential redaction
- [v2.1.274](#v21274-2026-09-16): MCP startup wait bound, tool_use_id retry-loop fix and `sdk` MCP entries skipped
- [v2.1.273](#v21273-2026-09-15): gateway hint headers, managed MCP restriction fix and local auto-mode classifier on cloud providers
- [v2.1.272](#v21272-2026-09-14): maintenance release
- [v2.1.271](#v21271-2026-09-14): per-command `allowed_domains` in auto mode, `omitClaudeMd` agents and bounded Monitor watches
- [v2.1.270](#v21270-2026-09-12): read-only git permission-prompt regression fix
- [v2.1.269](#v21269-2026-09-11): plugin evaluations, output-style switching and security fixes
- [v2.1.268](#v21268-2026-09-10): compatible-endpoint fix, WebFetch deadline and Artifact permission changes
- [v2.1.267](#v21267-2026-09-09): effort caps and prompt-cache fixes
- [v2.1.266](#v21266-2026-09-08), [v2.1.265](#v21265-2026-09-08), [v2.1.263](#v21263-2026-09-06): gateway fix, plugin folders and maintenance

- [2.1.x Series (January-August 2026)](#21x-series-january-august-2026): `/skill-doctor` unused-skill audit + `bashOutputMaxChars`/`taskOutputMaxChars` limits + resumed-session hook-output fix (2.1.261), ⭐ `/diff` panel for live uncommitted-change review + parenthesis/regex permission-rule security fixes + Fable `[1m]` tag fix (2.1.260), ⭐ `managedMcpServers` org-wide MCP setting + `--permission-prompts none` + concurrent-session `~/.claude.json` corruption fix + Bash `Read()` deny-rule gap closures (2.1.259), macOS 12 launch regression fix + remote/scheduled session empty-content fix (2.1.258), ⭐ Claude Fable 5.1 becomes the default Fable model (1M context) + Containment Escape auto-mode rule + `permissions.blockReadsOutsideWorkingDirectories` + project-level `bypassPermissions` now ignored (2.1.257), bug fixes: task-output-swap error on Mac + "always allow" save fix + Remote Control stall fix (2.1.252), ⭐ `PreModelSwitch`/`PostModelSwitch` hooks + `/usage` spend-limit bar + symlink/plugin-path/sandbox-output security fixes + `CLAUDE_CODE_SUBAGENT_MODEL` now a default not an override (2.1.251), bug fixes (2.1.250), ⭐ `--restricted` mode removing command/code/WebFetch tools + Bedrock/Vertex/Foundry cross-session messaging + hourly prompt-cache-miss fix + per-agent `experimental.cacheTtl` (2.1.248), `SendFeedback` tool + Sonnet 5 full 1M-context auto-compact window + `/claude-api cost-optimize` + sub-agent model-404 fallback fix (2.1.247), Bash allow-rule wildcard startup warning + Auto mode tab in `/permissions` + Write tool overwrite-freeze fix + non-interactive session auto-continue on stream cutoff (2.1.246), glibc 2.44 startup crash fix on Linux (2.1.245), `/usage` Loops breakdown + `modelPicker` setting + `promptCacheTtl`/`subagentPromptCacheTtl` settings + keyless Anthropic Console sign-in (2.1.243), bug fixes (2.1.241, 2.1.240), ⭐ Bedrock streaming proxy fix that stopped billing every turn twice + Windows cross-session `SendMessage`/`ListAgents` + data-residency cost premium in `/cost` + `claude-api upgrade` for the Python SDK (2.1.239), `keybindingFlavor: "readline"` + plugin marketplace `headersHelper` + long-session memory-growth fix + self-hosted-runner graceful shutdown and proxy auth headers (2.1.238), built-in "Concise" output style + gateway prompt-caching fix (2.1.237), `ANTHROPIC_DEFAULT_MODEL` + `notify_when_idle` on cross-session `SendMessage` + macOS sandbox wildcard read-deny precedence + auto-mode classifier parity on Bedrock/Vertex/Foundry (2.1.236), prompt-input `spellcheck` setting + permission dialogs matching what a grant covers + lighter background cloud sessions (2.1.235), ⭐ NT-namespace (`\??\`) path rejection across every pre-approval file access + GitLab MR badge in footer/statusline + auto-continue when a claude.ai usage limit resets + `claude-api` skill context cost cut from ~200K to ~25K tokens (2.1.234), todo/task tools removed on Opus 4.8/Sonnet 5/Fable 5/Mythos 5 and newer + `CLAUDE_CODE_TOOL_MEMORY_LIMIT` memory cgroups on Linux + NT `\??\` UNC-validation bypass fixed + 2.1.232 Bash permission changes reverted (2.1.233), ⭐ subagent forking on by default + `@`-mention another session by name + GitLab plugin marketplaces and token redaction + PowerShell/Git Bash/nested-repo-trust security fixes (2.1.232), MCP OAuth redirect URI fix for pre-registered clients (2.1.231), plugin marketplace `command` sources + streaming duplication fix + narrow-terminal and Windows-path crash fixes + `/commit-push-pr` dangerous-flag approvals + VSCode session groups (2.1.229), claude.ai-synced skill hardening + Write tool overwrite rule for newer models + memory-folder cleanup fix (2.1.228), Fable usage-credits prompt fix for Max + `claude-code-action` Bash fix (2.1.227), bug fixes (2.1.226), gateway spend-limit warning + `SendMessage` to Remote Control sessions on other machines + `CLAUDE_CODE_OAUTH_TOKEN` 401 fix (2.1.225), ⭐ self-hosted environments (`claude self-hosted-runner`) + cross-session `SendMessage` + `archive` plugin source + sandbox credential masking + 200-subagent cap removed (2.1.224), ⭐ security fixes for Bash/PowerShell permission-check bypasses (hidden command parts, tab/Unicode padding, workflow-script sandbox escape via dynamic `import()`) + `/review` becomes a `/code-review` alias + owner wildcard marketplace entries + `/teleport` hint (2.1.223), ⭐ security fix for worktree-isolated sessions running destructive git commands against the main checkout + PreToolUse auto-allow bypass fix + Remote Control auto-start locked to user scope + ultraplan removed (2.1.222), ⭐ security fixes for a Bash zsh `[[ ]]` permission bypass and a PowerShell path-quoting bypass + VSCode Focus view + sandbox credential masking + background sessions auto commit/push (2.1.221), bug fixes (2.1.220), ⭐ Claude Opus 5 becomes the default Opus model with 1M context and fast mode at $10/$50 per Mtok + `DirectoryAdded` hook + `sandbox.network.strictAllowlist` + `workflowSizeGuideline` setting + subagent nesting restored to depth 3 + Opus 4.7 dropped from fast mode (2.1.219), ⭐ `/code-review` runs as a background subagent + agent frontmatter hooks require workspace trust + `context: fork` skills background by default + `/deep-research` manual-only + left-arrow conversation-discard fix (2.1.218), concurrent subagent cap (default 20) + `--max-budget-usd` halts background subagents + MCP truncated-output memory leak fix + emoji shortcode autocomplete + background-session symlink escape fix (2.1.217), `sandbox.filesystem.disabled` + quadratic message-normalization slowdown fix + auto-mode HTTP 401 classifier fix (2.1.216), `/verify` and `/code-review` skills no longer auto-invoked (2.1.215), ⭐ eight Bash permission-check security fixes + EndConversation tool + long-tool-call heartbeat + OTel message correlation attributes + hook `dir/**` matching narrowed to cwd (2.1.214), ⭐ `/fork` copies conversation into a background session + in-session subagent renamed `/subtask` + WebSearch/subagent-spawn session caps + MCP calls auto-background after 2min + plan-mode Bash permission-prompt security fix + Task tool `mode` param deprecated (2.1.212), `--forward-subagent-text` + permission-preview character-neutralization security fix + auto-mode PreToolUse `ask` floor + subagent model-override resume fix (2.1.211), live elapsed-time counter on tool calls + Agent tool prompt-injection hardening + `Write(path)`/`Glob(path)` permission rules deprecated (2.1.210), background-session dialog fix (2.1.209), ⭐ screen reader mode + `vimInsertModeRemaps` + `CLAUDE_CODE_PROCESS_WRAPPER` (2.1.208), ⭐ Bedrock/Vertex/AWS default to Opus 4.8 + terminal streaming perf fix + plugin shell-injection hardening (2.1.207), `/doctor` full setup checkup + `/commit-push-pr` push-remote auto-allow + background agents upgrade after update (2.1.206), ⭐ `/doctor` becomes full setup checkup (`/checkup` alias) + agent view classifier headlines + auto mode blocks transcript tampering (2.1.205), SessionStart hook streaming fix in headless sessions (2.1.204), login-expiry warning + manual-mode footer badge + background-agent stability fixes (2.1.203), dynamic workflow size setting + workflow OTel attributes (2.1.202), Sonnet 5 harness reminder role fix (2.1.201), ⭐ permission mode 'default' renamed 'Manual' + AskUserQuestion no longer auto-continues (2.1.200), retry hardening + subagent partial-work fixes + stacked slash-skill loading (2.1.199), ⭐ subagents background by default + Claude in Chrome GA (2.1.198), ⭐ Claude Sonnet 5 default model + native 1M context (2.1.197), org default models + clickable file attachments + security fix for self-approved `.mcp.json` servers (2.1.196), bug fixes: hook exact-match + voice dictation + background agents (2.1.195), ⭐ OTel response event + `autoMode.classifyAllShell` + bash path autocomplete (2.1.193), ⭐ `/rewind` after `/clear` + ~37% CPU streaming reduction + MCP reliability improvements (2.1.191), bug fixes (2.1.190), ⭐ `sandbox.credentials` + org model restrictions + MCP 5-min timeout (2.1.187), ⭐ `claude mcp login/logout` + `!` bash auto-response + background subagent permission prompts (2.1.186), stream-stall hint improved to 20s delay (2.1.185), ⭐ auto mode safety blocks destructive git/terraform ops (2.1.183), ⭐ `/config key=value` inline setting syntax + subagent panel improvements + 30+ bug fixes (2.1.181), bug fixes: connection drops + WSL2 scroll (2.1.179), ⭐ `Tool(param:value)` permission syntax + nested skills + auto mode classifier (2.1.178), ⭐ session titles in conversation language + `enforceAvailableModels` (2.1.176, 2.1.175), `wheelScrollAccelerationEnabled` + VS Code usage attribution (2.1.174), bug fixes (2.1.173), ⭐ sub-agents spawn sub-agents + Bedrock region auto-detection (2.1.172), ⭐ Claude Fable 5 (2.1.170), ⭐ `--safe-mode` + `/cd` command (2.1.169), bug fixes (2.1.168, 2.1.167, 2.1.165), `fallbackModel` + deny rule glob + thinking disable + hardened SendMessage (2.1.166), `requiredMinimumVersion`/`requiredMaximumVersion` + `/plugin list` + Stop hook additionalContext (2.1.163), Quieter startup + agents waitingFor + slash-command fill-in (2.1.162), OTEL custom dimensions + agents done/total + parallel tool-call isolation (2.1.161), `ultracode` keyword replaces `workflow` + security prompts for startup files + Edit after grep (2.1.160), internal infra (2.1.159), Auto mode on Bedrock/Vertex/Foundry for Opus 4.7/4.8 (2.1.158), plugin auto-load from `.claude/skills` + `claude plugin init` + 20+ bug fixes (2.1.157), Opus 4.8 thinking-blocks crash fix (2.1.156), Opus 4.8 + dynamic workflows + lean system prompt default (2.1.154), /model saves as default (IDE parity) + modelPicker keybinding rename (2.1.153), code-review fix applies to working tree, disallowed-tools frontmatter, MessageDisplay hook, auto mode opt-in removed, 35+ bug fixes (2.1.152), internal infra (2.1.150), /usage per-category breakdown (skills/subagents/plugins/MCP), GFM task list checkboxes, PowerShell permission bypass security fix, sandbox worktree write allowlist fix, allowAllClaudeAiMcps enterprise setting, 20+ bug fixes, pinned background sessions (Ctrl+T), /code-review --comment for inline GitHub PR comments, auto-updater improvements, Bash exit-127 hotfix, /code-review command (renamed from /simplify) with effort level, AskUserQuestion restored in auto mode, agents --json, /plugin previews before install, permission-prompt bypass security fix, /resume lists background sessions, /model session-only (d for default), usage credits rename, 75s startup hang fix, plugin dependency enforcement, projected context cost in /plugin, worktree.bgIsolation: "none", fast mode Opus 4.7 default, new claude agents dispatch flags, SKILL.md root-level plugin surfacing, hook terminalSequence, claude agents --cwd, Rewind summarize, subagent_type case-insensitive, plugin folder warnings, agent view (Research Preview), /goal command, hook args exec form + continueOnBlock, settings.autoMode.hard_deny, CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL, MCP /clear disappear fix, 40+ UI fixes, worktree.baseRef setting, effort level in hooks, CLAUDE_CODE_SESSION_ID in Bash env, CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN, MCP memory fix (10GB+ RSS), subagent skills fix, 40+ bug fixes, Worktree isolation, background agents, ConfigChange hook, Fast mode Opus 4.6, 1M context, claude.ai MCP connectors, remote-control, auto-memory, /copy command, HTTP hooks, worktree config sharing, ultrathink re-introduced, InstructionsLoaded hook, 4 security fixes, Agent model override restored, 12x SDK token cost reduction, /context actionable suggestions, modelOverrides setting, 1M context Opus 4.6 default for Max/Team/Enterprise, MCP elicitation, PostCompact hook, /effort command, Opus 4.6 64k/128k output tokens, allowRead sandbox setting, /branch command, StopFailure hook, streaming line-by-line, --console auth flag, SessionEnd fix, enterprise retry fix, rate_limits statusline field, effort frontmatter for skills, --channels MCP research preview, --bare flag, worktree session resume fix, MCP query collapsing, managed-settings.d/ drop-in, CwdChanged/FileChanged hooks, transcript search, credential scrubbing, PowerShell tool Windows preview, conditional hooks if field, MCP headersHelper multi-server env vars, headless AskUserQuestion hooks, X-Claude-Code-Session-Id header, Jujutsu/Sapling VCS exclusions, @ mention token reduction, Read tool compact format, Cowork Dispatch fix, PermissionDenied hook, thinking summaries off by default, "defer" PreToolUse permission, CLAUDE_CODE_NO_FLICKER, /powerup interactive lessons, PowerShell hardened permissions, SSE linear-time performance, MCP 500K result override, disableSkillShellExecution, plugin bin/ executables, Edit tool shorter anchors, interactive Bedrock wizard, forceRemoteSettingsRefresh, /cost per-model breakdown, interactive /release-notes, Linux sandbox apply-seccomp fix, Bedrock Mantle support, high effort default for API/enterprise users, Bedrock auth fix, NO_FLICKER focus view (Ctrl+O), refreshInterval status line, 30+ bug fixes, Vertex AI wizard, Monitor tool, CLAUDE_CODE_PERFORCE_MODE, Bash security hardening, subprocess PID namespace sandboxing, /team-onboarding command, OS CA cert store trust by default, /ultraplan auto-cloud-environment, 40+ bug fixes, PreCompact hook blocking, EnterWorktree path param, plugin monitors, /proactive alias, WebFetch CSS/JS stripping, /doctor status icons, thinking hints sooner, ENABLE_PROMPT_CACHING_1H, /recap session context, built-in slash commands via Skill tool, /undo alias, rotating extended-thinking indicator, /tui fullscreen command, push notification tool, --resume resurrects scheduled tasks, /focus command, autoScrollEnabled config, session recap for telemetry-disabled, 30+ bug fixes, Opus 4.7 xhigh effort, /ultrareview cloud code review, /less-permission-prompts skill, Auto mode for Max subscribers, plan files named after prompts, read-only bash glob patterns no prompt, interactive /effort slider, many bug fixes, native binary spawning, sandbox.network.deniedDomains, security hardening exec wrappers, crash fix permission dialog, /resume 67% faster, inline thinking progress, sandbox dangerous-path security fix, agent frontmatter hooks via --agent, many terminal and UI bug fixes, default effort high for Pro/Max on Opus 4.6+Sonnet 4.6, native bfs/ugrep on macOS/Linux, /model persistence across restarts, Opus 4.7 1M context fix, 15+ bug fixes, vim visual mode, /usage merged from /cost+/stats, custom named themes, hooks invoke MCP tools, DISABLE_UPDATES env var, wslInheritsWindowsSettings, 15+ bug fixes, /config settings persist to settings.json, --from-pr multi-platform support, agent frontmatter honors tools+permissionMode, blockedMarketplaces security fix, TaskList ordering fix, 30+ bug fixes, Windows no longer requires Git Bash (PowerShell fallback), claude ultrareview CI subcommand, ${CLAUDE_EFFORT} in skills, alwaysLoad MCP option, plugin prune, PostToolUse output replacement for all tools, ANTHROPIC_BEDROCK_SERVICE_TIER, PR URL in /resume search, OAuth 401 hotfix, gateway /v1/models listing in /model picker, claude project purge, OAuth paste code for WSL2/SSH/containers, security fix allowManagedDomainsOnly/allowManagedReadPathsOnly, Windows PowerShell 7 as primary shell, 40+ bug fixes, EnterWorktree branch from local HEAD fix, --plugin-dir .zip support, --channels console auth, /mcp tool count per server, parallel bash tool call fix, sub-agent prompt cache fix, 35+ bug fixes, --plugin-url flag, CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE, Ctrl+R all-projects history restored, skillOverrides fix, 1h cache TTL fix, OAuth refresh race fix, 20+ bug fixes, VS Code Windows activation fix, Mantle auth fix
- [2.0.x Series (Nov 2025 - Jan 2026)](#20x-series-november-2025---january-2026): Opus 4.5, Claude in Chrome, Background agents
- [Breaking Changes Summary](#breaking-changes-summary)
- [Milestone Features](#milestone-features)
- [Product changes outside the CLI changelog (September-October 2026)](#product-changes-outside-the-cli-changelog-september-october-2026)

---

## Product changes outside the CLI changelog (September-October 2026)

These changes affect Claude Code users but do not appear in the CLI changelog. Each was checked on 2026-11-01 against the linked official page, except the week of 2026-09-07 row, checked on 2026-12-01.

| Date | Change | Who it affects | Source |
|------|--------|----------------|--------|
| 2026-10-30 | Fast mode for Opus 4.8 deprecated; removal scheduled for November 30, 2026, with no fallback to standard Opus 4.8 | Anyone using `/fast` on Opus 4.8 | [CLI changelog 2.1.316](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md) |
| 2026-10-28 | Messages API and Token Counting API maximum request size raised from 32 MB to 128 MB on the first-party Claude API | API and Agent SDK users with large payloads | [API release notes](https://platform.claude.com/docs/en/release-notes/api) |
| 2026-10-22 | Claude Models on Google Cloud (Anthropic managed): the Claude API operated by Anthropic and reached through your Google Cloud project | Google Cloud organizations | [API release notes](https://platform.claude.com/docs/en/release-notes/api) |
| 2026-10-15 | Code Review out of research preview, available to Team and Enterprise organizations | Team and Enterprise admins | [Code Review is now generally available](https://claude.com/resources/articles/code-review-is-now-generally-available) |
| 2026-10-09 | Claude Managed Agents can use dynamic workflows, in beta (`managed-agents-2026-04-01` header) | Managed Agents builders | [API release notes](https://platform.claude.com/docs/en/release-notes/api) |
| 2026-10-07 | Monthly Claude Platform API credits for Max, Ultra and Team plans | Max, Ultra and Team subscribers | [Monthly API credits](https://support.claude.com/en/articles/17154008) |
| 2026-10-06 | New Cowork tasks and new scheduled tasks on Pro, Max and Ultra run in the cloud; existing scheduled tasks keep running on your computer | Cowork and scheduled-task users | [Use Claude Cowork](https://support.claude.com/en/articles/15520349) |
| 2026-09-30 | Sonnet 4.5 (`claude-sonnet-4-5-20250929`) deprecated, retirement on the Claude API scheduled for November 30, 2026 | Anyone pinning that model ID | [API release notes](https://platform.claude.com/docs/en/release-notes/api) |
| 2026-09-23 | Cloud sessions (previously Claude Code on the web) generally available | Pro, Max, Ultra, Team and eligible Enterprise seats | [Claude Code on the web](https://claude.com/resources/articles/claude-code-on-the-web) |
| 2026-09-17 | Projects redesigned around threads and a coordinator, in beta in Claude Code; threads run in the cloud | Pro, Max and Ultra | [Projects redesigned](https://claude.com/resources/articles/projects-redesigned) |
| 2026-09-14 | The Messages API can compact a conversation on demand, in beta (`compact-2026-09-04` header) | API and Agent SDK builders | [API release notes](https://platform.claude.com/docs/en/release-notes/api) |
| Week of 2026-09-07 | Any pane in the Claude Code Desktop app, such as the diff or terminal, can be popped out into its own window and docked back | Claude Code Desktop app users | [What's new, week 37](https://code.claude.com/docs/en/whats-new/2026-w37) |
| Week of 2026-08-31 | Background computer use in the Claude Code Desktop app on macOS, in beta | Pro and Max | [What's new, week 36](https://code.claude.com/docs/en/whats-new/2026-w36) |

The Max 20x plan is now called Ultra and Max 5x is now called Max (pages updated 2026-10-31); see [Subscription plans & limits](../ultimate-guide.md#subscription-plans--limits).

---

## 2.1.x series (January-August 2026)

### v2.1.358 (2026-12-24)

- **Improved**: On Windows, auto mode checks an `rm` in Git Bash whose target isn't written out, such as `cd out && rm -rf *`, instead of asking or refusing.

### v2.1.357 (2026-12-23)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.356 (2026-12-22)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.355 (2026-12-22)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.354 (2026-12-21)

- ⭐ Claude Opus 5.6 (`claude-opus-5-6`) and Claude Sonnet 5.6 (`claude-sonnet-5-6`) become the default Opus and Sonnet models on most plans and providers, both with 1M context, at $4/$20 and $2/$10 per Mtok. Opus 5.5 and Sonnet 5.5 picks saved to your account move to 5.6, while model IDs in settings stay; `/model claude-opus-5-5` goes back. Effort starts at medium on both new models, so a level or auto-compact window saved for 5.5 must be set again with `/effort` or `/autocompact`. On Enterprise plans the 5.6 models start off and an admin turns them on; the default stays on Opus 5.5 for now there. Opus 5.6 and Sonnet 5.6 are not yet on Bedrock's Mantle endpoint, and the Claude apps gateway stays on the 5.5 models until an admin lists 5.6 under `models`.
- Provider changes: fast mode for Opus 5.6 arrives on Google Cloud's Agent Platform and Claude Models on Google Cloud (Anthropic managed), and new fast-mode sessions stay on Opus 5.5 where Opus 5.6 can't run fast. The default Opus requires data retention unless your organization is confirmed for zero data retention with it (`ANTHROPIC_DEFAULT_OPUS_MODEL` keeps Opus 5.5). Foundry's default becomes Sonnet 5.6, Bedrock stays on an older Opus and Sonnet in the EU, Japan and Australia until they get a 5.6 profile, and Agent Platform and most Bedrock regions move to 5.6, where requests fail or hang without quota unless `ANTHROPIC_DEFAULT_OPUS_MODEL` and `ANTHROPIC_DEFAULT_SONNET_MODEL` are set. `sonnet` and `opusplan` become Sonnet 5.6 in most Bedrock regions and on Claude Platform on AWS, which turns the to-do list off (`CLAUDE_CODE_ENABLE_TODO_TOOLS=1` keeps it). Sonnet 5.6 gives an error if `CLAUDE_CODE_EXTRA_BODY` sets thinking to `disabled` or `between_tools` (breaking).
- New in the terminal, VS Code and the desktop app (not `-p`): sending local files to connectors that support it, with a question before the first file to each, and saving files that connectors offer in `connector-downloads` under `~/.claude/projects`; on Team and Enterprise an owner turns on File transfers. Shift+Up/Down sets effort. `sandbox.filesystem.ask` lists paths that sandboxed commands can't open until you allow them on a prompt. A notice appears when you resume a conversation still open elsewhere, and a startup warning plus a `/status` line appear when auto memory's `MEMORY.md` is over its 200-line or 25KB load limit. `/goal` takes up to 8,000 characters and stops sooner once the goal is met, `/doctor prompt-audit` checks saved memories for writing-style rules that degrade output, and Code Review gains optional monthly spend limits per repository.
- Other changes: `mcp_tool` hooks retry instead of blocking when their server restarts, so they may run twice (`"onFailure": "block"` blocks if the retry fails); managed `PostToolUse` hooks can no longer turn a failed tool call into a success; plugins installed from npm need npm 7 or later; @-mentions leave out some symlinks that lead outside the project; and the `SubagentStop` structured-output change from 2.1.353 is reverted (use a `PreToolUse` hook on `StructuredOutput`).
- Fixes cover `/usage` Stats showing token totals two to three times too high, `claude -p` exiting before a background subagent reported back or stopping background workflows after 10 minutes, prompt cache misses after a restart in `claude -p` and SDK sessions, `/code-review --base <branch>` reviewing that branch instead of your changes (regression in 2.1.349), deleting a background session removing another session's worktree and uncommitted changes, and saves over sshfs emptying a file.

### v2.1.353 (2026-12-18)

- ⭐ Skills from MCP servers are generally available. `claude -p --output-format json` adds `earlier_results`, the answers of earlier turns when background work starts another turn. `ctrl+x d` denies a blocked site or command and goes on to the next prompt. Fullscreen gains image thumbnails in Ghostty and kitty, link tooltips and a hand pointer over buttons, except on third-party providers. Claude Opus 4.1 gets retirement warnings: it retires on Bedrock on January 8, 2027 and was retired on Vertex on September 14, 2026. `claude doctor` shows when a policy disables Claude in Chrome and warns about Windows-style sandbox paths on macOS and Linux.
- Auto mode shows Claude the block rules from your settings (`permissions.deny`, `autoMode.soft_deny`, `autoMode.hard_deny`) on every provider, so it runs into them less often, and its block prompt shows Claude's description of the command. The folder trust dialog at launch shows only the folder or repository being trusted, one warning and a docs link. Sandbox prompts about blocked sites shrink to two lines under the blocked call, and deleting a site rule in `/permissions` ends its "always allow" without a restart. Workflows in cloud and Remote Control sessions continue by themselves after a restart.
- With `ANTHROPIC_AUTH_TOKEN` and a custom `ANTHROPIC_BASE_URL`, `x-api-key` is set only by `ANTHROPIC_API_KEY`, `apiKeyHelper` or a custom header; set one if your proxy answers 401. `disableAllHooks`, `disableSkillShellExecution` and `"skipWebFetchPreflight": false` in user settings win over a project's `.claude/settings.json`, but not over `settings.local.json`. `mcp_tool` hooks block the action they guard in some cases when their server's connection or session is lost (`"onFailure": "continue"` lets it go ahead), and a gateway's managed settings turning on `sandbox.autoAllowBashIfSandboxed` need your approval. From January 6, 2027, native installs stay on their version when a release channel moves back to a release before 2.1.353. Self-hosted runners add Claude Tag configurations through `claude self-hosted-agent-proxy` (public beta, Linux) and `--hide-token-from-sandbox`; their git reads without workspace trust fail on a split index and refuse to search submodules (breaking).
- Fixes cover `find` commands with both `-prune` and `-delete` deleting files in the pruned folder (now refused), `/rewind` overwriting files that only the previous conversation edited after `/resume`, `claude purge` deleting memory shared with a similarly named project, an invalid managed `sandbox` value turning the sandbox on and blocking all sites on macOS (regression in 2.1.352), Claude inventing tool calls and test results with `--tools ""`, and MCP tool calls failing when only an HTTP server's notification stream had dropped.

### v2.1.352 (2026-12-17)

- ⭐ `/code-review --stack` reviews a branch and the branches it is stacked on in one run, with findings grouped by branch; with `--comment`, each finding goes to its own branch's pull request. Settings files accept deny and ask rules on one parameter of an MCP tool, such as `mcp__github__create_pull_request(repo:acme*)`. The `pluginRedirects` managed setting moves users from a plugin to a vetted copy in a marketplace the organization manages, keeping its enabled state and non-secret options.
- `/diff` gains tabs for the session's repositories, including ones added with `/add-dir`. `sandbox.network.allowLocalPorts` lets sandboxed commands on macOS connect to specific localhost ports. Fast mode arrives on Claude Models on Google Cloud (Anthropic managed) for Opus 5.5 and the newest Fable. `OTEL_LOG_TOOL_NAMES` logs MCP, skill and plugin names, without tool inputs, in OpenTelemetry events. The `/claude-api` skill adds Rust, and a startup warning flags a `CLAUDE_CONFIG_DIR` that starts with `~`, which is not expanded.
- Auto mode blocks a recursive delete that its safety check flags even if an ask rule covers it. On Bedrock, Vertex and Foundry or with telemetry off, commands over a minute old move to the background when a subagent has a message, and `PostToolUse` hooks then see an empty success. Pro, Max and Ultra sessions with custom certificate or TLS settings send some requests to paths under `/v1/messages/`, and all paid subscriptions behind a proxy or custom CA will on January 5, 2027 or later: proxy rules should match the `/v1/messages` prefix. Fullscreen scroll acceleration is off by default in Terminal.app, Ghostty and Rex (`wheelScrollAccelerationEnabled` turns it back on). The experimental `CLAUDE_CODE_ENABLE_XAA` MCP sign-in is removed. Self-hosted runners get breaking log-text and `EnterWorktree` changes.
- Fixes cover headless, SDK and cloud sessions losing earlier conversation on resume, workflow agents starting over after a usage limit reset, removing a worktree deleting the files of a disk or folder mounted inside it (Linux and WSL), `claude purge` deleting the sessions of a project with a similar path, Claude Desktop overwriting the signed-in account in `~/.claude.json`, and transcripts growing by gigabytes because every compaction saved another list of all tool calls.

### v2.1.351 (2026-12-16)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.350 (2026-12-16)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.349 (2026-12-16)

- Subscribing to events from MCP servers arrives as an opt-in beta on Pro, Max and Ultra. Claude Platform, a built-in plugin that searches the Claude API docs as you build, arrives on the same plans in interactive terminal sessions (turn it off in `/plugin`). A sign-in prompt appears when an MCP server or claude.ai connector asks for authentication during a tool call, and `CLAUDE_CODE_WEB_SEARCH_MODEL` chooses the model that runs web searches.
- The default limit on subagents running at once in a session rises from 20 to 64, or 32 with 4 GB of memory or less (`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` sets another). Commands with a long `sleep` run instead of being blocked, on every provider, and move to the background at their timeout or when you send a message; `PostToolUse` hooks then get little or no output. In cloud, `-p` and SDK sessions, Claude can keep waiting for or resume a background command that hit its two-hour limit.
- The sandbox's network prompt changes: a command to a site you haven't allowed fails at once, and a card asks after the turn (`Ctrl+X O` allows it this session, `Ctrl+X Y` always, and Claude retries). Sandboxed sessions on macOS and Linux run shell startup files in an empty folder, so project-only aliases and functions don't load, and sandbox paths ending in a space open only that exact name. Claude's `git status`, `diff` and `log` ask first where you trust only a folder inside the repository, except in auto mode: trust its top folder, or use `--add-dir ~` if it is your home. Interactive sessions stop loading uninstalled plugins from a project's `enabledPlugins` once its `extraKnownMarketplaces` are set up. `/design-login`, `/design consent` and `/design revoke` are removed, and `/design-sync` publishes only to Design System artifacts, now that standalone Claude Design has closed.
- Fixes cover a resumed session running a command or edit again after Claude Code was killed mid-reply, written unicode escapes such as `\u00e9` becoming characters in files and commands, Bash commands over 10,000 characters blocked because a quoted heredoc mentions a denied command (regression in 2.1.347), OpenTelemetry `api_request` events missing for stopped and retried replies, and `cost_usd` including earlier tries: each try now has its own event, so add them up for a total.

### v2.1.348 (2026-12-15)

- `UserPromptSubmit` hooks receive `attachments`: the images and documents sent with the prompt, with a file path for each image. Fullscreen mode gains `Shift+Left` at an empty prompt to select text and `Ctrl+]` to open the link under the cursor. `CLAUDE_CODE_RESTORE_CONFIG_FROM_BACKUP` lets `claude -p` restore a damaged `~/.claude.json` from its newest good backup, and `claude -p` warns on stderr when it continues although a managed hook couldn't run.
- Auto memory's `MEMORY.md` is no longer presented to Claude as instructions it must follow exactly; put strict rules in `CLAUDE.md`. `/code-review` in the terminal and cloud, on Opus 5.5 and Fable below max effort, looks for missed bugs and hides minor findings (`--include-nits` or `--include-pre-existing` shows them). The auto mode block prompt can allow commands with pipes or `&&` for the session, and `claude -p` and `dontAsk` mode run a program directly when a rule allows it but not through `xargs`.
- VS Code and `claude -p` stop before a Claude plan's chat continues on a Console API key (`/fork`, `--fork-session` or `--allow-account-switch` goes on). OpenTelemetry cost, token and request data name third-party plugins and their skills when you're signed in to Claude (`OTEL_LOG_TOOL_DETAILS=0` keeps them out). Signing out in a container that mounts `.credentials.json` also signs out the host and erases its saved plugin secrets. In `claude -p` and piped runs, `!` shell lines in skills and commands that use piped arguments beyond one plain word are left for Claude to run. Self-hosted runners get breaking changes to `--nested-model-access` and to git reads without workspace trust.
- Fixes cover Claude restarting a background command, agent, monitor or MCP call that you had stopped, Claude removing passwords and codes from auto memory after you asked it to keep them (conversations started on 2.1.341 through 2.1.346), auto mode blocking steps of a plan you had just approved, plugin marketplace updates deleting unpushed changes (now moved to `~/.claude/plugins/.trash`), Claude Code signing you out of the GitHub CLI (`gh` 2.103+), and `CLAUDE_CODE_MAX_TOOL_USE_CONCURRENCY` not limiting parallel tool calls.

### v2.1.347 (2026-12-14)

- ⭐ `/eval-builder` (beta on paid Claude plans) tests `/code-review` on your past pull requests and shows whether a `REVIEW.md` change helps. When Claude stops after auto mode blocked an action, a prompt offers to allow it: in the terminal, `ctrl+x y` always allows a command and `ctrl+x o` allows it once. VS Code and background sessions ask before a conversation continues on another account or organization (rolling out).
- A check on macOS, Linux and WSL refuses to `rm` your home folder, the whole disk or a top-level system folder, even in a script (not on self-hosted runners or with a temporary config folder). Company sign-in through device management uses `inferenceIdpOidc` and `ANTHROPIC_BASE_URL` in managed settings, with no `apiKeyHelper` script. Skills from MCP servers (beta) arrive on Bedrock, Vertex, Foundry and other clouds, though not in `claude -p`, when an admin sets `disableDirectMcpSkills` to `false`, and MCP tasks run in forks and in subagents in VS Code and Claude Desktop. `/desktop` works with an API key or Console account, and plan mode asks more often before planning when the request is unclear.
- Breaking changes: when `CLAUDE_CONFIG_DIR` is set, `~/.claude` instructions stop loading (add `@~/.claude/CLAUDE.md` to its `CLAUDE.md` and link its `rules` to `~/.claude/rules`). TLS refuses trusted root and intermediate certificates that aren't marked as a certificate authority or are limited to another use. Bash allow rules such as `Bash(rm *)` and `Bash(sed *)` no longer cover those commands when `xargs` runs them. Agent SDK apps and Claude Code GitHub Actions need the app's permission or a `Bash` allow rule for read-only commands with shell syntax such as `$` or brackets. `$N` in skills and commands is one digit, so use `$ARGUMENTS[10]` for later arguments. Bedrock, Google Cloud and Claude apps gateway requests carry one more beta header (`CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1` drops them all), and the wait for a first response on gateways and cloud providers ends at 5 minutes (`CLAUDE_STREAM_IDLE_TIMEOUT_MS` raises it).
- Fixes cover Claude being told to carry on with its last task and ask nothing after `/compact`, auto mode ignoring what you say when it decides what to allow, `WebFetch` allow rules not covering pages read through a subagent, Claude overwriting memories it hadn't read or lines another session added to `MEMORY.md`, subagents unable to write `.md` files whose names start with report, summary, findings or analysis, and prices such as `$20` in skills being overwritten by arguments.

### v2.1.346 (2026-12-11)

- `sandbox.allowNewRepositories` for macOS lets sandboxed commands clone or create git repositories inside your project. `OTEL_LOG_SYSTEM_PROMPTS` puts custom and appended system prompts on OpenTelemetry trace spans (off by default), and spans gain `error.type`, request settings and tool names. Requests through an LLM gateway carry `cc_entrypoint` in `metadata.user_id` (`CLAUDE_CODE_ATTRIBUTION_HEADER=0` leaves it out). On macOS, Claude's built-in `rg` skips `~/Library/Containers` and `~/Library/Group Containers`, which causes fewer "access data from other apps" prompts.
- Behavior changes: failed turns get the OpenTelemetry error status, so check dashboards and alerts that count it. `claude -p` with text or JSON output exits 1 when a skill or custom command can't build its prompt. `claude mcp get` hides secret header and environment values, such as `Authorization` tokens, behind `[REDACTED]`. Results of background MCP tools over 50,000 characters are saved to a file. Auto mode checks Claude's edits to scripts that your `PreToolUse` and `PermissionRequest` hooks run. The macOS and Linux sandbox keeps Claude Code's own program read-only, so run `npm ci` or update outside the sandbox when the project installs Claude Code or the Agent SDK. On Linux, the sandbox starts the system's `bwrap` and `socat` even if others come first on `PATH` (breaking; managed `sandbox.bwrapPath` and `sandbox.socatPath` pick others).
- Fixes cover deleting a background session in `claude agents` also deleting a worktree that another session uses, "Prompt is too long" after a large `CLAUDE.md` changes, Grep missing matches at the end of a line in CRLF files, commands with a `timeout` over 10 minutes stopped early in `claude -p` and SDK and cloud sessions, Claude undoing your edits to a file it wrote after you mention only some of its lines, and Git over SSH failing in the sandbox despite `allowRead` on a symlinked key.

### v2.1.345 (2026-12-10)

- ⭐ Press `p` in `/workflows` to resume a workflow that failed or that you stopped; agents that had finished don't run again. Shift-click selects text in fullscreen mode without dragging, in terminals that pass Shift-clicks to Claude Code. `/release-notes` becomes `/changelog`, which shows what's new since your last update and can be searched; the old name still works.
- `/login` offers Workforce Identity (Vertex AI) and Microsoft Entra ID (Foundry) sign-in to organizations managed in Anthropic's Enterprise Admin Console, instead of gcloud or az. New managed settings: `permissions.webFetchAllowRulesSkipAsk` fetches the sites you allow without asking, and `sandbox.allowManagedExcludedCommandsOnly` lets only admins exclude commands from the sandbox. Tool, permission and Stop hooks receive `model` and `context_window.context_window_size`. Messages that safeguards flag as cryptanalysis switch Fable 5.2 to Fable 5.1 and Opus 5.5 to Opus 5.
- Auto mode ignores approvals from hooks of skills, commands and agents (hooks in your settings and plugins can still approve), and checks sandboxed Bash commands like any other: `sandbox.autoAllowBashIfSandboxed` no longer approves them. After Claude asks you a question, the other actions it had planned in the same reply no longer run. Managed `sandbox` settings holding an invalid value are no longer ignored and can restrict commands or stop startup (breaking since 2.1.283; `claude doctor` lists most such values). `claude login` and `claude logout` point to `claude auth login` and `claude auth logout`. Self-hosted runners get several breaking changes, including what Claude Code passes to git, who can edit `--base-dir` and `--hooks-dir` startup failures.
- Fixes cover `npm install` on Node.js 18 and 20 installing 2.1.197 from June, conversations stuck on "Prompt is too long" when MCP tools are too large for one request, MCP servers skipped for up to 15 minutes after a settings fix, background hooks failing silently, and rewind overwriting your own changes after a refused edit.

### v2.1.341 (2026-12-09)

- The `customHeadersHelper` setting runs a command that adds HTTP headers to model requests, for gateways that need a short-lived token. `/compact`, auto-compact and `/rewind` write the summary directly, without a draft first. Finished agents usually stay ready in the agents view for up to 4 hours instead of one.
- Sandboxed commands no longer read saved SSH, cloud and similar logins by default; allow one with `sandbox.filesystem.allowRead`, or all with `sandbox.credentials.preset` set to `"none"`. Claude Desktop admins who want to keep access set `sandbox.credentials.preset` to `"none"` in managed settings.
- Demo mode (`IS_DEMO`) and background sessions ask for folder trust. `claude -p` stops before continuing another account's or API key's session (rolling out; `--allow-account-switch` or `CLAUDE_CODE_DISABLE_ACCOUNT_DIALOG=1` lets it continue). Dialog key hints are lower case, such as `enter to confirm`. MDM and `managed-settings.json` rules are no longer ignored when server settings hold nothing valid, and can stop startup. On Windows, Bash refuses most commands whose backslashes a `PreToolUse` hook doubled.
- Fixes cover sessions starting in auto mode when `"defaultMode": "default"` is at the top level of managed or user settings, memory growing by a gigabyte or more when Claude edits large files many times in one turn, Vertex requests refused since 2.1.340, and scheduled tasks running in several sessions at once.

### v2.1.340 (2026-12-08)

- The `lockedEffortLevel` managed setting lets admins lock the effort level for their organization. `/login` offers Google sign-in to organizations that use Vertex AI and are managed in Anthropic's Enterprise Admin Console, instead of personal gcloud credentials. Gateways gain `managed.require_loaded_settings` and sign-in audit events.
- Computer use on macOS 15 or later works in the background so you can keep using your Mac; "How Claude uses the apps you allow" in `/config` switches back. Auto mode blocks browser and simulator actions from MCP servers, such as Playwright clicks, when its safety check flags them, even if a rule allows them.
- Accept edits mode asks before every `mv`; headless, background and scheduled runs in that mode need an allow rule such as `Bash(mv *)`. Skills, commands and agents from a project or plugin no longer load when their frontmatter is over 64 KB (`/status` names the file). On Windows, Bash commands treat backslashes as Git Bash does, so check commands with two backslashes in a row. A Team or Enterprise session usually stops when its login expires instead of continuing on a saved Console sign-in. Self-hosted runner sessions use the cloud provider and sign-in command in `managed-settings.json` (breaking).
- Fixes cover messages missing from a conversation resumed after a kill mid-response, hangs when git doesn't respond, auto mode refusing actions a hook had changed, MCP tools staying unavailable after a slow remote reply, and plugins turned off by an update (regression in 2.1.339).

### v2.1.339 (2026-12-07)

- ⭐ The terminal asks before a conversation continues on a different account or organization than it started on, with options to exit, change login or continue in a copy. The dialog gains a "don't ask again" choice, and `CLAUDE_CODE_DISABLE_ACCOUNT_DIALOG=1` turns it off ([anthropics/claude-code#113656](https://github.com/anthropics/claude-code/issues/113656); the issue reporter saw the dialog from 2.1.333).
- Haiku 5.5 appears in `/model` on Bedrock, Vertex and Foundry. Code Mode gains Remote Control, `/background` and `/fork`. Sessions that connect to Anthropic directly or through a gateway warn that auto mode's built-in safety check is ending, and what will change for hooks that edit tool input.
- Binaries for every platform are compiled ahead of time: they ignore `BUN_INSPECT` and most `BUN_OPTIONS` flags and need a stack limit of at least 540 KB on Linux and macOS. On Linux, Claude Code may fail to start with `vm.overcommit_memory=2`, some `ulimit -d` values under 7 GB, or as x64 under Rosetta with its cache on. Remote Control asks in the terminal before it turns on by default; to get it back where it is now off, remove `disableRemoteControl: true`. Numeric environment variables read `64k` as 64000 and ignore durations such as `60s`. Permission prompts and questions wait while you have an unsent message. Self-hosted runners get breaking changes for `--trust-workspace false` and read-only Kubernetes config.
- Fixes cover worktrees removed although work had just been saved in them, Edit rewriting every line ending in files that mix CRLF and LF, the first message after a pause or resume being sent and counted twice, and `/btw` after a break paying for the whole conversation again.

### v2.1.337 (2026-12-04)

- `/plugin install` accepts a git address (`git@`, `https://` or `owner/repo`) in the terminal and makes the plugin usable right away. A running skill gets "Run in background" in Desktop, cloud and Remote Control sessions, except on third-party providers; `background: false` in its frontmatter keeps it in the conversation.
- Most warnings, errors and notices in the conversation start with a ∷ mark. Hooks receive `built_in` in MCP server details, set by Claude Desktop on its own servers. Mods gain scrollable panes, unbound chords, a spinner for `Progress` and picture cards.
- `claude -p` and SDK runs end with `is_error: true` and exit 1 when auto mode could not check an action; `CLAUDE_CODE_DISABLE_UNCHECKED_ACTIONS_ERROR=1` opts out. ← and `/background` refuse a session that uses `CLAUDE_CODE_OAUTH_TOKEN` from your shell when your saved login belongs to another organization. `allowedMcpServers` no longer blocks Claude Code's own Artifacts server.
- Fixes cover launches stopping when `--allowedTools` or `--tools` held an old tool name or a bare `*` (regression in 2.1.333), `/code-review` skipping some REVIEW.md rules, and many cases of later messages being blocked because an earlier one was flagged.

### v2.1.336 (2026-12-03)

- Organizations managed in Anthropic's Enterprise Admin Console can apply hooks and a status line, set a base URL for Amazon Bedrock, Mantle, Agent Platform and Foundry connections, and sign in to a Bedrock proxy through their identity provider with `/login`. The new `allowedAdminConsoleOrgUUIDs` managed setting applies such an organization's settings while still allowing API keys and tokens.
- `BASH_DEFAULT_BACKGROUND_TIMEOUT_MS` lengthens the default time limit of background shell commands in Agent SDK and cloud sessions. Glob searches only the folder a pattern names, such as `src/**/*.ts`. WebFetch gives up after 30 seconds without data (`CLAUDE_CODE_WEBFETCH_SILENCE_MS` changes it, 0 turns it off). Auto mode reviews more Bash and PowerShell commands.
- The status line's `used_percentage` and `remaining_percentage` count against the auto-compact window, like `/context`; for the full window, use `total_input_tokens / context_window_size`. Managed hooks, managed MCP servers and credential helpers no longer get an `ANTHROPIC_BASE_URL` that an Enterprise Admin Console organization sets.
- Fixes cover a freeze when an edit changed thousands of lines, worktree exits hanging up to 10 minutes on slow git, and subagents and `/clear` waiting 30 seconds where `git status` is very slow.

### v2.1.335 (2026-12-02)

- ⭐ `claude mcp add --web` adds a remote MCP server as a claude.ai connector from the terminal, on paid plans. A new `Interrupt` hook event fires when a turn is interrupted and says whether a person, another session or the system stopped it.
- In fullscreen, outside VS Code, in a git repository and a window at least 110 columns wide, clicking a file path shows the file beside the chat. Tab completes the arguments of `/model`, `/effort`, `/mcp`, `/advisor`, `/tui` and `/color`. `/claude-api harness-audit` finds agent harness code written for older models and proposes fixes as a diff. `/desktop` and `claude --desktop` arrive on Linux desktops, and `/access` lists your verification programs.
- In Enterprise Admin Console organizations, local MCP servers stop when "Allow local MCP servers" is off unless an admin's allowlist names them. `ssh.bitbucket.org` is treated as Bitbucket Cloud: update self-hosted runners whose `--git-ssh-rewrite` lists only those hosts before users' CLIs update. Computer use approvals end after 2 hours without computer use and always 24 hours after approval.
- Fixes cover `~/.claude.json` being replaced with defaults after a drive I/O error or timeout, `/import` destroying a CLAUDE.md not saved as UTF-8, and `forceLoginOrgUUID` refusing its own organization when written in capitals.

### v2.1.334 (2026-12-01)

- `/code-review` also follows REVIEW.md files in folders above a committed change. `/model` gets a search box when it lists more than 25 models, and `/config` an Auto-compact window row. `modelPricing` and gateway `pricing.overrides` gain cache-write and long-prompt keys.
- Auto-compact's per-model auto setting moves to near 400K on most current 1M models, `-p` and SDK runs included; this is rolling out, on now with third-party providers or telemetry off (see `/autocompact`). Grep applies fewer ignore files in some sessions. When a tool can't use a managed `PostToolUse` hook's rewrite, Claude gets an error that says so.
- Fixes cover requests failing with thinking turned off on models that don't accept it, sessions stuck behind gateways that rewrite API errors (`CLAUDE_CODE_DISABLE_REPLAYED_THINKING_PROBE=1` turns the retry off), Code Mode subagents stalling again in 2.1.333, and worktrees starting from the wrong branch.

### v2.1.333 (2026-11-30)

- ⭐ Local `/code-review` follows the root `REVIEW.md` on the repository's default branch. Claude can stop one running agent of a workflow while the others continue, and `/plugin` gains a Built-in tab for built-in plugins.
- Mods get many new APIs, including `$.session.load`, compare-and-set on files and `$.store`, `$.model.stream`, `$.http.stream` and new render sites.
- Compaction no longer re-attaches uploaded files, downloads or saved tool results; Claude reads them again when needed. `--allowedTools` and `--tools` stop the launch on some lists given as several values, so put the list in one value. SDK sessions end background commands, monitors and wakeups once the host is gone and no subagent runs (`CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0` opts out). Mods that match `/compact` output on door `command` break, because it now arrives on door `compaction`.
- Fixes cover many hangs, high CPU use and memory growth. On macOS and Linux, `claude -p` no longer loses the end of piped output when the reader lags. An `asyncRewake` hook that keeps exiting with code 2 stops waking Claude after 8 wakes in a row (`CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` changes the cap).

### v2.1.332 (2026-11-24)

- ⭐ Skills from MCP servers (beta) appear as `server:skill` in the `/` menu. The new `PreSkillShellCommand` hook event can refuse a skill or command's inline shell commands as it loads. On 2.1.331 and older, a settings file naming this event opens a dialog at start.
- On Google Cloud's Agent Platform and Microsoft Foundry, the `sonnet` alias becomes Sonnet 5.5. Foundry's `opus` alias becomes Opus 5.5 and its default model Sonnet 5.5: deploy `claude-sonnet-5-5` or set `ANTHROPIC_DEFAULT_SONNET_MODEL`. On Bedrock Mantle, `sonnet` means Sonnet 5, and an account without it gets an error. On Amazon Bedrock, `sonnet` stays Sonnet 4.5.
- Terminal and VS Code sessions moved to Sonnet 5 or 5.5 on Bedrock Mantle, Agent Platform and Foundry start in auto mode if no mode is set (`disableAutoMode: "disable"` prevents it). Desktop Code tab sessions default to the OpenTelemetry `service.name` `claude-code-desktop`. On Macs with computer use on, `computer-use` is a reserved skill name.
- `claude auth login` exits 1 when a claude.ai login cannot be saved. Fixes cover freezes and memory growth from endless hook output, flooding MCP servers and permission rules with several wildcards.

### v2.1.331 (2026-11-23)

- Code Mode works in terminal sessions on Amazon Bedrock, Google Cloud's Agent Platform, Microsoft Foundry and Claude Platform on AWS. Plugin manifests accept `optionalDependencies`, `claude doctor` reports API connectivity, and `claude_code.llm_request` spans carry `gen_ai.*` attributes.
- Anthropic announced that a future release, on or after November 30, 2026, will auto-update marketplaces in managed `extraKnownMarketplaces` by default. Set `"autoUpdate": false` on an entry to opt it out.
- A `PermissionDenied` hook's `retry: true` tells Claude to repeat the refused call only if you asked for that call. On Windows, check registry managed settings before upgrading: an `HKLM` policy outranks `managed-settings.json`, and a broken value can stop startup.
- Fixes cover MCP tool calls hanging up to 30 minutes on some malformed replies, compaction losing part of a summary that quoted certain XML tags, and a rewind deleting files after a failed restore.

### v2.1.330 (2026-11-20)

- ⭐ After `claude auth login`, organizations managed in Anthropic's Enterprise Admin Console apply their settings and their cloud provider or gateway. The built-in easel mod draws charts when asked and under MCP metrics results, on Pro, Max and, where available, Team and Enterprise on macOS and Linux; automatic charts can be turned off in `/config`. `CLAUDE_CODE_FULL_SIGN_IN_LINK=1` prints the full sign-in link.
- Recurring scheduled tasks and `/loop` run up to 30 days instead of 7 while their session keeps running, and say when they end. Tasks created before this release still end at 7 days. Prompt hooks accept model aliases such as `haiku` or `sonnet` in their `model` field.
- More `rm` commands aimed at the root, home, a top-level folder or the working folder ask for approval, and are refused where nobody can answer. `deniedMcpServers` name entries hide only the named claude.ai connector, not others at its URL; deny the exact URL to block them all.
- `ExitWorktree` and the worktree exit dialog no longer delete a worktree that another running Claude Code session is using. This release restores the automatic retry when `max_tokens` exceeds a model's or gateway's limit, which v2.1.329 had removed.

### v2.1.329 (2026-11-19)

- The trust dialog says where a folder's hooks are declared. Claude Desktop and other non-interactive hosts warn in the conversation when hooks in managed settings fail to load. `/tasks` lists the session's scheduled tasks, `/loop` wakeups, the goal and the conversation's forks, and `/status` names managed marketplaces that get no automatic updates.
- In Code Mode, a `PreToolUse` hook that errors no longer refuses a script's tool call, as outside Code Mode; set `"onFailure": "block"` on a command, HTTP or MCP tool hook that must refuse. Code Mode can run while OpenTelemetry events and metrics are enabled, but tracing still keeps it off.
- In new signed-in sessions, most scheduled tasks saved by earlier versions need scheduling again; `--resume` of their own session still runs them. "Exit and stop tasks" ends the session's scheduled tasks so they do not run again on resume.
- `/code-review` with no target, on most models, reviews the whole branch against the default branch. This release removed the automatic retry at the limit named in a `max_tokens` error; v2.1.330 restored it.

### v2.1.328 (2026-11-18)

- ⭐ Auto mode is available for Claude Opus 4.6 and Sonnet 4.6 on Amazon Bedrock, Google Cloud's Agent Platform, Microsoft Foundry and the Claude apps gateway. Interactive sessions with no permission mode start in it.
- `mcp_tool` hooks accept `"onFailure": "block"`, as command and HTTP hooks do. `/status` and `claude doctor` flag an OpenTelemetry exporter with no endpoint. `CLAUDE_CODE_DISABLE_DEFERRED_TOOL_RESUME` lets a host stop `claude -p --resume` and `--continue` from running a tool call that a hook deferred.
- Managed `PostToolUse` hooks no longer fire for calls refused before they ran; `PostToolBatch` receives most of them, not marked as refused. Code Mode no longer runs `UserPromptSubmit` hooks, managed ones included, on scripts' output; use a `PostToolUse` hook with `updatedToolOutput` to redact it. A shell command that a `PermissionRequest` hook rewrites to a sandbox-excluded command runs outside the sandbox.
- `/code-review` on most models reports only bugs and CLAUDE.md violations, each marked Important, Pre-existing or Nit; `/simplify` handles reuse, simplification and efficiency cleanups. When the sandbox cannot start and `sandbox.failIfUnavailable` is not set, the next sandboxed Bash command is refused with a message that the sandbox is off for the session.

### v2.1.327 (2026-11-17)

- `claude mcp add-json <name> -` reads the server's JSON from stdin so tokens stay off the command line; it is not available inside a Claude Code session. `/status` lists broken agent, skill, command and output style files, keybinding errors, an unavailable sandbox, ignored permission settings and hook matchers that never match.
- Path checks refuse some symbolic links, and some paths no longer count as inside a working directory, so they ask for permission. `permissions.blockReadsOutsideWorkingDirectories` asks about more Bash commands in bypass and auto modes, denies some in auto mode, and refuses more commands that name a path under a Read or Edit deny rule.
- Auto mode ignores more allow rules that run any package, such as `Bash(pnpm dlx *)`, and leaves those calls to its safety check. Its notice about falling back to billed classifier requests says that an upcoming release removes the fallback. Bash commands whose variables expand to very long text are denied.
- `ExitWorktree` asks before removing a worktree that may hold unsaved work. On newer models and in PowerShell, Claude is told not to commit files that likely contain secrets, and Claude in Chrome refuses to upload some credential files.

### v2.1.326 (2026-11-16)

- Code Mode works with agent teams. Teammates use it in the default in-process display mode and start with it off in split panes. Startup warns when `--allowedTools`, `--disallowedTools` or `--tools` contains a malformed rule. `/status` shows when a provider or environment setting disables features. OpenTelemetry can include `host.name` and `host.id` by setting `OTEL_RESOURCE_INCLUDE_HOST`.
- Claude Code asks before more shell and PowerShell operations and can deny some calls even in bypass permissions mode. Hook responses with `"decision": "block"` apply in more cases. Sandboxed shell commands have fewer writable locations by default. A command rewritten on approval stays sandboxed by default if the original was checked as sandboxed.
- Remote Control uses CONNECT tunnels through proxies. A proxy that refuses CONNECT prevents it from connecting. For HTTP hooks, Claude Code derives the request length from the body and ignores configured `Content-Length` and `Transfer-Encoding` headers.
- A background session stops before sending a model request if it loses its configured gateway. Resumed sessions recover more conversation history after crashes or low memory. Denials from managed `PreToolUse` hooks appear in OpenTelemetry and `permission_denials`.

### v2.1.325 (2026-11-13)

- Anthropic corrected a security issue in zstd response decoding. Background sessions started with a Claude sign-in keep that sign-in instead of picking up credentials from the shell that launched the background service.
- Subagents keep their configured model under `opusplan` or `haiku` and size file reads and MCP results for that model. Sessions on many third-party gateways and Foundry compact when they reach the context limit.
- Resuming after an abrupt exit recovers recent turns more reliably. An approved plan edit falls back to the default plans directory with a warning if the configured directory cannot accept it.

### v2.1.323 (2026-11-12)

- ⭐ [Code Mode](https://code.claude.com/docs/en/code-mode) is experimental and opt-in. Claude writes JavaScript to call tools. Administrators can disable the feature for their organization.
- A plugin can declare `engines["claude-code"]` in `plugin.json`. Installation and updates select the newest compatible release, and incompatible plugins do not load. `claude plugin validate` type-checks TypeScript hooks and fails on findings with `--strict`.
- Long hooks in `claude -p` and SDK sessions send progress every 30 seconds to hosts that support it. The Artifact tool accepts DOCX assets.
- Unrecognized model IDs default to a 1M context window. Set `CLAUDE_CODE_DISABLE_1M_CONTEXT=1` to preserve 200K when a smaller third-party model would otherwise hit its limit. `MCP_SDK_GENERATION=v1` now selects compatibility mode in the v2 MCP client. Finishing a server sign-in through a tool requires confirmation, including in auto and bypass modes. Use `/mcp` when the tool cannot prompt.
- Outside auto and bypass modes, `/security-review` asks before running. On macOS and Linux, sandboxed `git worktree add`, `move` and `remove` fail with a read-only error, as do commits in worktrees outside the session's working directories.

### v2.1.322 (2026-11-10)

- **Added**: Fast mode on Vertex AI in the global, us and eu regions. If Vertex refuses fast mode, the request falls back to standard speed.

### v2.1.321 (2026-11-09)

- **Added**: ⭐ Claude Fable 5.2 (`claude-fable-5-2`) is now the default Fable model, with a 1M context window at $8/$40 per Mtok and $0.20/Mtok cache reads. `claude remote-control` accepts `--settings <file>`, which applies a settings file to every session it starts; if the file changes, no new session starts until you restart `claude remote-control`.
- **Fixed** (security): MCP OAuth requests no longer send secrets such as refresh tokens to another host when a server redirects them. A read-only Bash command no longer runs outside the sandbox without a permission prompt, Bash permission checks no longer judge a file write from the wrong folder, and deny rules and protected-file prompts apply to the file that a `cp` or `mv` into a directory writes.
- **Fixed**: On network paths (UNC shares, WSL folders, `/net` mounts), Edit no longer changes the first of several matches, replaces a whole file on an empty `old_string` or edits a notebook as text, and `NotebookEdit` no longer deletes or overwrites a notebook's first cell when the call names no cell. Fast mode no longer loses replies, switches models or retries for minutes when fast serving is rate-limited, overloaded or failing: it tries standard speed on the same model first. `/config` shows Auto as the default permission mode when new sessions start in auto mode, a TLS handshake broken partway through a reply keeps the partial reply or retries, and Bash commands sent together no longer run in the wrong folder after an earlier one changed folders.
- **Improved**: The `/model` picker puts "More models" as an unnumbered row below every other, `claude install` and the install scripts finish 2 to 4 seconds sooner, and auto mode in headless sessions, the desktop app and VS Code answers reports from background subagents that wait together in one model call.

### v2.1.319 (2026-11-06)

- **Added**: ⭐ `permissions.denyInsteadOfPrompting`: a tool call that would wait on a permission prompt is denied and the turn continues, in terminal sessions, subagents and teammates. MCP tasks work in the terminal: when an MCP server runs a tool call as a task, Claude Code moves it to the background right away and tells Claude the result when it finishes (`CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND` waits inside the tool call instead, `CLAUDE_CODE_DISABLE_MCP_TASKS=1` turns MCP tasks off). `CLAUDE_CODE_DISABLE_FEATURE_FLAGS` stops feature-flag fetching without turning off telemetry, `/claude-api latency-optimize` finds where Claude API code makes people wait, and `/tasks` gains an "Earlier in this session" row listing finished subagents you can reopen and message. On the Claude apps gateway: `admin.pooled_conflict_rule` and `admin.pooled_priority_order` for developers in several pooled groups, an optional `login_notice`, and `CLAUDE_GATEWAY_LOG_FORMAT=json`.
- **Changed**: Auto mode with telemetry or feature flags off, including behind LLM gateways, asks about or denies calls the server can't check, with no fallback to the built-in classifier; set `CLAUDE_CODE_AUTO_MODE_SERVER=0` to keep using it (Bedrock, Vertex and Foundry are unchanged). Behind an LLM gateway, `CLAUDE_CODE_AUTO_MODE_SERVER=1` turns on the server-side check even with `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS` set. Self-paced `/loop` ends when a turn finishes without rescheduling; `CLAUDE_CODE_LOOP_KEEPALIVE=1` keeps the old fallback wakeup. With the Bash sandbox on, skills in `.claude/skills` folders below the starting folder load only if you start Claude Code there or `/cd` there. PostToolUse hooks run, with up to 10 seconds to finish, on tool calls that finish after a new message interrupts the turn. `shortcuts_list` and `shortcuts_execute` were removed from the built-in Claude in Chrome tools.
- **Changed** (security): Monitor's WebSocket watch follows the rules on every Bash command, so a deny refuses it and an ask rule is no longer skipped by an allow on Monitor, bypass mode or auto mode. A session's exact Bash or PowerShell ask rule is refused when a broader deny rule covers the command, `which` with flags outside a lookup or display set asks for permission, `--add-dir` directories register plugin marketplaces only after their own trust dialog, project settings or plugins can no longer switch auto mode's server-side check back on, and settings files can no longer set `CLAUDE_CODE_PROXY_RESOLVES_HOSTS` where the host manages the network.
- **Improved**: `/context` keeps each list to its 10 largest rows, with on-demand MCP tools sharing one row per server until called, and Claude in Chrome keeps `javascript_tool` results of up to 60,000 characters in the conversation.

### v2.1.318 (2026-11-03)

- **Added**: `claude auth status` shows when a stored claude.ai sign-in ends (`loginExpiresAt`), `claude -p` JSON results include `credential_expires_at`, and `claude -p` text output prints a one-line stderr warning starting 10 days before that date. A mod's `$.model.fork` accepts an `effort` option, and `mantle` upstreams of the Claude apps gateway accept `assume_role` for a role in another AWS account. Cloud sessions on an Anthropic-hosted environment can start with no repository.
- **Changed**: Claude Code no longer installs or updates the IDE extension when started in an IDE terminal; use `/ide` from an outside terminal or the editor's extensions view. `deniedMcpServers` URL entries also block Anthropic-provided servers whose upstream URL matches, and connectors in cloud sessions and on self-hosted runners. Background subagents move a shell command to the background after 3 minutes on all providers, so the prompt cache doesn't expire while it runs, and subagents stop instead of switching models when "Switch models when a message is flagged" is set to "Ask each time". The 2.1.288 fix that kept the model's earlier thinking when resuming a conversation started on 2.1.286 or earlier was removed.
- **Improved**: `~/.claude.json`, settings files and the stored login survive saves on shared network home directories more reliably, and unattended runs (`claude -p`, SDK apps) stop rewriting `~/.claude.json` on every run when nothing in it changed. MCP tool calls made before the tool is loaded return its input schema.

### v2.1.317 (2026-11-02)

- **Added**: A check asks before a web or shell tool call sends your account email address to the network. Agent SDK hook callbacks accept `onFailure: "block"`, so a failing callback blocks the action. OTel metrics, events and spans carry `anthropic.plan`, `anthropic.seat_type`, `anthropic.provider` and `anthropic.custom_base_url`. The Claude apps gateway admin API adds a cost report (`GET /v1/organizations/analytics/cost`) over a date range, in total, per developer, per day or per IdP group, and `/schedule` warns when a new cloud scheduled task gets connectors you did not ask for.
- **Changed**: Subagents and teammates on a different model from the main conversation use that model's saved effort level or its default, instead of the session's. SendMessage to a running background agent arrives earlier: its running command moves to the background without being stopped. The Read tool's "file unchanged since your last Read" stub is removed, so reading an unchanged file again returns its content.
- **Improved**: The "Resume this session with" hint at exit repeats the flags you launched with, and `/design-sync` says up front when your design system has moved to Claude.

### v2.1.316 (2026-10-31)

- **Added**: `CLAUDE_CODE_SUBAGENT_EFFORT` sets the effort level subagents run at when nothing else names one, instead of inheriting the session's. `CLAUDE_CODE_DISABLE_ULTRATHINK` turns the `ultrathink` keyword off, and `CLAUDE_CODE_DISABLE_LOOPED_CROSS_CERT_DROP` keeps system cross-certificates that certify each other in a loop, for a private CA that needs one. On the Claude apps gateway, pooled group budgets (`pooled_budget` on the spend limits admin API) give a group one monthly budget on top of each member's own limit, `managed.policy_mode: layered` applies every matching policy, each merged over the ones listed below it, and `guardrail.input_tagging` on Bedrock upstreams wraps prompts in the input tags an Amazon Bedrock guardrail's prompt attacks filter needs. VS Code can sign in to a Claude apps gateway from the chat panel, and cloud sessions show a form card when an MCP server asks for a form.
- **Changed**: Fast mode for Opus 4.8 is deprecated as of October 30, 2026 and scheduled for removal on November 30, 2026. After removal, fast mode requests on Opus 4.8 return an error and do not fall back to standard Opus 4.8; migrate to Opus 5.5 to keep the speedup. Server-managed settings for Team and Enterprise logins apply without an approval prompt, and a stored copy that doesn't verify is refused. An `autoMode.allow` list without `"$defaults"` no longer removes the built-in rule on scheduled-task prompts, and `ultrathink` in VS Code runs its turn at `xhigh` effort, as in the terminal.
- **Fixed** (security): `--restricted` sessions no longer upload files from outside the working directories when a Read allow rule covers them. PowerShell hooks block on exit code 2 when the command begins with a type cast, `param`, `using` or an attribute. The Claude apps gateway checks every model a request names against `availableModels`, `deniedModels` and `models` and answers a 400 naming the field, and a managed `autoMode.allow` list without `"$defaults"` no longer gets the built-in exceptions back from a host app's `--settings`, a first rule added in `/permissions` or `/auto-mode-setup`.
- **Fixed**: Shell commands are no longer left running on macOS and Linux when Claude Code exits by itself, for example when credentials are refused or a cloud session is archived. Bash tool scripts no longer stop after their first command when `SHELLOPTS` is exported, and multi-line aliases and functions whose names start with a dash survive in the Bash tool's shell. Sub-agents that inherited a parent sub-agent's model keep it when a background job or message wakes them, `sonnet`, `opus` and `haiku` on Vertex AI and Bedrock switch to an older model instead of erroring mid-session when the newest is not available, and Grep and Glob return when the search process is killed at the timeout but does not exit.
- **Improved**: `/code-review` started from the Code tab in Claude Desktop or on the web shows the findings card in cloud and `claude remote-control` sessions, `/diff` usually runs one fewer full-repository git command per refresh on large repositories, and SSL certificate errors name the likely causes, such as a server that leaves out an intermediate certificate.

### v2.1.314 (2026-10-30)

- **Added**: ⭐ `permissions.blockWritesOutsideWorkingDirectories` makes Write, Edit and NotebookEdit refuse paths outside the working directories in every permission mode. VS Code and the Claude Desktop Code tab gain idle compaction: a 200K+ token conversation left idle is summarized, and the summary is used on your next message if the prompt cache has expired. Claude apps gateway upstreams accept an optional `groups` list, so only developers in the listed IdP groups are sent there (failover included), and Bedrock upstreams accept `guardrail_trace` to log which Amazon Bedrock guardrail filter fired, without the matched text.
- **Fixed** (security): Sandbox protections apply to a worktree entered by `claude -p --resume` or `--continue`. Hooks matching Bash run on shell commands started by the Monitor tool; they can block or ask, but not approve or rewrite those commands. A settings file excluded with `--setting-sources` no longer supplies settings such as auto mode rules and saved permission consents, `forceRemoteSettingsRefresh` set only in remote managed settings keeps applying after the stored copy expires, so sessions no longer start without policy when the server cannot be reached, and an administrator's managed TLS trust settings apply in Claude Desktop sessions.
- **Fixed**: Sessions no longer fail turn after turn with "Invalid effort level" when an admin caps a model's effort: Claude Code lowers the effort, retries and says which level it uses. `claude -p` prints the error and exits 1 when startup fails, instead of exiting 0 with no output. "Continue automatically at usage limit" stops after three continuations without a prompt from you, each PreCompact hook's output is cut at 10,000 characters so compaction no longer fails or repeats, and Bedrock sessions with many images remove older images and compact instead of failing with "400 Input is too long.". Background diff refreshes no longer take the repository's index lock, which could make a concurrent git command fail on `.git/index.lock`.
- **Changed**: With `CI` set, `claude ultrareview` and `claude remote-control` refuse an untrusted folder at once instead of asking the workspace trust question in a CI job that has a terminal. Microsoft Foundry sessions fall back to an older model of the same family when the resource has no deployment for the default Sonnet, Opus or Haiku model.

### v2.1.312 (2026-10-27)

- **Added**: `oidc.user_id_claim` on the Claude apps gateway identifies people by an id_token claim other than `sub`, such as Microsoft Entra ID's `oid`. In fullscreen, clicking the "to send now" hint under a queued message sends it right away, and cloud routines gain an effort level in the model picker.
- **Changed**: Claude Code stops sending the `claude_code.safety_event` OpenTelemetry event introduced in v2.1.307. Bedrock, Vertex, Foundry and Mantle use the shorter system prompt for model names Claude Code doesn't recognize, such as custom deployment names and inference profile ARNs, even when they front Sonnet or Haiku (`CLAUDE_CODE_SIMPLE_SYSTEM_PROMPT=0` keeps the full prompt), and automatic model switches after a flagged message cover those names too (`CLAUDE_CODE_DISABLE_REFUSAL_FALLBACK=1` turns them off). Prompt and agent hooks run at most 24 at a time per session, sub-agents included, plus at most 12 that have waited longer than their event's timeout, and a `timeout` under 1 second counts as 1 second. A subagent's `autoCompactWindow` now lowers the window set by `CLAUDE_CODE_AUTO_COMPACT_WINDOW` and still never raises it, and usage limit messages call the 5-hour window the "5-hour limit".
- **Fixed**: Claude no longer overwrites a very large CLAUDE.md, rules file or @-included file in a subdirectory after seeing only its start; Write asks it to read the whole file or edit in place. Per-directory and `paths:` skills are found after a Bash `cd` deeper into a git repository, managed settings and organization policy are fetched for the rest of the session after signing in from the VS Code extension, and a command with an invalid name no longer stops all commands from loading, which could leave `claude -p` with no output. Code Review reviews the pull request's current commit when GitHub delivers a push event late.
- **Improved**: WebFetch errors in cloud sessions explain a host that does not resolve as possibly outside the allowed network domains, so Claude names the host to allow.

### v2.1.311 (2026-10-26)

- **Added**: `--hold-idle-file` and `--max-hold-min` for `self-hosted-runner` keep an idle session while the host reports processes it left running. VS Code adds syntax coloring to code blocks in Claude's replies, and Claude Tag analytics gains a Skills view.
- **Changed**: `ultrathink` in the interactive terminal runs its turn at xhigh effort on Opus 5.5, Sonnet 5.5, Haiku 5.5 and Fable 5.1 through Anthropic's API; typed while Claude is working, it raises the rest of that turn. On Bedrock, Mantle, Vertex and Foundry, Claude Code loads model settings from a signed file on downloads.claude.ai; `CLAUDE_CODE_MODEL_CATALOG=off` turns this off. `--output-format json` and `stream-json` write DEL, C1 control and Unicode format characters inside strings as `\uXXXX` escapes, with parsed values unchanged. `DISABLE_COMPACT` in settings files and in a mod's `$.env.set` can only turn compaction off, model names drop the `[1m]` suffix where it has no effect (the suffix is still accepted), and VS Code starts sessions with `DISABLE_TELEMETRY` set while its telemetry setting is off.
- **Fixed**: Standard-context sessions no longer stop with "Usage credits required for 1M context" when a request runs over 200K tokens; Claude Code compacts the conversation and continues. Claude no longer sees stale MEMORY.md and CLAUDE.md content right after automatic compaction, subagents can use MCP tools from servers that finish connecting after they start, and `SubagentStop` hooks run once when a subagent finishes instead of about twice a minute. Claude Code no longer retries requests the API marked not to retry, which could hold a turn for minutes or, in unattended retry mode, indefinitely. A very long list item in a CLAUDE.md file no longer causes long freezes at startup and after file reads or edits, and the Bash tool description no longer claims the working directory always persists between calls.
- **Improved**: A shell command that reaches its timeout returns the output so far and says it is still running in the background. When the model's reply has no summary in it, compaction usually asks for the summary once more before replacing the conversation, and `/teleport` warns when a compacted cloud session loads from its last compaction.

### v2.1.310 (2026-10-23)

- **Added**: The Monitor tool and plugin monitors work on Bedrock, Vertex and Foundry and in sessions with telemetry or nonessential traffic disabled, and long foreground sleeps are blocked there too. Enterprise custom roles gain Claude Code cloud sessions and Remote Control permissions, so Owners can control access to each by role.
- **Improved**: Auto mode's prompt before the first read outside the working directories says when blocking those reads makes shell commands ask for permission. On Linux, `/sandbox` and the sandbox startup warning name Ubuntu's AppArmor restriction on user namespaces, and how to lift it, when it keeps bubblewrap from starting. Non-interactive sessions (`-p`, Agent SDK) use less memory while compacting a very large transcript.
- **Fixed** (security): On Windows, PreToolUse and PermissionRequest hooks no longer let a tool call through when Git Bash is missing and the hook's command is only quoted strings, such as a quoted path. File read permission prompts show where a symbolic link leads.
- **Fixed**: Requests behind gateways and compatible servers that reject the `effort-2025-11-24` beta value or mid-conversation system messages are retried without them. Background cleanup no longer deletes recent files such as pasted images when `cleanupPeriodDays` is very large, and compaction after a "Prompt is too long" error no longer keeps so much dense text (base64, SVG) that the next request fails again.

### v2.1.309 (2026-10-22)

- **Fixed** (security): ⭐ Sandboxed Bash commands on macOS and Linux no longer run the shell's startup files outside the sandbox before each command. macOS `denyWrite` globs apply at a path's real location when the pattern's folder is reached through a symlink, sandboxed commands and auto-accepted edits can no longer modify the MCP config file passed with `--mcp-config`, profile store write protection holds through a symlinked config directory, and on Linux sandbox write denies no longer lift when a background command outlives the session. Bash permission checks no longer trust a variable set by a command whose redirect can fail, prompt for compound commands that change directory before git when the `cd` is wrapped or prefixed, and an `Edit(path)` deny rule blocks a Bash redirect to that path in commands that also hold a subshell. Worktree-isolated sessions refuse some locale-prefixed commands and, on zsh, some arithmetic commands; Claude Code's own worktrees and checkouts ignore git replace refs; a disabled MCP server is no longer reconnected by a later permission prompt in print and SDK sessions; and on Windows, PowerShell `Set-Location` or `cd` to the current directory with extra arguments prompts instead of auto-approving.
- **Changed**: `sed -i` gets the standard Bash prompt and runs as written instead of a simulated file-edit preview; like other Bash edits, it is no longer restored by `/rewind`. `claude ultrareview` requires workspace trust: it asks on a terminal, else refuses, and scripts pass `--trust-workspace` or set `CLAUDE_CODE_DISABLE_ULTRAREVIEW_TRUST_CHECK=1`. In the Desktop app and VS Code, the dangerous `rm` and `rmdir` prompt in bypass permissions mode denies the command at once with a rewrite hint. Commands the settings exclude from the sandbox ask before writing to its write-list paths while the sandbox is enabled but cannot run, and the unsandboxed fallback is refused there. Worktree creation and reuse no longer fetch git objects on demand, and the `/claude-api` skill builds Managed Agents subagent teams on `multiagent_20261001` with dynamic workflows on by default.
- **Fixed**: Claude no longer notifies unrelated GitHub users by writing role names and placeholders as mentions in PRs, issues and comments. Hooks that run in PowerShell block on exit code 2, a nested CLAUDE.md over the size limit loads only its start instead of causing repeated compaction, a skill in an `--add-dir` folder hidden by a same-named skill is offered as `<folder>:<name>`, and split-pane agent teammates inherit the leader's tool deny and `--tools` rules. Plugins and skills synced from claude.ai are no longer removed after a disk read error, and a Bash command cut off by a full disk says so and names the folder to free up.

### v2.1.308 (2026-10-22)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.307 (2026-10-21)

- **Added**: The `claude_code.safety_event` OpenTelemetry event is emitted for each tool call a permission rule, auto mode, a safety check, a hook or the sandbox stopped, prompted or sent back. `/claude-api api-version` moves Claude API code to API version `2026-10-21`, and Code Review gains `@claude review stop` (also `off` and `pause`) to end an `@claude review always` subscription on a pull request.
- **Changed**: The `axScreenReader` setting and `CLAUDE_AX_SCREEN_READER` in a settings `env` block apply only from user, managed or `--settings` settings (since 2.1.305). Self-hosted runner checkout hooks are stopped after 30 minutes by default, failing the session's setup; raise `--checkout-hook-timeout-min` or set it to `0`. When the WebSearch budget is used up, Claude is also told not to query search engines in a browser or through computer use.
- **Improved**: Claude Code retries an unparseable tool call up to twice before ending the turn with an error, and fork subagents launched together are each told which launch is their own, so they are much less likely to start each other's work.
- **Fixed**: HTTP MCP tool calls are no longer sent twice when the connection closes mid-call; only read-only or idempotent tools are retried. MCP servers are no longer reported as timed out when the computer sleeps while they connect, and in `claude -p` on macOS they say why they need authentication while the login keychain is locked. Requests no longer fail with model-not-found when `CLAUDE_CODE_DISABLE_1M_CONTEXT` is set with a `[1m]` alias, some "Autocompact is thrashing" errors after many PDF pages or images are gone, a conversation cleared with `/clear` no longer comes back after a cloud or self-hosted runner restart, and `/permissions` > Recently denied shows the denied shell command.

### v2.1.306 (2026-10-21)

- **Fixed**: `claude -p` inside cloud sessions no longer reports "Not logged in" when started without the session's environment variables, and in sessions with many MCP tools an API error is no longer replaced by "prompt is too long" with an unneeded compaction.

### v2.1.305 (2026-10-20)

- **Added**: `sandbox.allowNestedUserNamespaces` lets sandboxed commands on Linux create user namespaces (Chromium, rootless podman); upstream notes that this lets them get around the sandbox's file protections. `CLAUDE_CODE_RETRY_WATCHDOG_USAGE_LIMIT_RECHECK_MS` makes unattended retry mode notice a usage limit that was lifted before its reset.
- **Changed**: `allowedMcpServers` no longer filters `managed-mcp.json` stdio servers that use `${VAR}` only in `env`: one your allowlist left out now loads on upgrade, so use `deniedMcpServers` to keep it off. Plugins that Claude Desktop mounts by path no longer keep their `allowed-tools` when managed settings set `allowManagedPermissionRulesOnly`. The `/artifacts` delete confirmation takes 1 or Enter to keep and 2 to delete; `y` and `n` no longer answer it.
- **Improved**: Each `/usage` warning is a one-line fix that names its source, and `f` applies the fixes; the same fixes appear in VS Code and `/doctor`.
- **Fixed**: Every request no longer fails on Vertex, Bedrock and other providers when the endpoint or a gateway rejects tool search, or behind gateways with ToolSearch disallowed or left out of `--tools` (a 2.1.304 regression): Claude Code retries without it. `/effort` and `/autocompact` apply when the model name differs from a `modelOverrides` value by case or a `[1m]` tag, new worktrees in a bare repository start from the default branch, an MCP server passed by a cloud session or the SDK's `setMcpServers` is no longer replaced by a same-named server from your settings, and Workflow resume serves completed `pipeline()` and `parallel()` agents from the run's journal instead of re-running them.

### v2.1.304 (2026-10-19)

- **Added**: `/auto-mode-setup` is a guided setup that reads your project and recent sessions to teach auto mode about your environment, also on Bedrock, Vertex, Foundry, the Claude apps gateway and telemetry-disabled sessions. `/claude-api managed-agents-secure` compares a Managed Agents agent's settings with Anthropic's published security guide without changing anything. Pro and Max plans warn when resuming an inactive conversation would use a noticeable share of the 5-hour usage limit. Code Review gains review levels (Quick, Standard by default, Deep) per organization or repository and an option to review every repository in a GitHub organization, and a mod's `tool.check` gains `decider: "person"` and `e.isReadOnly`.
- **Changed**: Tool search is on by default behind a custom `ANTHROPIC_BASE_URL`, and a 400 or 422 from the gateway is retried without it. Compaction sends Claude the skill list again afterwards, and `/reload-skills` sends only new or changed skills. The skills of one source (a repo, your own folder, or a plugin) can register at most 1,024 hooks and 16,384 matcher characters per session, and under a policy that allows hooks from plugins only, a skill used in the main conversation whose hooks are kept out loses its `allowed-tools`.
- **Fixed** (security): `rm -r` of a mounted drive or a folder at its top level (`/Volumes`, `/media`, WSL's `/mnt/c`) gets the same safety prompt as `rm -rf /Applications`.
- **Fixed**: `claude --worktree` no longer removes the worktree and its branch without asking at exit when HEAD is detached or on another branch, which could lose commits. A plugin can no longer keep a headless run going past `--max-turns`, Stop or ended input, `CLAUDE_CODE_AUTO_COMPACT_WINDOW=200k` no longer silently sets a 100K window (the variable accepts `k` and `M` suffixes and warns on bad values), and self-paced `/loop` wakeups at the 1-hour maximum no longer fire just after the prompt cache expires. Subagents keep their most recent work when messaged or resumed right after finishing, and approving an agent teams shutdown request from the main session no longer exits the whole CLI.

### v2.1.303 (2026-10-18)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.302 (2026-10-16)

- **Added**: `CLAUDE_CODE_AUTO_MODE_MODEL` chooses the model used by the client-side auto mode classifier; it does not change server-side auto mode. `/config` gains an `Idle compaction` row to turn idle compaction off or back on, and the notice shown after an idle compaction says how. `/design-sync` and `/design-login` warn that standalone Claude Design (claude.ai/design) closes by December 14, 2026.
- **Changed**: `claude -p` and Agent SDK sessions with no permission mode start in `default` mode on third-party providers, with telemetry off or on a fresh install; `--permission-mode auto` keeps auto. Fork subagents (`subagent_type: "fork"`) are on by default in `claude -p`, the Agent SDK, the desktop app and VS Code, as in the terminal (`CLAUDE_CODE_FORK_SUBAGENT=0` turns them off), and the desktop app and VS Code always run the main conversation's subagents in the background. Prompt and agent hooks run at most 12 of one event at a time, and the server-side auto mode classifier compacts a conversation too long for its safety check instead of denying every checked tool call.
- **Fixed**: Stopping a turn during compaction no longer fails with "Prompt is too long", requests no longer fail with "diagnostics: Extra inputs are not permitted" after switching to Vertex or Bedrock mid-session, and the Read tool refuses image sources over 128 MB instead of loading any size into memory. A tool added mid-session no longer misses the prompt cache when reloaded through ToolSearch or after compaction, `claude plugin` subcommands wait for queued settings writes, MCP servers negotiating protocol 2026-07-28 without `resultType`, `ttlMs` or `cacheScope` show their tools again, prompt suggestions no longer spend usage credits, worktree isolation works under git 2.56+ with a stray `.git` file, and Windows no longer refuses every file write on exFAT or FAT32 drives.

### v2.1.301 (2026-10-15)

- **Added**: `CLAUDE_CODE_RETRY_WATCHDOG_MAX_USAGE_LIMIT_WAIT_MS` makes unattended retry mode (`CLAUDE_CODE_RETRY_WATCHDOG`) end a request at a usage limit that resets too far away instead of waiting. OpenTelemetry `tool_decision` events carry `classifier_verdict` and `permission_mode`, so auto mode classifier decisions can be told apart from permission rules, plus `classifier_category` naming the built-in rule a classifier block matched when `OTEL_LOG_TOOL_DETAILS=1`. Vim mode gains the `%` motion, mods gain multi-line `rows` on `Input`, and the `claude-api` skill covers OpenTelemetry tracing with the `ant` CLI.
- **Changed**: A mod hook's `.catch` handler runs only when the hook throws or times out, and `$.env.set` resolves with `{}` once the variable is set or unset, or with `{ deny }` when the write is not made. Switching to a model with a smaller context window first has the previous model summarize a conversation that is too long, and a long-running subagent's progress trail updates incrementally.
- **Fixed**: Quitting no longer removes a worktree made by a `WorktreeCreate` hook without asking when it may hold unpushed commits. Grep and Glob return an error instead of no matches when the search program fails, workflow agents no longer skip their step while the run reports success, and the `fable` and `best` aliases retry once on the previous Fable model when the newest one is not available to the organization. A switch to a smaller-context model no longer spends usage credits on a summary without asking, conversations behind gateways that rename the model are no longer compacted over and over, Read no longer reads binary files such as .xlsm, .parquet, .epub and .heic as text, skills stay listed after `/rewind`, and skills or commands with very many argument names no longer stall (only the first 64 names, each up to 64 characters, are filled in).

### v2.1.300 (2026-10-14)

- **Added**: The OpenTelemetry `api_request` event splits cache writes into `cache_creation_5m_tokens` and `cache_creation_1h_tokens`, and trace spans carry GenAI semantic-convention attributes such as `gen_ai.provider.name`, `gen_ai.conversation.id`, `gen_ai.tool.name` and `error.type`. `/advisor` arrives on Claude Platform on AWS (no advisor runs until you pick one), and mods gain `virtualText` prompt decorations, `$.ui.view({ agentId })`, a `dir` prop for right-to-left text, the `prompt.change` hook and the ability to rewrite a workflow agent's `prompt` and `model` in `agent.spawn`.
- **Changed**: `updatedInput` from PreToolUse and PermissionRequest hooks is validated like Claude's own input: unknown keys are dropped and input the tool rejects denies the call. Exit force-kills background commands still running 1.5 seconds after being asked to stop, large requests to api.anthropic.com use gzip even with telemetry disabled (`CLAUDE_CODE_GZIP_REQUEST_BODIES=0` turns it off), and local session transcripts also record each API request's system prompt, tools and parameters. `claude remote-control` rejects the removed `--sandbox` and `--no-sandbox` flags, `claude gateway` stops at start on a `desktop:` policy key it cannot serve, `CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST` sessions ignore CA-bundle, tool-proxy and git TLS variables in settings, and a `setMode` update in a Cowork cloud `PermissionRequest` hook's allow is ignored.
- **Fixed** (security): A login refused by `forceLoginOrgUUID` no longer leaves the refused organization's token stored or live after `/login`.
- **Fixed**: Write, Edit and NotebookEdit in Cowork cloud sessions no longer report success for a path on your own computer where the file never arrived. SessionEnd hooks run on exit while a background command is still running, plugin `WorktreeCreate` and `WorktreeRemove` hooks run under `--worktree`, and agent hooks honor their `model` (aliases resolve, an unavailable model falls back to the caller's instead of allowing the action). A conversation no longer fails every turn with a 400 error when the API rejects an MCP tool's input schema, automatic tool search (`ENABLE_TOOL_SEARCH=auto`) no longer turns off mid-conversation, headless and Agent SDK resumes keep their compaction state, and Claude no longer polls a background command's output file or sleeps while it runs.

### v2.1.299 (2026-10-14)

- **Added** ⭐: Idle compaction in the terminal: a conversation of 200K+ tokens left idle for about 54 minutes is compacted before its one-hour prompt cache expires, so the next message does not reprocess it all. `CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS` changes the 200K minimum and `"idleCompaction": false` in settings.json turns it off. `CLAUDE_CODE_DISABLE_FILE_MENTIONS` gives Claude the paths of `@` file mentions instead of their contents, agent view takes `/effort` and `/fast` as defaults for new sessions, `/usage` warns about max effort, workflows, always-on context and large tool results, and `claude plugin eval` takes `--disallow-tools`.
- **Changed**: MCP allow rules and agent `tools:` lists reach only the server they name: `mcp__a` no longer allows a server named `a__b` or `a_`; write `mcp__<server>__*` with the server's whole normalized name. `UserPromptSubmit` hooks run before a skill or custom slash command expands, so a blocking hook also stops its embedded shell commands, and a skill's own front-matter `UserPromptSubmit` hook first runs on the following prompt. Actions a plugin hook can block are refused when the hook cannot receive them or answer, Write refuses Windows-1252, Shift-JIS, GBK or UTF-16BE files instead of converting them to UTF-8, and skills or commands whose names carry hidden, direction-changing or blank-like characters, `<` or `>` are not offered until renamed. Requests to claude.ai's connector proxy, Anthropic-hosted MCP servers and the cloud MCP proxy no longer follow HTTP redirects, cloud session and Remote Control MCP connectors negotiate protocol 2026-07-28 by default (`MCP_PROTOCOL_NEGOTIATION=legacy` opts out), the resume command printed at exit names the session by its ID, and `claude plugin test` render trees carry `part: { plugin }`.
- **Fixed** (security): A sandboxed shell command can no longer write into a `--plugin-dir` folder whose code runs outside the sandbox, reach a macOS denied path by its real location through a symlink, or keep glob `allowRead` and `allowWrite` grants after the starting directory is replaced by a symlink. Plan mode no longer runs a write that a `PreToolUse` or mod `tool.check` hook allowed, deny and ask rules apply to MCP servers whose normalized name contains `__`, mod hooks are no longer handed values with `__proto__` keys removed, and Windows PreToolUse and PermissionRequest hooks without a shell fail closed when Git for Windows is missing. Requests to Anthropic no longer carry a third-party gateway's API key when `ANTHROPIC_BASE_URL` is set, MCP servers wait for policy checks before being connected or started, and an agent teammate's task description no longer keeps part of a credential from its prompt.
- **Fixed**: Sessions behind a custom `ANTHROPIC_BASE_URL` with a gateway-specific model name no longer end with "automatic compaction failed" near 200K tokens, and streams through it wait 300 seconds instead of 180. Read no longer garbles UTF-16LE files with a byte-order mark, ScheduleWakeup fires while a background task runs in SDK, IDE and Remote Control sessions, scheduled tasks no longer fire again during the repeated hour when daylight saving time ends, `SendMessage` finds a subagent by name after a restart, and replies cut at the output token limit after a non-streaming fallback no longer end the turn silently.

### v2.1.296 (2026-10-09)

- **Added**: `autoCompactWindow` in subagent frontmatter and `--agents` definitions lets a subagent auto-compact earlier than the main conversation's window. `CLAUDE_CODE_WORKFLOW_SUBAGENT_MODEL` runs every workflow agent on one model while other subagents keep theirs, `CLAUDE_CODE_OVERLOADED_RETRY_MAX_DELAY_MS` raises the maximum 529 retry delay, and the Read tool takes an `allow_large` option to read a text file past the usual size limits in one call. A `code` key in the Claude apps gateway's `managed.policies[]` applies the `cli` settings to Claude Desktop's Code tab too.
- **Changed**: Edit and NotebookEdit refuse to edit files that are not valid UTF-8 (Windows-1252, Shift-JIS, GBK) instead of replacing every non-ASCII character. A turn or `!` command started while `←` moves the session to the background is now stopped instead of finishing out of sight. The default limit on MCP tool descriptions sent up front and on MCP server instructions rises from 2,048 to 4,096 characters, and `/cost`, the status line, `--max-budget-usd` and the SDK price Sonnet 5.5 cache reads at $0.10 per Mtok (was $0.20).
- **Fixed** (security): Bash permission checks no longer auto-approve commands that assign the `BASH_ARGV0` shell variable and then use it. Managed-settings `PreToolUse` hooks that deny with `"continue": false`, and managed `prompt` hooks that block, now end the turn as well as refusing the call. Cloud sessions no longer skip auto mode's checks on Claude in Chrome actions allowed by a saved permission, and on Windows `rm -rf /c/Users/<name>` in Git Bash asks in bypass permissions mode.
- **Fixed**: Headless sessions no longer start a folder's `.mcp.json` or plugin MCP server that was switched off for that folder. PowerShell commands longer than about 1 KB no longer always ask for permission (allow rules and read-only detection apply up to 32 KB), secret redaction in shared transcripts and debug logs covers values that follow a key with no value, and `/code-review` prints findings as a numbered list instead of a raw JSON array in cloud sessions, the Agent SDK and IDEs.

### v2.1.295 (2026-10-08)

- **Added**: `onFailure: "block"` for command and HTTP hooks makes a hook that can't start, times out or exits with an unexpected code block the action instead of letting it through. Program Status Protocol (OSC 7501) lets supporting terminals show whether Claude Code is working, waiting on you or done, `CLAUDE_CODE_RETRY_WATCHDOG_MAX_WAIT_MS` limits how long unattended retry mode waits out 429 and 529 errors, and the `/copy` picker includes quoted text. The Claude apps gateway gains an optional `models` list per upstream, `timeouts.upstream_ttfb_ms` on Bedrock, Vertex and Foundry upstreams and `upstream_request_id` in its `inference` audit event; mods gain `$.ui.notify` and string or `Text` children on `Button`.
- **Changed**: Subagents preload at most 32 skills from the `skills` field, each once; a subagent with the Skill tool can still invoke the rest. claude.ai connectors negotiate MCP protocol version 2026-07-28 by default on installs that fetch no flags (`MCP_PROTOCOL_NEGOTIATION=legacy` opts out), MCP tool descriptions loaded through tool search are cut at 16,384 characters instead of 2,048, and WebSocket (`ws`) MCP messages over 16 MiB close the connection. Ctrl+C at the idle prompt of an attached background session leaves a pending `/loop` wakeup alone, and background requests behind a Claude apps gateway use Haiku 4.5 where the gateway serves it.
- **Fixed** (security): `--tools` and `--restricted` now apply to built-in tools that register after launch. A Claude in Chrome deny rule written with port 80 (`host:80`) covers plain `http://` pages on that host, a mod's guard hook is no longer handed a deeply nested tool input cut short without error, calls a mod makes while it reloads no longer get past another mod's guard hook, and a tampered server-managed settings cache can no longer make a personal plugin count as organization-managed.
- **Fixed**: Requests on a `[1m]` model no longer all fail when a gateway, Bedrock, Vertex or Foundry refuses the context-1m beta; Claude Code resends without it. `claude -p` text output keeps each turn's response when background work starts another turn, remote MCP servers in headless and SDK sessions reconnect after outages with backoff, and the terminal no longer freezes on responses of tens of thousands of lines or on deeply nested quotes.

### v2.1.294 (2026-10-08)

- **Fixed**: `prompt` and `agent` hooks written as instructions (such as "Block commands that...") no longer allow what they should block. `prompt` hooks on Stop and SubagentStop written as instructions (such as "Carry on if the build is broken") are judged so Claude is less likely to stop early.

### v2.1.293 (2026-10-07)

- **Added** ⭐: Claude Haiku 5.5 (`claude-haiku-5-5`) is now the default Haiku model on the Anthropic API, with a 1M context window and $0.10/$0.50 per Mtok ($0.50/$2.50 for prompts over 100K). The `subagentStatusLine` payload carries `agentType` so scripts can tell custom subagent types apart, and mods can pass `isDeferred: false` to `$.tool.register` to list a tool's schema in the prompt from the start.
- **Changed**: Reverted the 2.1.281 auto mode denial message that told Claude a denial covers the outcome, not only the exact command, and the 2.1.290 fix for cloud sessions staying asleep after a container restart lost a pending `/loop` wakeup or scheduled task. Team and Enterprise organizations fetch policy and managed settings earlier at startup, and claude.ai skill syncing checks about every 40 minutes instead of every 10 while no session is in use.
- **Fixed**: Claude no longer treats its own last actions before a context compaction as done after it and retracts or redoes finished work. An HTTP MCP connection no longer keeps every request it sent until it closes, path-scoped rules and nested CLAUDE.md files load when Claude views a file with a single-file `cat`, `head`, `tail`, `sed -n` or `grep` command, and a message sent while Claude was working is no longer lost when `←` moves the session to the background.

### v2.1.292 (2026-10-06)

- **Added**: `claude plugin install --marketplace <source>` adds the marketplace if needed, under the same policy checks as `claude plugin marketplace add`, then installs from it. The Agent tool takes an `effort` parameter, so a sub-agent runs at the effort level you ask for, and `CLAUDE_CODE_OVERLOADED_RETRY_BASE_DELAY_MS` sets a longer base delay for retrying overloaded (529) requests.
- **Changed**: Local (stdio) MCP servers negotiate protocol version 2026-07-28 by default on every install, including Bedrock, Vertex and Foundry; `MCP_PROTOCOL_NEGOTIATION=legacy` opts out. Agent names are limited to 256 characters, and `claude plugin test` fails on a failed `expect` inside a hook the test registered instead of passing silently.
- **Fixed** (security): PreToolUse hook approvals and auto mode no longer bypass the permission prompt for file reads from network (UNC) paths. Sandboxed commands can no longer read the staged copies of `/ultrareview` uploads, and notebook or PDF reads on macOS and Windows no longer return a file outside what was approved through a link swapped mid-read.
- **Fixed**: `NO_PROXY` is honored for Claude Code's own API requests when `HTTPS_PROXY` is set. Plan mode is restored on `/resume`, scheduled tasks created after `/resume`, `/branch` or `/clear` fire, and `claude -p` waits for background commands and scheduled wakeups instead of stopping them. Read errors on a PDF `pages` list such as "6,9,15", and @-mentioned text files over 256KB are no longer dropped silently.

### v2.1.291 (2026-10-06)

- **Fixed**: A regression in 2.1.290 where cloud sessions could drop answers to permission prompts.

### v2.1.290 (2026-10-05)

- **Added**: `claude attach <name>` and `claude logs <name>` accept part of a session name. `/claude-api managed-agents-onboard` sets up the Managed Agents pattern a page describes, or a Console quickstart template, as `ant` files. Claude Code warns when a managed settings file links outside the managed settings folder, and `/status` and doctor warn when managed settings ignore user sandbox `allowRead` paths or allowed domains.
- **Changed**: Interactive WebSearch uses a budget that refills at 100 calls per hour (`CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR` sets the rate) instead of ending after 200 calls. A project's settings files can no longer turn on Claude in Chrome or set `CLAUDE_CODE_DISABLE_ATTACHMENTS`, and `pyright` and more forms of `ps` ask for permission. An in-process teammate's `agent_id` in Agent results is its agent ID, with the `name@team` address in `teammate_id`.
- **Fixed** (security): Bash permission checks no longer auto-approve read-only commands such as `rg` or `git grep` whose arguments the shell still expands as wildcards, or commands whose variable names zsh reads differently from bash. Permission rules apply after a PreToolUse hook rewrites a tool call's input, and Read deny rules cover pasted or dragged image paths, @-mentioned folders and links swapped mid-read.
- **Fixed**: WebFetch reports how much page text past 100,000 characters went unread and takes an `offset` to read on. Scheduled tasks survive compactions made from this version on and `/background` hand-offs, resumed subagents and teammates keep their earlier thinking and prompt cache, and long sessions with hundreds of images no longer get stuck on "Request rejected as unprocessable by the model" errors.

### v2.1.289 (2026-10-03)

- Fixed managed-machine permission rules bypassed by user-installed mods, Bash deny/ask rules under sandbox auto-allow, and Read deny rules through IDE symlinks
- Added agent.spawn for teammates, shared agent IDs across plugin hook events, and idle/waiting states in $.agent.list()
- Fixed installed mods missing from the first session after upgrade, stale local plugin versions and plugin/mod rendering failures
- Reverted the VS Code claude auth status change that could increase sign-outs; fixed terminal and published artifact freezes on malformed code blocks

### v2.1.288 (2026-10-02)

- Added mod selection access via $.ui.selection(), draft recovery with Up after Ctrl+C, and MCP re-authentication prompts for additional OAuth scopes
- Added /code-review --max-findings and agent-view session search with Ctrl+F
- Fixed interrupted-response recovery, missed auto-compaction, resume context loss and duplicate remote MCP tool calls
- Fixed plugin-defined teammate configuration, managed sandbox credential-file rules, headless signal handling and GitHub plugin installation without SSH keys

### v2.1.287 (2026-10-01)

- **Added** ⭐: Claude Mods let plugins modify deeper Claude Code behavior. The built-in "You should know" mod runs a side agent that flags things you or Claude might miss; turn it on with `/plugin enable cc-plugin-you-should-know@builtin` (first-party sessions with telemetry on).
- **Added**: An `n:<text>` filter in the agents view matches session names and tasks, and Enter opens the first match. MCP servers on the 2025-11-25 protocol can send URL prompts, for example to sign in. The OpenTelemetry `user_prompt` event gains `prompt_text`, a copy of `prompt` for backends that nest dotted keys. Self-hosted runners get a built-in `gh api` (REST only) when the GitHub CLI is not installed.
- **Changed**: Opus 4.7+ and Fable use a 1M context window by default on Bedrock, Vertex, Foundry and the Claude apps gateway, with no `[1m]` suffix; `CLAUDE_CODE_DISABLE_1M_CONTEXT=1` keeps 200K. MCP `alwaysLoad: false` defers all of that server's tools behind tool search. Replies from `claude agents` arrive as queued messages, and waiting permission prompts show oldest first.
- **Changed** (security): A shell write through a repo-committed symlink onto a sensitive file or out of the working tree names where it lands and waits for a person. Whole-tool `Bash` allow rules and allowing hooks prompt for, rather than run, shell writes to files the file tools refuse outright, such as the host credentials file.
- **Fixed** (security): A dangerous `rm` (on `/` or the home directory) no longer loses its always-ask safeguard when the same command redirects output to a `~` or wildcard path. Organization per-tool permission ceilings are no longer dropped for an MCP tool named `__proto__`, and sandboxed Bash commands on Linux no longer inherit an open handle on the Claude Code executable.
- **Fixed**: A folder's CLAUDE.md is no longer attached twice after resume or compaction, switching between Opus 5.5 and Sonnet 5.5 no longer rewrites earlier MCP tool announcements, `claude -p` stops repeating a model fallback after a mid-reply switch, and Bedrock and Vertex startup model checks honor an enforced `availableModels` list.
- **Fixed**: `asyncRewake` hooks with a missing script are reported once instead of waking Claude repeatedly, Remote Control gives up on an unanswered reconnect after 30 seconds, `claude remote-control` registers behind an HTTP proxy, and SessionStart hooks from synced plugins run in new cloud sessions.
- **Improved**: `/config` cycles settings both ways with ←/→, plugin marketplace errors explain why a marketplace was refused, large MCP tool results use less memory, and screen reader mode gets eight fixes for cursor placement, hints and repeated announcements. VS Code adds "Run in background" for a running command or subagent.

### v2.1.286 (2026-09-30)

- **Added**: Stacked permission requests show a count such as "2 of 5", and the "N more" rows of fullscreen lists accept clicks to jump to that end of the list.
- **Changed**: One retry limit now covers a whole model call, so a failing call sends at most 14 requests with default settings. `--bare` connects only the MCP servers named on the command line, sends no system reminders and starts no background tasks; a shell command reaching its timeout under `--bare` stops instead of moving to the background.
- **Changed**: Plugin installs refuse npm sources that are git repositories or folders and install plugin dependencies only from registry packages. `/hooks` opens on one list of configured hooks grouped by event. In VS Code, Stop and Escape end only the current turn and background agents keep running.
- **Fixed** (security): MCP error messages no longer show a credential's value when "Bearer" or "Basic" precedes its key name. Percent-encoded Bearer tokens, secrets whose key name contains an invisible character and URL passwords with punctuation are fully redacted in logs and transcripts.
- **Fixed**: `claude --resume` and `--continue` no longer lose every turn after a batch of parallel tool calls when the earlier session crashed. Tools or hooks returning an object, number or boolean no longer cause API 400 errors, and a refused default model now triggers one retry on the previous model of the same tier.
- **Fixed**: The Claude apps gateway spend meter prices 1-hour cache writes correctly and counts every model call's input tokens on turns that run server-side tools. Remote Control sessions disconnect when organization policy turns Remote Control off, and `/compact`, `/clear` and `/rewind` typed while viewing a background agent now ask which conversation to act on.
- **Improved**: When a project or user skill named `verify` exists, Claude is told to run it right before committing, except for docs-only and tests-only commits. Ctrl+G opens editors on the prompt's cursor line, and the model fallback notice says when a fallback dropped the context window from 1M to 200K.

### v2.1.285 (2026-09-29)

- **Added**: `claude --desktop` opens the Claude desktop app on the current directory, or on a session with `--continue` / `--resume <id>`. `claude plugin configure <plugin>` shows a plugin's options and which are unset, or saves new values from stdin with `--values-stdin`. `claude plugin install --config` accepts `<server>.<key>=<value>`, so a bundled `.mcpb` MCP server can be configured at install time.
- **Added**: An `allowedProviders` managed setting limits which API providers a machine may use: Anthropic API, a custom endpoint, Bedrock, Mantle, Vertex AI, Foundry, Claude Platform on AWS or a Cloud gateway. `CLAUDE_CODE_DISABLE_WEB_FETCH` turns off the WebFetch tool, and `CLAUDE_CODE_NONSTREAMING_TIMEOUT_RETRIES` caps re-sends of a timed-out non-streaming fallback request.
- **Changed**: Background Bash and PowerShell commands stop after a time limit (their `timeout` with `run_in_background`, default 30 min, max 2 h), and Claude is notified. Sessions behind a custom `ANTHROPIC_BASE_URL` use the 1M context window of models that have one (Opus 4.7+, Sonnet 5+, Fable); run `/autocompact 200k` if the gateway stops at 200K.
- **Changed**: `claude -p` and Python Agent SDK sessions on third-party providers or with telemetry off start in auto mode when no permission mode is configured. Team and Enterprise sessions withhold WebFetch until the organization policy loads if it could not load at startup. The MCP server name `widgets` is reserved in cloud sessions and on self-hosted runners, `/ultrareview` on macOS and Linux requires git 2.31+ for local uploads, and `/tasks` folds Claude Code's own background work under one "System tasks" row.
- **Fixed** (security): The PowerShell tool's permission check no longer skips deny and ask rules when its command parser fails to start. An `Artifact` allow rule no longer publishes files outside the working directories without asking. Redacted logs no longer show part of a URL password containing `@` or `%40`, `/ultrareview` uploads leave out changed credential files such as `server:8443.key`, and the `/claude-api` eval scaffold no longer writes through planted symlinks or hard links.
- **Fixed**: Fork subagents keep the parent's plan mode or `dontAsk` mode, `claude -p --permission-prompt-tool` receives background subagent permission requests, a reply from `claude agents` no longer approves a pending command by accident, and failing streaming requests share one retry budget instead of retrying up to 21 times.
- **Fixed**: Claude Code starts with a warning instead of refusing when the OS denies reading the managed settings file, plugin installs over SSH honor `GIT_SSH` and `core.sshCommand`, synchronous hooks no longer hang on background processes they start, and `claude mcp list` includes WebSocket servers.
- **Improved**: `/resume` and `claude --resume` open a session already running in the background, auto-mode subagents stop as soon as they hand back their report, and Bedrock and Vertex sessions fall back to an older model of the same tier when access to the default is removed.

### v2.1.284 (2026-09-28)

- **Added** ⭐: Claude Sonnet 5.5 (`claude-sonnet-5-5`) is now the default Sonnet model on the Anthropic API, with a 1M context window, $2/$10 per Mtok and $0.20/Mtok cache reads.
- **Added**: Auto mode's prompt before a read outside the working directories offers "Yes, but ask again next time", which allows that one read only. `/mcp reconnect all` retries every MCP server that failed to connect or needs authentication. `effortSlider:decreaseEffort`, `increaseEffort` and `toggleUltracode` keybinding actions make the `/effort` slider keys rebindable.
- **Added**: Claude apps gateway spend limits show dollar amounts in `/usage` and the status line, and `rate_limits.spend_limit` gains `used_usd`, `limit_usd` and `period`. Gateways also gain startup warnings for an empty or incomplete managed `availableModels`, Google Cloud auth for telemetry forwarding and `private_key_jwt` client authentication with the identity provider.
- **Changed**: Interactive terminal and VS Code sessions start in auto mode when no permission mode is configured, on every plan and provider; `permissions.defaultMode` still overrides it. Ultracode is now its own toggle in `/effort` (Tab, or `/effort ultracode [on|off]`); it no longer forces xhigh effort and stays on at any effort level.
- **Changed**: Retries after a connection dropped mid-response share one budget with the request's other retries, so a failing request gives up sooner. On the Anthropic API, safety-related model switches in sessions that pin an Opus model with `ANTHROPIC_DEFAULT_OPUS_MODEL` or `modelOverrides` now use the model the API picks for each kind of flag.
- **Fixed** (security): Under managed `allowManagedPermissionRulesOnly`, plugins from marketplaces, claude.ai and npm no longer pre-approve their own tools via `allowed-tools`; only official Anthropic sources or sources that managed settings vouch for keep it. Rules symlinked into `.claude/rules` from outside the project, and a `.claude` directory symlinked from outside it, now require the external-imports approval. `ANTHROPIC_FOUNDRY_RESOURCE` values that are not plain resource names are refused instead of being interpolated into the endpoint host.
- **Fixed**: Damaged response streams are retried or reported as interrupted instead of showing raw JSON errors or writing "undefined" into an answer. "Prompt is too long" errors after compacting trigger one more compaction. Resumed-session MCP tool calls wait up to 10 seconds for a connecting server instead of failing with "No such tool available".
- **Fixed**: `claude mcp add` refuses when managed settings restrict MCP servers to plugins, Elicitation hooks honor `{"decision":"block"}`, failed hooks log their stderr and status code, and the Explore subagent inherits an unrecognized custom model instead of switching to Opus.
- **Improved**: Startup builds only the parts of the settings schema that the settings files use. Auto-memory loading neutralizes invisible characters and tags imitating Claude Code markup in `MEMORY.md` and recalled notes. VS Code adds optional message timestamps and plugin load errors in Manage plugins.

### v2.1.283 (2026-09-25)

- **Added**: `deniedModels` blocks specific models even when `availableModels` allows them. `availableModelsMatch: "exact"` makes an `availableModels` entry allow only the version it names, so new releases stay blocked until listed.
- **Added**: `/doctor prompt-audit` (also `/checkup prompt-audit`) audits CLAUDE.md files, skills, agents and commands for prompting patterns written for older models. Stale paths, stale commands and contradicting instruction files lead the report.
- **Added**: `CLAUDE_CODE_GATEWAY_HINT_HEADERS=1` adds `x-claude-code-prompt-id` so LLM gateways can group the requests that serve one prompt. `OTEL_LOG_TOOL_CONTENT=1` now also exports MCP, WebFetch and WebSearch outputs. Claude apps gateways gain a `load_test_mode` block and a `mantle` upstream for Amazon Bedrock's Mantle endpoint.
- **Changed**: Interactive sessions on third-party providers or with telemetry off start in auto mode when no permission mode is configured; `permissions.defaultMode` still overrides it. `--system-prompt` and `--append-system-prompt` accept their text and `-file` forms together, with the file's text first.
- **Changed**: `Skill(anthropic-skills:<name>)` deny rules also block that skill when Claude Desktop delivers it as a plugin. `claude plugin eval` refuses git versions older than 2.31. The 2.1.282 reservation of the `claude-ai` name is reverted.
- **Fixed** (security): On Windows, the PowerShell tool no longer lets `cmd /c rd`, `rmdir`, `del` or `erase` delete drive roots, the home folder and other folders that `Remove-Item` refuses. An invalid nested value in managed `sandbox` settings now fails closed while the rest of the block still applies.
- **Fixed**: Stdio MCP servers no longer keep running when the session ends during their startup, and a brief HTTP 404 from a stateless remote MCP server no longer leaves it unusable for the session. `/context` counts MCP server instructions as their own row. MCP progress notifications survive a move to the background.
- **Fixed**: `claude plugin validate` rejects names Claude Code cannot install and paths for `outputStyles`, `themes`, `monitors` or `lspServers` that are missing or leave the plugin directory. Several `installed_plugins.json` recovery and uninstall issues are fixed.
- **Improved**: Images returned by MCP tools are also saved to a file that other tools can open. Long lists across `/mcp`, `/tasks`, `/help` and other pickers support page keys, the mouse wheel and clicks. First-reply and startup latency are reduced.

### v2.1.282 (2026-09-24)

- **Added**: `maxProseWidth` caps the width of Claude's prose in wide terminals while tables and code blocks keep the full width. A startup notice and `/status` and `claude doctor` entries list telemetry variables in project settings that were ignored or turned telemetry off.
- **Added**: `allowClaudeInChromeWithManagedMcp` lets `claude --chrome` run alongside an exclusive `managed-mcp.json`. Claude apps gateways gain `store.readiness_grace_seconds` so `/readyz` stays ready through a short Postgres outage.
- **Changed**: Project and local settings ignore OpenTelemetry variables that turn on export, set its endpoint or capture content, such as `CLAUDE_CODE_ENABLE_TELEMETRY` and `OTEL_LOG_*`. Auto mode uses the server-side classifier by default on a direct Anthropic API connection when telemetry is off (`CLAUDE_CODE_AUTO_MODE_SERVER=0` opts out).
- **Changed**: `sandbox.excludedCommands` ignores project and local entries when managed settings or `--settings` set `allowUnsandboxedCommands: false`, or managed `allowManagedDomainsOnly: true`. On Windows and WSL, a present but invalid or unreadable admin policy keeps user-writable HKCU and WSL `/etc/claude-code` settings from applying.
- **Changed**: `Skill(anthropic-skills:*)` and `Skill(claude-ai:*)` allow rules cover only skills synced from claude.ai. Skill folders, command files and workflow commands in those namespaces stop loading, and MCP servers with those names list no skills or prompts; 2.1.283 reverted the `claude-ai` part.
- **Fixed** (security): Repository, user and `--add-dir` skills, commands and skills-directory plugin manifests no longer pre-approve their tools via `allowed-tools` under managed `allowManagedPermissionRulesOnly`. Mistyped values for managed boolean lock keys now apply the lock, and managed `permissions`, `autoMode`, `worktree` and `attribution` blocks still apply when one nested value is invalid. Bash permission rules with a mid-pattern `:*` now work from every source.
- **Fixed**: Conversations whose history holds web search results the API cannot decrypt no longer fail every request with a 400 error. Continued and resumed sessions keep more of their earlier extended thinking, and an "Invalid `data` in `redacted_thinking` block" error drops thinking blocks and retries once. Compaction retries on a fallback model when the summarization request is refused.
- **Improved**: Very large sessions resume faster, including ones never compacted. `/artifacts` lines up titles and supports paging, the mouse wheel and clicks.

### v2.1.281 (2026-09-23)

- **Added**: MCP servers negotiating protocol 2026-07-28 can request browser-based elicitation. `claude plugin validate` now detects MCP entries that would be dropped, undeclared `${user_config.*}` references and insecure URLs. It also warns about unquoted `${CLAUDE_PLUGIN_ROOT}` in shell-form hooks.
- **Added**: Claude apps gateways support Bedrock `assume_role`, including cross-account roles and optional per-developer sessions, and `guardrail: {id, version}` on all Bedrock upstreams or none. `telemetry.resource_attributes` supplies fixed telemetry labels; Desktop policy blocks accept newer keys including `blockReadsOutsideWorkingDirectories` and `disableBypassPermissionsMode`.
- **Added**: `"attribution": false` hides commit and PR attribution. Older CLI versions skip a settings file containing this value, so retain the object form when sharing settings across versions. `/insights` can estimate how many recent permission prompts auto mode could have handled.
- **Changed**: Send-now (`ctrl+enter` or `ctrl+x ctrl+s`) moves running tools into the background instead of cancelling the turn. When auto mode uses server-side review, read-only and sandboxed shell commands also wait for that review and can be blocked. `CLAUDE_CODE_AUTO_MODE_SERVER=0` now also selects the billed local classifier on direct Anthropic API connections; `1` opts in to server-side review.
- **Changed**: Dangerous-`rm` prompts in auto and bypass modes deny the command after two unanswered minutes and provide a rewrite hint. Set `CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT=1` to retain an unlimited wait. Self-hosted runner wrappers or `command` hooks that append system prompts must switch to `--system-prompt-file` or `--append-system-prompt-file`.
- **Fixed** (security): `claude --bg` now requires workspace trust before launching or running project hooks. Spawned sessions inherit `--setting-sources`; permission rules containing a NUL byte match nothing. Permission dialogs no longer read macOS special paths before approval, and recursive removal whose target consists only of command-substitution output prompts even with a Bash allow rule. `CLAUDE_CODE_DISABLE_SUBSTITUTION_RM_PROMPT=1` disables that added prompt.
- **Fixed**: Resume preserves more of the original history and prompt cache, including large or interrupted sessions and reconnecting MCP tools. Proxy-stream recovery no longer silently presents truncated responses as complete or executes a tool twice for duplicated events. Scheduled tasks and `/loop` no longer refire every second after delivery failures.
- **Fixed**: Blocking `mcp_tool` hooks wait for connecting servers, up to the MCP connection timeout. macOS credential writes no longer lose MCP tokens when the keychain is locked, and plugin update resolves the installed scope when `--scope` is omitted.
- **Improved**: `--agents` accepts a JSON-file path with `-p`; `/batch` works with worktrees supplied by a `WorktreeCreate` hook outside a Git repository. Cloud sessions gain a fast-mode switch when the plan and model support it. Terminal fixes cover keyboard focus, scrolling, Vim motions and accidental dialog confirmation.

### v2.1.280 (2026-09-22)

- **Added**: Claude Opus 5.5 (`claude-opus-5-5`) becomes the default Opus model. The release announces 1M context and API prices of $4 input, $20 output and $0.20 cache-read per million tokens. Pro and Team Standard now default to Opus rather than Sonnet.
- **Added**: `CLAUDE_CODE_MAX_MCP_DESCRIPTION_LENGTH` overrides the 2,048-character cap on MCP tool descriptions and server instructions for the session. The `hook_execution_complete` OpenTelemetry event includes output sizes and counts of oversized outputs saved to files.
- **Added**: VS Code gains `/status`, `/sandbox`, `/chrome`, `/export` and `/skills` dialogs, including each skill's source, token estimate and enablement control. Typing `/plan` opens or starts the planning flow.
- **Fixed** (security): Symlinked writes are checked against their actual destination, preventing `acceptEdits`, allow rules and auto mode from approving an outside write because its apparent path is inside the project. Artifact republishes that would reset database access rules or drop viewer-profile scope are refused. Marketplaces imitating reserved names are rejected, including previously added ones.
- **Fixed**: A skills-folder `manifest.json` could cause local skills to be moved into `.trash`; that no longer happens. Auto-mode safety checks stop repeated declines and back off on missing answers, ending the turn after ten consecutive missing answers. Resume and background-agent fixes preserve prompt caching, messages and reports across compaction.
- **Changed**: `PermissionRequest` rejects agent-type hooks with an error directing users to command or HTTP hooks. Newly released models no longer inherit effort settings saved before effort became per-model; Opus 4.7, Opus 4.8 and Fable 5 also stop overriding explicit effort choices with their launch defaults.
- **Changed**: Enter and Esc confirm or cancel dialogs; bind `y` and `n` to `confirm:yes` and `confirm:no` to restore those shortcuts. Fullscreen `ctrl+l` / `cmd+k` redraws the screen again, reverting the transcript-clearing behavior introduced in v2.1.260.
- **Changed**: Git in self-hosted runner lifecycle hooks ignores hook folders and programs configured in shared Git files. Local-path and `git://` remotes there require `GIT_ALLOW_PROTOCOL`.
- **Fixed**: Voice dictation responds to cancellation, malformed transcripts no longer repeatedly break sessions, and unsupported advisor requests behind gateways retry without the advisor. Cloud sessions renew GitHub Enterprise Server tokens; Code Review reports when `REVIEW.md` instructions exceed its size limit.

### v2.1.278 (2026-09-19)

- **Changed**: Auto mode on the Claude API, for Enterprise users, and on Bedrock, Vertex, Foundry and gateways defaults to the server-side classifier, which does not charge for classifier overhead. `CLAUDE_CODE_AUTO_MODE_SERVER=0` opts out on Bedrock, Vertex, Foundry and gateways, and a session that falls back to a billed classifier now warns. See the [auto mode classifier billing documentation](https://code.claude.com/docs/en/auto-mode-classifier-billing).
- **Added**: An `Auto mode server` row in `/status` showing whether this session's auto mode classifier runs on the server.

### v2.1.277 (2026-09-18)

> Reads `AGENTS.md` as project instructions when a project has no `CLAUDE.md`, marks subagent results as subagent output so their text cannot pass as session instructions, and removes the TaskOutput tool.

- **Added**: AGENTS.md support. In a project with no `CLAUDE.md`, Claude Code reads `AGENTS.md` instead; the choice lives under "Project instructions" in `/config`. Not yet available on Bedrock, Vertex or Foundry.
- **Added**: `CLAUDE_GATEWAY_PROXY_IS_EGRESS_BOUNDARY=1` for Claude apps gateways whose only egress is a forward proxy: every outbound request hands the proxy the hostname instead of resolving it locally. Gateway upstreams also accept an optional `headers:` map for static headers sent to a proxy you run in front of a provider.
- **Changed** (security): Subagent results reach the main agent under a header marking them as subagent output, with the result indented, so text in a result cannot pass as the session's own instructions. Workflow scripts' computed `agent()` prompts on Bedrock, Vertex and Foundry reach the subagent framed as script-authored text.
- **Fixed** (security): A `sandbox.excludedCommands` glob exempting an entire compound Bash command from the sandbox when only one part matched; every part must now match.
- **Fixed**: `claude -p` and Agent SDK sessions hanging with no result after an internal error (they now report the error and exit with code 1), and conversations failing every request with "text content blocks must be non-empty" when an earlier assistant turn held an empty text block.
- **Fixed**: Around fifty further crash, resume and rendering issues, including launch crashes on malformed `~/.claude.json` values (`theme`, `claudeAiMcpEverConnected`, `customApiKeyResponses`), resume failures on malformed saved history, Grep and Glob reporting no matches when the search could not start, and the Write tool silently ending the turn when the target path is an existing directory.
- **Changed**: The TaskOutput tool is removed. Claude reads a background task's output file with Read instead, and the `taskOutputMaxChars` setting and `TASK_MAX_OUTPUT_LENGTH` no longer have any effect.
- **Changed**: Fable always appears in `/model` on the Anthropic API, greyed out only when organization settings disable it. `/ultrareview` in non-interactive sessions refuses when the repository has no base branch or shared history.
- **Improved**: Invisible Unicode formatting and tag characters in a prompt are removed, and the cleaned prompt is shown for review before it is sent. Claude reads claude.ai artifact links with the Artifact tool instead of WebFetch when that tool is available.

### v2.1.276 (2026-09-18)

- **Fixed**: Every request failing with `400 ... Input tag 'advisor_20260301'` when `ANTHROPIC_BASE_URL` points at a proxy or gateway, a regression introduced in v2.1.275.

### v2.1.275 (2026-09-17)

- **Added**: The skills and plugins enabled on your claude.ai account sync to terminal sessions signed in with it. Opt out with `syncClaudeAiSkills: false` or `syncClaudeAiPlugins: false`.
- **Added**: A send-now key (ctrl+enter, or ctrl+x ctrl+s) that interrupts the current turn and sends all queued messages at once; sent and queued messages show in gray until the model receives them.
- **Added**: `/plugin install <plugin> --marketplace <source>` offers to add the marketplace before installing. Claude apps gateway sign-in now names the signed-in account for confirmation before the credential is saved, and `/status` shows it. A startup warning appears when a configured `otelHeadersHelper` fails.
- **Fixed** (security): Plugin and marketplace messages, logs and `claude plugin marketplace list` showing a password or token stored in a git, ssh or marketplace URL. `SubagentStop` hooks with a specific `matcher` fired for every stopping subagent whose agent type was empty. Sandboxed Bash commands could not write to project directories named `hooks/` or `config/`.
- **Fixed**: Prompt-cache misses caused by a restored memory file's age note changing between requests after a compaction or resume, and by attachments recorded earlier in a conversation.
- **Fixed**: Sandboxed Bash commands on Linux reporting exit code 0 for failed commands when the shell is zsh, and `--resume`, the resume picker preview and the transcript view failing on a session whose saved history contains a malformed task-reminder or @-file attachment entry.
- **Fixed**: `claude plugin marketplace update` deleting a GitHub marketplace's local copy when the fetch failed, `/rewind` in a forked or background session restoring a zero-filled or truncated file, and Grep, Glob and @-file suggestions hanging on searches over the 20MB output cap.

### v2.1.274 (2026-09-16)

- **Added**: A visible warning when memory usage is critical, with steps to free memory or restart safely. Background commands are now stopped only when memory is critically low, instead of after 30 idle minutes under mild pressure.
- **Added**: `CLAUDE_CODE_MCP_STARTUP_WAIT_MS` bounds how long the first non-interactive turn waits for connecting MCP servers (`0` means don't wait). In `--input-format stream-json` sessions, deferred MCP servers no longer hold the first turn for up to 2 seconds.
- **Added**: OpenTelemetry gains an `effort` attribute on the `claude_code.llm_request` span and a `claude_code.managed_settings_resolved` event describing managed-settings sources (redacted settings and digests with `OTEL_LOG_MANAGED_SETTINGS=1`). `OTEL_LOG_RAW_API_BODIES=file:<dir>` now writes an `index.jsonl` linking responses to request files.
- **Fixed**: Sessions stuck endlessly retrying "unexpected tool_use_id" 400 errors. Corrupted transcripts self-heal where possible; otherwise a clear error with a `/rewind` hint ends the loop.
- **Fixed**: An active `/goal` lost when resuming a compacted session, and hook-driven sessions ending with "Prompt is too long" instead of compacting after a second context overflow.
- **Fixed**: MCP reliability: Streamable HTTP tool calls timing out after about 5 minutes despite a longer per-server `timeout`, legacy HTTP+SSE servers configured as `http` failing on a 4xx first response, list-changed notifications ignored without `listChanged`, and 403 `insufficient_scope` reported as an expired sign-in.
- **Fixed** (security): MCP connection errors and the MCP login tool description no longer show secrets resolved from `${VAR}` placeholders. Bash commands that loop over or assign certain special shell variables now ask for permission, and worktree-isolated sessions refuse Bash commands with certain nested shell expansions.
- **Fixed**: `claude agents` losing `--model`, `--effort`, `--permission-mode` and `--agent` after an auto-update relaunch, and subagents with `model: "opus"` on Bedrock, Vertex or Foundry leaving the session's model when its id has no recognizable family.
- **Changed**: `"type": "sdk"` MCP entries in `.mcp.json`, settings, plugins and agent files are skipped with a warning; only an SDK host application can register in-process servers.
- **Changed**: Bedrock, Vertex, Foundry and telemetry-disabled installs use the v2 MCP client and MCP 2026-07-28 negotiation with direct HTTP servers by default. Opt out with `MCP_SDK_GENERATION=v1` or `MCP_PROTOCOL_NEGOTIATION=legacy`.
- **Changed**: `/code-review` uses leaner inline review prompts for every model without tuned settings instead of spawning many review subagents. Plugin and marketplace clones leave Git LFS files as pointers (`git lfs pull` fetches them).
- **Improved**: The Claude apps gateway drains in-flight requests for up to 25 seconds on SIGTERM (`CLAUDE_GATEWAY_DRAIN_TIMEOUT_MS`), retries its first Postgres connection, and checks spend limits in one database round trip instead of four.

### v2.1.273 (2026-09-15)

- **Added**: Opt-in request headers for LLM gateways (`x-claude-code-request-class`, `x-claude-code-agent-type`, `x-claude-code-prev-tool-durations`, `x-claude-code-compaction`, `x-claude-code-context-compacted`) behind `CLAUDE_CODE_GATEWAY_HINT_HEADERS=1`.
- **Added**: A notification when an MCP server disconnects mid-session and automatic reconnection gives up, pointing at `/mcp`. A session started with `claude --remote-control` or `/remote-control` can be forked from the Claude app into a background session on your computer.
- **Fixed** (security): Bash commands the permission checker cannot fully analyze skipping the prompt under `permissions.blockReadsOutsideWorkingDirectories`, and a subshell hiding a dangerous `rm` in bypass mode. Under the same setting, a memory directory chosen by a repository's settings is no longer loaded, recalled or indexed.
- **Fixed** (security): `allowManagedMcpServersOnly`, `deniedMcpServers` and `disableClaudeAiConnectors` set via MDM or `managed-settings.json` being ignored when server-managed settings are also present. Skills synced from claude.ai move to the recoverable trash when the organization turns Skills off.
- **Fixed**: The context meter and auto-compact counting advisor-tool turns at about twice their real size, which made auto-compact fire at about half the real window. `/login`, `/upgrade` and `/extra-usage` no longer discard earlier thinking and force a full prompt-cache rewrite.
- **Fixed**: Sub-agents and background agents reported as failed when the final streamed reply omitted token usage or a model id, and saved scheduled tasks running in the wrong session after `.claude/scheduled_tasks.json` was copied into another folder such as a new worktree.
- **Changed**: Reverted the v2.1.268 check of Read and Edit deny rules on Bash lines the permission checker can't analyze (`eval`, `env -C`); commands like `time -p make build` prompt again instead of being denied.
- **Changed**: Auto mode on Bedrock, Vertex and Foundry uses the local classifier by default; `CLAUDE_CODE_AUTO_MODE_SERVER=1` selects the platform's server-side classifier. `OTEL_LOG_TOOL_DETAILS=1` also adds real agent, skill, plugin and MCP server names to cost and token metrics.
- **Changed**: Signing in with a Claude account also requests access to your claude.ai plugins. `/bug` and `/feedback` reports include only model-behavior parameters from the last API request, omitting request metadata and `CLAUDE_CODE_EXTRA_BODY` fields.
- **Improved**: Long-session responsiveness (hook progress and sub-agent activity no longer re-process the whole conversation), plus clearer errors for SSL/proxy failures, expired MCP sign-ins, GitHub SAML or IP allow lists in cloud sessions, and `/autofix-pr`.

### v2.1.272 (2026-09-14)

- **Fixed**: Bug fixes and reliability improvements. Upstream provides no further detail.

### v2.1.271 (2026-09-14)

- **Added** (security): Auto mode with sandboxing accepts a per-command `allowed_domains` list on Bash, PowerShell and Monitor. The hosts a command needs are reviewed together with the command and opened for that command alone; every other host is refused.
- **Added**: `omitClaudeMd` in agent frontmatter and in `--agents` JSON lets custom and plugin subagents run without user, project and local `CLAUDE.md` files. Managed policy files still load.
- **Added**: `claude plugin install` and `claude plugin update` accept `--accept-command <sha256>`, which approves exactly the command a previous `--json` run displayed instead of blanket `-y`.
- **Added**: Fast mode works in Claude Code Remote sessions where the organization allows it. The `/config` panel gains mouse support in fullscreen mode, and `modelPricing` accepts a `multiplier` above 1 (up to 10) for internal chargeback.
- **Fixed**: An enterprise `managed-mcp.json` that cannot be read or parsed is no longer ignored. It keeps exclusive MCP control, so user, project and plugin servers do not load, and it warns at startup.
- **Fixed**: Cached organization policy surviving an account, organization or API-key switch; org policy rejected through third-party local proxies set via `ANTHROPIC_UNIX_SOCKET`; cloud sessions rejecting every subagent tool call after a worker restart.
- **Fixed**: Four Bash permission-check gaps around unrecognized option arguments, wildcard expansion inside patterns and option values, shell variable declaration flags, and double `cd`/subshell/`cd`+`git` chains under `permissions.blockReadsOutsideWorkingDirectories`.
- **Fixed**: `/resume` and `/teleport` keeping the previous conversation's file-read tracking, `--resume` dropping the 1M context window on a model-family change, and Claude starting a second copy of a background command after compaction.
- **Changed**: Monitor watches always carry a deadline, at most 30 minutes and 10 in single-prompt `-p` runs, and notify Claude to re-arm. The no-timeout `persistent` option is gone.
- **Changed**: In auto mode, inline `!` shell commands inside a skill or slash command follow default-mode permission rules instead of the safety classifier, and a subagent reports back through a dedicated hand-back call that the classifier reviews.
- **Changed**: Dynamic workflows default to the small size on Pro plans, and the medium guideline drops from 15 to 10 agents.
- **Improved**: Terminal rendering on large diffs and long transcripts, hook feedback with elapsed time and Esc cancellation on `SessionStart`, artifact watching raised from 5 to 10 concurrent artifacts, and `claude mcp serve` progress updates every 30 seconds.

### v2.1.270 (2026-09-12)

- **Fixed**: Read-only git commands in Bash unexpectedly asking for permission after a session had been running for a while, a regression introduced in v2.1.269.

### v2.1.269 (2026-09-11)

- **Added**: Plugin authors can run evaluation suites with `claude plugin eval` and inspect scored JSON and HTML reports.
- **Added**: `/output-style [name]` lists or switches output styles, including through Remote Control and in cloud or other headless sessions.
- **Added**: `bashEditDiffEnabled` includes a file diff in Bash results when Bash handles edits. VS Code gains an agent map and dialogs for hooks and permission rules.
- **Fixed**: Prompt-cache reuse after an output-token cutoff or an interrupted thought. `/goal` now retries with backoff or pauses with a reason after API failures, network drops or limits.
- **Fixed** (security): Plugin extraction no longer leaves files readable by other local users, retains world-writable archive bits, or keeps stale extracted files. Bash `tee` now respects `Edit()` deny rules and destination checks; negated permission rules stay within their settings source.
- **Fixed**: One-off cloud routines could run twice after a transient error; routines using subagents could finish prematurely and mishandle retries.

### v2.1.268 (2026-09-10)

- **Fixed**: Third-party Anthropic-compatible endpoints rejecting every turn with HTTP 400 because of an Artifact input-schema regression introduced in v2.1.265.
- **Added**: WebFetch stops after 300 seconds if the response never finishes. `CLAUDE_CODE_WEBFETCH_DEADLINE_MS` changes this deadline; 0 disables it.
- **Fixed** (security): Deny/ask rules now cover real paths behind symlinked directories. Read/Edit deny rules apply when an unanalyzable command shares the line, and respawned teammates cannot load same-named definitions from untrusted folders.
- **Fixed** (security): MCP and plugin diagnostics no longer expose credentials from git URLs or environment placeholders in MCP configuration.
- **Improved**: Bedrock, Vertex and Foundry keep tool definitions stable across the conversation. Installing, enabling or disabling plugins through `/plugin` takes effect when the menu closes.
- **Changed**: Plain `WebFetch` deny/ask rules no longer govern Artifact reads or updates. Use `Artifact` or `WebFetch(domain:claude.ai)` for that boundary.

### v2.1.267 (2026-09-09)

- **Added**: `maxEffortLevel` caps effort globally or per model under `modelSettings`, including on Bedrock, Vertex and Foundry. Users may select a lower level.
- **Added**: `--system-prompt-snapshot off` refreshes the system prompt on each request when iterating on prompt text.
- **Fixed**: Prompt-cache misses and lost thinking when tools reconnect or disappear, models change, or sessions and subagents resume. Large transcripts now retain parallel tool calls and hook output.
- **Fixed** (security): Unreadable managed `allowedHttpHookUrls`, `httpHookAllowedEnvVars` and `allowedChannelPlugins` admit nothing. Marketplace paths containing backslashes no longer bypass containment on macOS and Linux.
- **Fixed**: Cloud Cowork scheduled tasks can start when organizational settings require sandboxing; custom command, skill and subagent effort frontmatter works on models with pinned default effort.

### v2.1.266 (2026-09-08)

- **Fixed**: The v2.1.265 regression where `CLAUDE_CODE_USE_GATEWAY` alone forced Cloud-gateway sign-in and broke API-key, `apiKeyHelper` or custom-header setups. Its previous behavior is restored; no configuration change is required.

### v2.1.265 (2026-09-08)

- **Added**: `--plugin-dir` accepts a parent folder whose child folders contain plugin manifests; additions and removals are detected while running.
- **Added**: Tool results saved to disk have a 1 GB cap, with truncation indicated in the conversation preview. VS Code can archive inactive sessions, with a 14-day default.
- **Fixed**: Resumed subagents preserve prompt-cache prefixes and hook/skill placement. After a process dies during a tool call, resume retains the interrupted call and original prompt.
- **Fixed** (security): Backslashes in plugin paths no longer evade containment on macOS/Linux. Claude Code status/diff probes no longer execute nested repositories' git clean filters.
- **Fixed**: Non-interactive sessions preserve a shell `cd` across user turns. HTTP MCP connections fall back to legacy HTTP+SSE when needed.
- **Changed**: Managed `forceLoginGatewayUrl` selects gateway authentication from startup, ignoring leftover claude.ai credentials or API keys. Versions 2.1.266 and 2.1.268 fix gateway and compatible-endpoint regressions from this release.

### v2.1.263 (2026-09-06)

- **Fixed**: Bug fixes and reliability improvements. The official changelog does not identify individual changes.

### v2.1.261 (2026-09-04)

- **Added**: `/skill-doctor` to show which loaded skills go unused and what they cost in context, so you can prune them
- **Added**: `bashOutputMaxChars` and `taskOutputMaxChars` settings to raise how much command and background-task output Claude receives inline before it is saved to a file, up to 128K characters
- **Added**: `--append-subagent-system-prompt-file` to read the subagent system prompt from a file, for prompts too large to pass on the command line
- **Fixed**: Resuming a session losing hook output and other context around parallel tool calls, which changed the resumed request
- **Improved**: The dangerous-`rm` safety prompt to also catch `rm -rf` on positional parameters and inside double-quoted `sh -c` scripts

### v2.1.260 (2026-09-03)

> Adds a `/diff` panel for reviewing uncommitted changes live, and fixes two permission-rule bugs: paths with parentheses were silently dropped, leaving "read-only" folders writable, and a single uncompilable pattern could break every file edit in the session.

- **Added**: A diff panel that opens beside the conversation in fullscreen mode and shows your uncommitted changes as Claude edits; toggle it with `/diff`
- **Added**: A likely cause for prompt-cache misses (e.g. tool definitions or system prompt changed, idle past the TTL) to `/cost` and the status line's `prompt_cache` field
- **Fixed** (security): `Edit`/`Write`/`Read` permission rules whose path contains parentheses being dropped as invalid or ignored by the Bash sandbox, which left "read-only" folders writable
- **Fixed** (security): One file permission rule with an uncompilable pattern (e.g. an unclosed `[`) making every file edit fail with `Invalid regular expression`; such a deny rule now guards the literal path it spells
- **Fixed**: `model: fable` agents ignoring the `[1m]` tag on an `ANTHROPIC_DEFAULT_FABLE_MODEL` pin and silently running with a 200K context window
- **Fixed**: The `/model` picker not showing Fable 5.1 for organizations that can use it, which was only accepted when typed as `/model claude-fable-5-1`

### v2.1.259 (2026-09-02)

> Fixes concurrent sessions silently reverting each other's `~/.claude.json` changes, which reset workspace trust and lost MCP/project state, and closes gaps in Bash `Read()` deny rules.

- **Added**: `managedMcpServers` managed setting: organizations can provide HTTP/SSE MCP servers to every user (same entry shape as `.mcp.json`); entries that name a command to run are skipped
- **Added**: `--permission-prompts none` for unattended headless hosts: anything that would prompt is denied automatically while the active permission mode (including auto mode) keeps deciding
- **Fixed** (security): Concurrent sessions silently reverting each other's `~/.claude.json` changes: workspace trust no longer resets and MCP/project state is no longer lost when running many sessions at once
- **Fixed** (security): Bash `Read()` deny rules not covering files given as option values (`--ignore-revs-file=.env`, `-f.env`, `@file`), `git diff`/`git grep` file operands, or `cd DIR && cat FILE` compounds
- **Fixed**: Managed settings silently going unenforced when the managed-settings file, a drop-in, the MDM plist, or the HKLM value cannot be parsed: Claude Code now refuses to start and names the source

### v2.1.258 (2026-09-01)

- **Fixed**: Claude Code failing to launch on macOS 12 (Monterey), a regression introduced in 2.1.255
- **Fixed**: Remote and scheduled sessions failing with "user messages must have non-empty content" after a re-sent permission approval could not be applied

### v2.1.257 (2026-09-01)

> Adds Claude Fable 5.1 as the new default Fable model (1M context) and a Containment Escape rule to auto mode against cloud metadata-credential fetches, egress evasion, and cross-tenant reach.

- **Added**: Claude Fable 5.1 (`claude-fable-5-1`), now the default Fable model: 1M context, $10/$50 per Mtok with $0.25/Mtok cache reads
- **Added**: A Containment Escape rule to auto mode so cloud metadata-credential fetches, egress evasion, and cross-tenant reach are no longer auto-approved unless your environment marks them expected
- **Added**: A one-time prompt in auto mode before the first file read outside the working directories, with the option to block such reads (`permissions.blockReadsOutsideWorkingDirectories`)
- **Added**: `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` to apply `CLAUDE_CODE_SUBAGENT_MODEL` (or the main model) to every subagent, ignoring per-spawn and agent-definition model overrides
- **Changed**: `defaultMode: "bypassPermissions"` in `.claude/settings.json` or `.claude/settings.local.json` is now ignored, like `"auto"`; set it in user or managed settings, or pass `--permission-mode`
- **Changed**: Cowork and claude.ai cloud sessions: reading an artifact that isn't yours now always asks you first, even in auto mode

### v2.1.252 (2026-08-31)

- **Fixed**: Bash commands failing with a task-output-swap error on some Macs
- **Fixed**: "always allow" not saving in a project with no `.claude/settings.local.json` yet
- **Fixed**: Remote Control sessions hosted by Claude Desktop or VS Code stalling for minutes after a degraded claude.ai connection

### v2.1.251 (2026-08-28)

> Adds `PreModelSwitch`/`PostModelSwitch` hook events, a spend-limit bar in `/usage`, and closes three security gaps: a symlink swap that bypassed file-tool permission checks, a plugin marketplace path-traversal escape, and sandboxed Bash output-file redirection.

- **Added**: `PreModelSwitch` and `PostModelSwitch` hook events (block, confirm, or annotate a model switch); `SessionStart` resume hooks now receive session staleness and estimated re-cache cost
- **Added**: Live streaming of a foreground subagent's tool calls and results to Remote Control clients
- **Added**: Spend limit bar in `/usage` and a `rate_limits.spend_limit` status line field for gateway users
- **Fixed** (security): File tools (Read, Write, Edit) following a symlink swapped after the permission check, which could read or write outside the approved location
- **Fixed** (security): Plugin marketplace commands could point outside the plugin directory; such paths are now rejected
- **Fixed** (security): Sandboxed Bash commands could redirect or replace their own output files
- **Changed**: `CLAUDE_CODE_SUBAGENT_MODEL` now sets the default subagent model rather than overriding everything; an agent's `model:` and per-spawn overrides take precedence

### v2.1.250 (2026-08-27)

- **Fixed**: Bug fixes and reliability improvements

### v2.1.248 (2026-08-27)

> Adds a `--restricted` launch mode that strips out command/code-execution and web-fetch tools for locked-down environments, extends cross-session messaging to Bedrock/Vertex/Foundry, and fixes an hourly prompt-cache miss that was silently dropping extended-thinking context in long sessions.

- **Added**: `--restricted` (or `CLAUDE_CODE_RESTRICTED=1`): removes the built-in tools that run commands or code and `WebFetch` (unless named in `--tools`), keeps file tools inside the working directory, refuses `bypassPermissions`, and ignores user, project, and local settings files
- **Added**: `experimental.cacheTtl` (`"5m"` or `"1h"`) to agent frontmatter: a per-agent prompt cache TTL used when no subagent TTL setting is configured
- **Added**: `claude self-hosted-runner --client-label <label>` (or `SELF_HOSTED_RUNNER_CLIENT_LABEL`) to override the label the runner registers with (default: hostname)
- **Added**: Server-managed settings diagnostics: a startup warning when the settings fail to load, and a `/doctor`/`/status` line explaining a load failure or why they weren't fetched
- **Added**: Cross-session messaging (`SendMessage`/`ListAgents`) between sessions on the same machine on Bedrock, Vertex, and Foundry, and when telemetry is disabled
- **Fixed**: A prompt-cache miss (and lost extended-thinking context) roughly once an hour in long sessions, caused by tool definitions being re-rendered after an OAuth token refresh
- **Fixed**: The `ScheduleWakeup` tool definition changing between a session and its `--resume` when the account had entered usage overage, causing a full prompt-cache miss on the resumed session's first turn
- **Fixed**: Claude Desktop and Cowork sessions disappearing after 30 days; transcript cleanup now keeps desktop-written sessions while they are in the app, with a new `desktopSessionCleanupPeriodDays` setting to cap the exemption
- **Fixed**: `/ultrareview` and locally seeded cloud sessions uploading uncommitted edits to `prod.env`-style and `*.tfvars` files, or to editor swap/temp/backup copies of credential files (e.g. `key.pem.tmp`, `id_rsa.swo`); they now stay on your machine
- **Improved**: The Workflow tool's prompt footprint, now about 1k tokens instead of 5.7k, with the script-writing reference moved into a bundled `workflow-authoring` skill

### v2.1.247 (2026-08-26)

- **Added**: The `SendFeedback` tool: when something goes wrong in a session, Claude can draft a feedback report for you to review and send from `/feedback` (turn off with the `feedbackDrafts` setting)
- **Added**: `/claude-api cost-optimize` to profile an existing project's Claude API spend and work through cost levers (caching, token hygiene, batch, effort, model choice) one measured change at a time
- **Changed**: Sonnet 5's default auto-compact window now uses its full 1M context, so sessions on the 1M window auto-compact at about 967K tokens instead of about 934K
- **Fixed**: Sub-agents dying on a first-call model 404: they now use the session's fallback model chain, and the error returned to the parent includes the error type, status, request id, and model
- **Fixed**: A hook or background agent that printed megabytes of error output being able to overflow the conversation and wedge the session on "Prompt is too long"
- **Fixed**: `/compact` and "Summarize from here" in sessions started with `--agent` summarizing under the default system prompt instead of the conversation's own

### v2.1.246 (2026-08-25)

- **Added**: A startup warning for Bash allow rules with a wildcard before the subcommand (e.g. `Bash(git * main)`), since they also match options inserted before the subcommand
- **Added**: An Auto mode tab to `/permissions` for viewing and editing auto mode classifier rules
- **Fixed**: The Write tool reporting "Out of memory" or freezing for a long time after overwriting a very large existing file, even though the file had been written
- **Improved**: Non-interactive sessions (`-p`, SDK, cloud sessions) automatically continue a response cut off mid-stream by a server error, connection loss, or stall instead of ending with an error

### v2.1.245 (2026-08-25)

- **Fixed**: A crash on startup on Linux distributions that ship glibc 2.44 (for example Arch Linux, CachyOS, Fedora Rawhide)

### v2.1.243 (2026-08-24)

- **Added**: A Loops breakdown to `/usage`: per-loop run count, total tokens, tokens per run, and last run
- **Added**: `modelPicker` setting to curate the `/model` picker with an ordered, labeled list of models
- **Added**: `promptCacheTtl` and `subagentPromptCacheTtl` settings so API-key and cloud-provider users can keep a 1-hour prompt cache on the main conversation while subagents stay at 5 minutes
- **Added**: A keyless sign-in under `/login` → Anthropic Console for organizations that don't allow API keys

### v2.1.241 (2026-08-22)

- **Fixed**: Bug fixes and reliability improvements

### v2.1.240 (2026-08-22)

- **Fixed**: Bug fixes and reliability improvements

### v2.1.239 (2026-08-21)

> A Bedrock streaming fix that was silently doubling billed API calls behind proxies, cross-session messaging comes to Windows, and cost estimates now reflect the data-residency premium.

- **Fixed**: Bedrock streaming behind proxies that strip the response `Content-Type` header, which silently doubled billed API calls by re-running every turn non-streaming
- **Added**: Windows cross-session messaging. Claude Code sessions across your machines can now message each other with `SendMessage` and find each other with `ListAgents`, as on macOS and Linux
- **Added**: Cost estimates (`/cost`, status line, `--max-budget-usd`) now include the 1.1× US-only-inference premium for data-residency workspaces
- **Added**: `/claude-api upgrade` migrates Python projects from `anthropic` 0.x to 1.x; the skill's Python reference is updated for 1.x (timeouts use `anthropic.Timeout`, not `httpx.Timeout`)
- **Added**: The one-time fullscreen renderer offer now also appears on Bedrock, Vertex, Foundry, and other previously excluded setups; new installs there start in fullscreen
- **Fixed**: Alpine/musl builds: native image paste, clipboard, and audio-capture add-ons now load (musl-built binaries instead of glibc ones the runtime refused)
- **Fixed**: Claude Code hanging at startup behind an HTTPS proxy when using Bedrock with an SSO profile and `awsAuthRefresh`; the credential pre-check now honors `HTTPS_PROXY`
- **Fixed**: A race where pressing Esc with a prompt queued could let the next turn finish early, leaving the session idle while Claude was still working
- **Fixed**: Custom session titles disappearing from `/resume` after more than ~64 KB of conversation was written following the rename
- **Improved**: `ListAgents` and `/list-agents` now list live teammates, not just subagents and other sessions
- **[VSCode]**: "View usage" in the usage-limit banner now sits inline with the warning text

### v2.1.238 (2026-08-20)

> A Bash-style word-delete keybinding option, plugin marketplace header injection for authenticated fetches, and a fix for unbounded memory growth in long interactive sessions.

- **Added**: A `keybindingFlavor` setting; set it to `"readline"` to make Ctrl+W in the prompt delete back to the previous whitespace, as in Bash (default `"classic"` is unchanged)
- **Added**: Plugin marketplaces: `headersHelper` on a url marketplace or a catalog entry runs a command that mints HTTP headers (e.g. a short-lived token) for catalog and same-origin archive fetches; it runs only at install/update time and confirms with `[y/N]` (or `-y`) first
- **Added**: `claude self-hosted-runner --defer-shutdown-max-min <minutes>`: on SIGTERM, keep serving attached sessions, park what's left after that many minutes, then exit
- **Added**: `claude self-hosted-runner --proxy-authorization-command`/`--proxy-authorization-file` for egress proxies that require a freshly issued `Proxy-Authorization` header on every connection
- **Fixed**: Unbounded memory growth in long interactive sessions; subagent tool results are now released once they leave the recent display window
- **Fixed**: Custom, project, and plugin output styles drifting back to the default voice mid-session
- **Fixed**: MCP elicitation dialogs showing nothing for URLs longer than 4,096 characters, and permission prompts dropping the "don't ask again" option when the project path didn't fit the terminal width
- **Fixed**: Self-hosted runners occasionally being removed by the server after a single slow or lost poll request, handing their healthy session to another runner

### v2.1.237 (2026-08-19)

- **Added**: A built-in "Concise" output style. Claude leads with results and skips preamble and narration while doing the work just as thoroughly; select it under Output style in `/config`
- **Fixed**: Prompt caching for sessions running through an LLM gateway or a custom base URL

### v2.1.236 (2026-08-19)

> A default-model environment variable, an idle notification for cross-session messaging, and stricter wildcard read-deny rules in the macOS sandbox.

- **Added**: `ANTHROPIC_DEFAULT_MODEL` sets the model new sessions start on. A `/model` pick still overrides it and persists across restarts, unlike `ANTHROPIC_MODEL`
- **Added**: `notify_when_idle` on cross-session `SendMessage`. Ask another Claude Code session on this machine to send one notice when it next goes idle: opt-in, one-shot, no polling (macOS and Linux)
- **Security**: On macOS, wildcard read-deny rules such as `**/.env` now take precedence inside allowed read regions, cover the contents of matched directories, and cannot be bypassed by renaming the denied file
- **Improved**: Auto mode sets `Monitor` allow rules aside while it runs, so Monitor commands go through the same review as Bash commands
- **Improved**: Auto mode on Bedrock, Vertex AI, and Foundry, and with telemetry disabled, now uses the same classifier defaults as the Claude API, including severity-scored classification
- **Improved**: The auto mode git status check can no longer be fooled by a repo's `status.showUntrackedFiles=no` setting into reporting a clean tree
- **Improved**: `/goal` checks in automatically after 30 minutes (then 1h, 2h) when a goal is parked behind long-running background work, and `/usage` shows the usage-credits spend row for Team and Enterprise members
- **Fixed**: Clipboard copy, background housekeeping, background sessions, and local MCP logs breaking after the directory a session had switched into was removed (since 2.1.229)
- **Fixed**: The fullscreen renderer failing permanently after a single failed start; it now falls back to the classic renderer instead of exiting on every launch
- **Fixed**: The `/model` picker rendering taller than the terminal; it now shows as many models as fit, with the rest reachable by scrolling
- **Fixed**: Unhandled promise rejections when a subprocess fails to start, such as `powershell.exe` on WSL with Windows interop disabled (a 2.1.234 regression)
- **Fixed**: Runaway session recaps; recap text (automatic and `/recap`) is capped at 400 characters, cut at a word boundary
- **Changed**: `SendMessage` refuses further messages up front once a rapid burst would exceed the recipient inbox, instead of reporting them sent while they were dropped
- **[VSCode]**: Added screen reader support for the transcript, with live announcements for replies, permission requests, errors, and status changes, plus per-turn heading navigation

### v2.1.235 (2026-08-18)

> Prompt-input spellcheck, permission dialogs that say what a grant actually covers, and lighter background cloud sessions.

- **Added**: An optional `spellcheck` setting that underlines misspelled words in the prompt input as you type, using an installed `aspell`, `hunspell`, or `ispell`
- **Improved**: Permission dialogs. Display text and "don't ask again" options now always match what a grant would cover, and "don't ask again" is withheld when contents cannot be fully displayed
- **Improved**: Memory and CPU usage while cloud sessions such as `/ultrareview` or `/autofix-pr` run in the background; their event streams are no longer re-scanned and re-rendered on every update
- **Improved**: The embedded `grep` in native macOS and Linux builds. Pathological patterns fail fast instead of exhausting memory, and `-m N` with `-A/-C` prints correct context
- **Improved**: The context-limit error now says when auto-compact is off and points to `/config` to re-enable it
- **Fixed**: Shift+Tab inside the permission prompt's comment field approving the edit and granting session-wide edit permission instead of closing the field
- **Fixed**: Whole-prompt-cache invalidation when a language server disconnected or reconnected mid-session
- **Fixed**: The Agent tool advertising a general-purpose default in sessions where that agent is unavailable; an omitted `subagent_type` now returns an error listing the available agents
- **Fixed**: Nested markdown list items misaligning at depth 3+, prompt input highlights appearing shifted in some multi-line prompts, and slash commands run mid-response showing HTML entities
- **Fixed**: The expanded task list (`ctrl+t`) always starting collapsed when resuming into a session with open tasks
- **Changed**: Vim mode preserves NORMAL mode and cursor position when toggling the detailed transcript (ctrl+o) or closing a panel

### v2.1.234 (2026-08-17)

> NT-namespace path rejection extends across every pre-approval file access, a GitLab MR badge lands in the footer, sessions resume themselves when a usage limit resets, and the `claude-api` skill stops costing 200K tokens.

- ⭐ **Security**: Remote file reads, session restore, CLAUDE.md includes, workflow scripts, and file uploads now reject Windows NT-namespace (`\??\`) paths, hardening the remaining pre-approval file accesses against the NTLM credential-leak vector
- **Added**: A GitLab merge request badge in the footer and statusline. Repos with a GitLab remote and an authenticated `glab` CLI show `MR !N` with draft, pending, and green states
- **Added**: The optional `CLAUDE_CODE_PROJECT_DIR_NAME` environment variable, so hosts that give each session its own config directory can choose a short name for the per-project transcript directory
- **Added**: The `selection:clear` keybinding action, which clears an in-app text selection and also works in the agents view
- **Changed**: Claude Code continues a session automatically when a claude.ai usage limit resets; turn it off in `/config` under "Continue automatically at usage limit"
- **Changed**: Claude is told to use your account email only to identify you, and not to send it to unrelated services unless you ask
- **Changed**: Removed the "Default teammate model" setting from `/config`; agent-team teammates now use the leader's model unless the spawn names one
- **Improved**: The built-in `claude-api` skill costs ~25K tokens to load instead of ~200K+, by loading reference docs on demand
- **Improved**: `/permissions` can be opened while Claude is working, with rule changes applying to the rest of the turn, and `/add-dir`, `/autocompact`, `/theme`, `/help`, `/config`, and `/advisor` open mid-turn in the fullscreen TUI
- **Improved**: Your own prompts render markdown in the transcript, and auto-generated session titles read as short names ("Login button bug") rather than sentences
- **Fixed**: Auto mode in very long sessions repeatedly re-checking and denying sandboxed commands' network access after compaction, and session-scoped permission answers being dropped when answering background subagent prompts
- **Fixed**: MCP diagnostics printing resolved secrets; scope-conflict warnings show the configured `${VAR}` form and connection failures show only the server origin
- **Fixed**: `strictKnownMarketplaces` allowlists accepting SCP-style git marketplace sources whose host differs from the one git would connect to
- **Fixed**: Credential masking on relayed permission previews hiding commands, paths, or destinations from the approver, and oversized private-key blocks not redacting under full-strength redaction
- **Fixed**: Accepting the fullscreen renderer prompt restarting the session without its permission mode, tool rules, model, or effort flags, and `/tui` dropping launch `--allowed-tools`/`--disallowed-tools` rules
- **Fixed**: A crash when a non-streaming fallback API response (typically via third-party gateways) contained a thinking block missing its thinking field
- **Fixed**: Remote Control sessions keeping phones and claude.ai/code updated on permission mode and model, effort picks applying across hosts, and files sent during Desktop/VS Code-hosted sessions failing to upload
- **Changed**: `/goal` clears itself with a notice when a turn dies on an unrecoverable error, and checks in when background tasks keep it waiting 30+ minutes (`CLAUDE_CODE_GOAL_CHECKIN_MINUTES=0` opts out)

### v2.1.233 (2026-08-14)

> Todo tools disappear on the newest models, memory cgroups arrive for Bash on Linux, and the NT `\??\` path bypass is closed.

- **Added**: GitLab merge request URL support in the `--worktree` flag and the `claude agents` view, where MRs display as `!N`
- **Added**: An opt-in `forward_user_identity` apps gateway setting on Anthropic upstreams that sends the signed-in user's identity as headers, so a proxy behind the gateway can attribute spend per user
- **Added**: Opt-in memory cgroup support for Bash tool commands on Linux (`CLAUDE_CODE_TOOL_MEMORY_LIMIT`), so a runaway build cannot stall the session
- **Added**: `CLAUDE_CODE_WEBFETCH_CACHE_TTL_MS` to configure the WebFetch session URL cache TTL (default unchanged at 15 minutes)
- **Security**: Fixed Windows paths spelled with the NT `\??\` device prefix bypassing UNC path validation, closing an NTLM credential-leak vector
- **Changed**: Todo/task-tracking tools (TaskCreate/Get/Update/List, TodoWrite) are no longer available on Opus 4.8, Sonnet 5, Fable 5, Mythos 5, and newer models; set `CLAUDE_CODE_ENABLE_TODO_TOOLS=1` to bring them back
- **Changed**: Reverted the 2.1.232 Bash permission changes for Cygwin-style symlinks on Windows and for input redirections (`< file`); a narrower version returns in a later release
- **Fixed**: Idle sessions on Linux sometimes keeping one CPU core at 100% when sandboxing is enabled
- **Fixed**: Notification hooks not firing for permission prompts when running under Claude Desktop or VS Code
- **Fixed**: MCP v2 connections endlessly reopening the subscriptions/listen stream against servers that terminate long-held streams on a fixed timeout, such as serverless hosts
- **Fixed**: Bundled skill aliases like `/checkup` and `/review` reporting "Unknown command" in `-p` mode when a user or project skill shadows the bundled skill
- **Fixed**: Skill and command argument substitution re-expanding argument values as template markers
- **Fixed**: Auto mode on Windows repeatedly stopping for manual approval on ordinary `cd <dir> && <command> > file` Bash commands (a 2.1.232 regression)
- **Improved**: `claude self-hosted-runner` session start time, apps gateway error forwarding for Vertex, Foundry, and Claude Platform on AWS 400/413 errors, and `claude plugin validate` checking bare `.claude/skills` directories
- **Improved**: Print mode writes a `[claude-code:unrecognized_model]` line to stderr when a request goes out for a model ID Claude Code does not recognize; map it with `modelOverrides` to silence

### v2.1.232 (2026-08-13)

> Subagent forking becomes the default, sessions can be @-mentioned by name, GitLab lands in plugin marketplaces, and three permission bypasses are closed on Windows.

- ⭐ **Changed**: Subagent forking is on by default. A `subagent_type: "fork"` subagent inherits the full conversation and prompt cache, and non-teammate agent spawns in interactive sessions now run in the background
- **Added**: Type `@` in the prompt to mention another Claude session by name; Claude then uses `SendMessage` to reach that session directly
- **Added**: GitLab support in plugin marketplaces. Bare `gitlab.com` repo URLs, including nested subgroups, clone like `github.com` URLs, and clone auth-failure hints name your actual git host
- **Added**: Secret redaction for the GitLab token families (`glrt-`, `gloas-`, `glptt-`, `glagent-`, `glimt-`, `glsoat-`, `glcbt-`, `glft-`, `glffct-`), full redaction of routable `glpat-`/`gldt-` tokens, and the same sandbox and credential-path protection for the `glab` CLI config store as `gh`
- **Added**: `/config` rows for "Dialog expiry" and "Messages from your other sessions" (cross-session inbound accept/hold/refuse)
- **Security**: Fixed a PowerShell permission bypass where variable-writing parameters could silently overwrite `$PSDefaultParameterValues` and redirect later commands' file access
- **Security**: Fixed a Windows permission bypass where Git Bash followed Cygwin-style symlinks that path validation saw as regular files; writes through them now require approval
- **Security**: Fixed nested git repositories inheriting trust from a parent directory; each repository now requires its own trust confirmation
- **Security**: Hardened the auto-generated cross-session messaging socket directory on shared `/tmp`, and the Linux filesystem sandbox against a protected-path bypass
- **Fixed**: `SendMessage` now delivers to a bare name that exactly matches one live session, instead of asking to confirm with a ref first
- **Fixed**: Interactive sessions on one machine keep unique names. Starting or renaming a session to a name another live session already uses gives it a `name-word-word` variant and tells you
- **Fixed**: MCP connections hanging for the full 30-second connect timeout when a server fails to answer the protocol-version probe
- **Fixed**: Remote Control sessions hosted by a bridge inside a cloud session inheriting that session's transcript or credentials, plus reattachment, idle-reachability, and history-restore regressions
- **Fixed**: mTLS client certificate rotation requiring a restart, malformed AWS or Vertex region values reaching request URLs, and stream idle timeouts failing requests on Bedrock, Vertex, and gateway deployments
- **Improved**: Settings accept `additionalMarketplaces` and `allowedMarketplaces` as aliases for `extraKnownMarketplaces` and `strictKnownMarketplaces`
- **Improved**: The managed settings approval dialog shows endpoint URLs, skips routine OpenTelemetry options, and requires approval for server-managed sandbox binary overrides
- **Improved**: `/code-review` at high, xhigh, and max effort runs in a background agent like the other levels, and `/plugin install plugin@marketplace` refreshes the marketplace first
- **Changed**: `sandbox.ripgrep` is honored only from user, managed, and `--settings` settings; project settings can no longer override the sandbox's ripgrep binary
- **Changed**: Bash input redirections (`< file`) are permission-checked like their argument spellings on all platforms
- **Changed**: Fable 5 is offered as an advisor in `/advisor` again for organizations with Fable access, with usage-credits consent through `/model fable`

### v2.1.231 (2026-08-13)

- **Fixed**: MCP OAuth sign-in failing with a redirect URI mismatch for servers that use a pre-registered OAuth client, such as Slack

### v2.1.229 (2026-08-12)

> Streaming and crash fixes across narrow terminals, Windows paths, and malformed tool calls, plus a `command` plugin marketplace source and tighter `/commit-push-pr` approvals.

- **Added**: Plugin marketplace `command` sources. A local command such as an IDE prints the plugin directory, which is re-resolved each session and applied without a restart; `mode: "link"` uses it in place
- **Added**: Server-supplied Claude Code hook support for self-hosted runner sessions, matching managed-environment behavior
- **Added**: SSE keepalive pings to gateway streaming responses during long thinking pauses, preventing idle-timeout disconnects on Vertex and Bedrock upstreams
- **Added**: `ListAgents` marks disconnected Remote Control sessions as `offline` and labels your cloud sessions as `cloud`
- **Fixed**: Long responses partly disappearing while streaming and being printed twice in the terminal
- **Fixed**: A crash to the error screen, including on `--resume`, when a tool call had a non-string `glob`, `file_path`, or `command` value
- **Fixed**: A RangeError crash when a progress bar or markdown table rendered in a very narrow terminal, which could also crash `claude --continue`/`--resume` at startup
- **Fixed**: A crash on Windows when a tool call or message referenced a file by an extended-length (`\\?\`) or UNC path
- **Fixed**: Auto mode failing on every tool call for users who disable the attribution header via `CLAUDE_CODE_ATTRIBUTION_HEADER`, and `/model` rejecting Sonnet/Opus 1M for claude.ai subscribers on a custom `ANTHROPIC_BASE_URL`
- **Fixed**: MCP OAuth with strict authorization servers by using `127.0.0.1` instead of `localhost` in the redirect URI
- **Fixed**: The Claude Code Review workflow generated by `/install-github-app` completing without posting its review on the pull request
- **Fixed**: Multi-second UI stalls after editing a file with thousands of IDE diagnostics while the IDE extension is connected
- **Fixed**: Dynamic workflows inside CPU-limited containers using the host machine's core count instead of the container's CPU limit
- **Fixed**: Conversations whose messages alone exceed the API's 32 MB request limit retrying compaction with nothing left to strip; they now fail once with a clear message
- **Improved**: Workflow fan-outs stagger same-prefix sibling agents so later agents read the cached prompt prefix instead of re-paying it (`CLAUDE_CODE_WORKFLOW_PREFIX_STAGGER_MS=0` disables)
- **Improved**: Sandbox IPv6 literals in network domain lists are bracketed (`[::1]:443`), and ambiguous spellings are enforced fail-closed and flagged by `/doctor`
- **Changed**: `/commit-push-pr` no longer auto-approves git/gh commands with dangerous flags (`--force`, `--amend`, `--no-verify`)
- **Changed**: Self-hosted runner Windows startup requires an explicit `--base-dir`; there is no default checkout directory on Windows
- **Added**: [VSCode] Session groups in the sidebar. Right-click to create, rename, or delete; Cmd/Ctrl- or Shift-click to move several sessions at once
- **Added**: [VSCode] The `/btw` side-question panel is resizable by dragging its boundary, in both side-docked and stacked layouts

### v2.1.228 (2026-08-11)

> Hardening pass on claude.ai-synced skills, a Write tool rule change for newer models, and fixes for session cleanup touching memory folders.

- **Security**: Hardened skills synced from claude.ai. They no longer shadow local commands or MCP prompts, their descriptions are sanitized and labeled, and on your machine their bodies do not run `!` commands or expand `@` files
- **Changed**: The Write tool lets newer models overwrite an existing file they have not read this session, matching the Edit tool's rules; older models still require the read first
- **Fixed**: Interactive sessions that could stop redrawing entirely, while the process kept running, after a rare internal layout error
- **Fixed**: Session cleanup deleting contents inside a project's memory folder
- **Fixed**: Remote Control `/resume` while connected leaking the resumed conversation's title or history into the connected session
- **Fixed**: `git` and Git Bash not being found on Windows when Claude Code is launched from a parent folder of the git installation
- **Fixed**: `/tui` reverting the session to an earlier model when `/model` had been changed since the last response
- **Fixed**: Cross-session messaging sometimes starting without an inbox in the first session after install or upgrade
- **Fixed**: Background plugin-cache cleanup deleting a plugin's cache when its only version is a symlinked development checkout
- **Fixed**: A settings-merge issue where a marketplace entry redefined in a higher-precedence tier could inherit another tier's custom headers; entries now merge whole
- **Improved**: Cross-session messages show the sender and body inline instead of a collapsed line, and Vertex AI credential handling fails within seconds instead of retrying for minutes
- **Removed**: The outdated note about auto mode sessions costing slightly more, from the first-use notice for Pro, Max, and Team plans

### v2.1.227 (2026-08-10)

- **Fixed**: Feature flags being evaluated without the user's subscription tier when a session started with an expired login token, which could wrongly prompt Max plan users to enable usage credits for Fable
- **Fixed**: Every Bash command failing under `claude-code-action` with `allowed_non_write_users` on GitHub-hosted runners
- **Fixed**: `/tui` bringing back a conversation that had been rewound to before its first message
- **Improved**: The slash-command menu, where blue marks only the selected row, matched characters are bolded instead of recolored, and emoji or accented names keep their glyphs
- **Improved**: Performance, with fewer event-loop stalls on file-not-found suggestions and at-mention size checks

### v2.1.226 (2026-08-08)

- **Fixed**: Bug fixes and reliability improvements

### v2.1.225 (2026-08-07)

> Gateway spend limits surface in the usage warning, and `SendMessage` can open a conversation with your Remote Control sessions on other machines.

- **Added**: Gateway spend-limit support in the usage warning. The limit-reached message names the cap, its reset time, and the operator's message (requires the gateway on 2.1.225)
- **Added**: A workspace trust prompt to `claude agents` for untrusted directories, matching the behavior of `claude`
- **Added**: `SendMessage` can start a conversation with your Remote Control sessions on other machines by name (`ListAgents` shows them as `name [ref]`), instead of only replying after they message you first
- **Fixed**: A transient 401 replacing a long-lived `CLAUDE_CODE_OAUTH_TOKEN` with a stored login's short-lived token, breaking headless sessions until restart
- **Fixed**: MCP OAuth servers on macOS intermittently failing with a burst of 401 errors, as if never authenticated, after a keychain read timed out
- **Fixed**: Auto mode counting a safety-filter refusal of its own permission check toward the consecutive-block limit; the action is still denied, but the model is told to move on
- **Fixed**: Cross-session messages staying parked without a notice or expiry in headless sessions and during startup
- **Fixed**: Conversation history breaking on Remote Control session resume after very large conversations were compacted
- **Fixed**: `claude self-hosted-runner` registering and then failing every session when `--base-dir` cannot be created or written; it now exits at startup with a clear error
- **Fixed**: Claude Code on the web sessions being misreported as stuck, re-sending a growing event backlog on every reconnect
- **Improved**: Remote Control shows photos attached from the Claude app directly to Claude, instead of reading them from disk with a separate tool call
- **Fixed**: [VSCode] Focus view folding away the latest to-do list, a pending question's context, and settled answers; thinking-only folds show "Thought for Ns"

### v2.1.224 (2026-08-07)

> Two headline features: self-hosted environments for Team and Enterprise, and cross-session messaging between Claude Code sessions across your machines.

- ⭐ **Added**: Self-hosted environments. `claude self-hosted-runner` turns your own machines or containers into a place Claude Code web, mobile, and desktop sessions can run, on Team and Enterprise plans
- ⭐ **Added**: Cross-session `SendMessage`. Claude Code sessions can message each other, on any of your machines, with `ListAgents` to discover them (macOS and Linux)
- **Added**: `archive` plugin source, for installing plugins from a zip over HTTPS without git or npm, with optional SHA-256 pinning
- **Added**: `crossSessionInbound` and `dialogExpiry` settings. Cross-session messages sent to a session running with bypassed permissions are held for your approval; messages to other sessions auto-deliver
- **Added**: Sandbox credential-masking options: `extract` and `onExtractNoMatch` for structured env values, `decode: "jwt"` with `maskClaims`, and `awsPairs`/`sigv4` for AWS SigV4 re-signing. These need `network.tlsTerminate` and are honored only from user, managed, or `--settings` settings
- **Added**: `ANTHROPIC_BEDROCK_REGION_PREFIX` for Bedrock, to prefer a specific cross-region inference profile over the `AWS_REGION`-derived one
- **Security**: Fixed long (>200 char) project paths resolving to another project's session directory under a shared sanitized prefix; session list, rename, fork, delete and `/resume` no longer cross projects
- **Security**: Fixed sandbox filesystem deny entries written with a trailing slash (`denyRead: "~/.aws/"`) being silently bypassable on Linux and macOS
- **Fixed**: `SendMessage` reporting "Message sent" when the write to a teammate's inbox had actually failed; failed deliveries are now reported as errors
- **Fixed**: Sandbox violation details never appearing in Bash tool results; Claude now sees which file or network access was denied and why
- **Fixed**: Plugin install records being silently corrupted when the same plugin is installed in multiple projects
- **Fixed**: A Remote Control session recreated after its server session expired uploading prior local conversation history into the new session
- **Improved**: Fullscreen mode keeps the full pre-compaction history in scrollback across repeated compactions, instead of only the most recent interval
- **Improved**: Remote Control shows compaction progress and the post-compaction boundary to attached web and mobile clients, propagates `/clear` resets, and replaces the 8-second toast with a persistent failure indicator
- **Removed**: The 200-subagent-per-session spawn cap. Long-running sessions no longer refuse new agents; concurrency and depth limits still apply
- **Changed**: The `/feedback` survey transcript share now also uploads the last request's model settings with your consent: the system prompt (which includes your `CLAUDE.md` instructions), tool definitions, and model parameters. Secrets are redacted as before, and these fields are dropped first if the share is too large
- **Changed**: The Bash tool description always notes that command output is displayed to the model, not reliably to the user

### v2.1.223 (2026-08-05)

> Security release closing three permission-check bypasses, plus a `/review`/`/code-review` merge and marketplace wildcard entries.

- ⭐ **Security**: Fixed a Bash permission bypass where a crafted command could hide parts of itself from permission checks
- **Security**: Fixed permission prompts so commands padded with tabs or invisible Unicode can no longer hide part of the command from the approval dialog
- **Security**: Fixed workflow scripts being able to use dynamic `import()` to run code outside the workflow sandbox
- **Security**: Fixed a permission gap where an agent definition's `bypassPermissions` mode ignored the org bypass-permissions disable policy
- **Added**: Owner wildcard entries (`"owner/*"`) to the `strictKnownMarketplaces` and `blockedMarketplaces` managed settings, for allowing or blocking all marketplace repos under a GitHub org
- **Added**: A warning when workflow agents, forked skills, slash commands, or resumed background agents' requested subagent model is restricted and the parent model runs instead
- **Added**: A `/teleport` hint in cloud sessions showing how to continue locally with `claude --teleport <session id>`
- **Fixed**: Resuming a session after a mid-session `/cd` coming back empty, and a rare hang when parsing unusual `git push` output
- **Fixed**: Gateway model discovery hiding Claude models registered under provider-prefixed IDs such as `vertex_ai/claude-*` or `bedrock/anthropic.claude-*`
- **Fixed**: `modelOverrides` keys that aren't Anthropic model IDs being treated as the session's canonical model ID; unknown keys are now ignored as documented
- **Fixed**: Managed settings: server-delivered settings no longer disable the env block of a machine-local `managed-settings.json` or MDM profile; admin env now merges per key
- **Fixed**: Sandboxed commands failing to start on Linux when `sandbox.filesystem.denyWrite` covers the working directory
- **Fixed**: Forked background agents getting stuck "already resuming" for the rest of the session when rebuilding the fork's parent prompt failed during resume
- **Fixed**: A resumed session failing every turn, or leaving the interactive app on an unresponsive error screen, when its history held a malformed diagnostics attachment
- **Changed**: `CLAUDE_CODE_DISABLE_1M_CONTEXT` now holds every Claude model with a native 1M window to 200K via auto-compaction, not just a fixed list; a startup warning appears when auto-compaction isn't holding the session to 200K
- **Changed**: Auto-compact keeps sessions on unrecognized model IDs within the assumed context window instead of letting them grow past it; set `CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1` to restore the previous behavior
- **Changed**: `/review` is now an alias of `/code-review`, which reviews the current diff or a PR (`/code-review <level> <pr#>`); use `/code-review ultra` for a deep cloud review
- **Changed**: `/code-review` with no effort level now reuses the level you typed last; type a level like `/code-review high` to change it

### v2.1.222 (2026-08-04)

> Security release fixing a worktree-isolation escape and a PreToolUse hook bypass, plus Remote Control auto-start locked to user scope and the ultraplan feature removed.

- ⭐ **Security**: Fixed worktree-isolated sessions and their subagents being able to run destructive git commands against the main checkout; isolation now applies to file edits and Bash in every session type
- **Security**: Fixed PreToolUse auto-allow hooks bypassing tool restrictions in background agent tasks (summaries, compaction, renames)
- **Fixed**: `/usage-credits` on Team and Enterprise showing "you've already sent a usage credit request" for members whose earlier request was dismissed, blocking them from sending a new one
- **Fixed**: The startup connectivity check hanging and then failing behind an HTTPS proxy; it now uses the same proxy-aware transport as API requests and times out with a clear message
- **Fixed**: "Connection closed mid-response" errors being reported on responses that had actually completed
- **Fixed**: `/usage` overattributing usage to MCP servers: a server's share now reflects only the requests that actually consumed its tool results, instead of every turn after any call to it
- **Fixed**: Sessions not linking to pull requests created after the branch was pushed, including through the GitHub REST API
- **Fixed**: Org-restricted `model: opus`-style subagent and teammate family aliases dropping to the parent model instead of stepping down to the newest org-allowed model in the family
- **Fixed**: Stream idle timeout firing on custom `ANTHROPIC_BASE_URL` gateways despite server keep-alive pings arriving on the wire
- **Fixed**: claude.ai connectors being falsely marked as needing authorization when the session token is invalid; they now show a `/login` hint instead
- **Improved**: The `/diff` view, the Remote Control workspace diff, and file-edit diffs in Claude Code on the web sessions to use raw git blob content, ignoring workspace-configured diff drivers and textconv
- **Changed**: Remote Control auto-start so repo-local settings (`.claude/settings.json` or `.claude/settings.local.json`) can no longer turn it on (they can still turn it off); enable it at user scope via `/config`
- **Removed**: The ultraplan feature

### v2.1.221 (2026-08-03)

> Security release with two permission-check bypass fixes (zsh, PowerShell), plus VSCode Focus view, sandbox credential masking, and a large MCP/session reliability sweep.

- ⭐ **Security**: Fixed a Bash tool permission-check bypass where zsh could execute hidden commands in `[[ ]]` regex conditionals; affected commands now prompt for permission
- **Security**: Fixed PowerShell permission checks mishandling paths containing quote characters on Windows; such paths now prompt for approval
- **Added**: [VSCode] Focus view (`Ctrl+Alt+F` or "Claude Code: Toggle Focus view"), a chat-menu toggle that hides tool activity behind an expandable per-turn summary with a live running-tool indicator
- **Added**: `mode: "mask"` for sandbox credential files on Linux and WSL: sandboxed commands read a sentinel copy (the whole file, or just the spans captured by an `extract` regex) while the sandbox proxy substitutes the real value on egress; macOS falls back to `deny`
- **Added**: Warnings to `claude plugin validate` when a marketplace or plugin name would be rejected by Claude Desktop's managed marketplace sync
- **Added**: A `prompt-audit` subcommand to the `claude-api` skill, for auditing prompts and tool descriptions for patterns written for older models
- **Fixed**: The thinking toggle having no effect for the rest of a session that started with thinking off; disabling an MCP server mid-connect no longer silently reverts
- **Fixed**: MCP servers from `--mcp-config` not connecting before the first turn in print mode (`-p`), which made the model emit tool calls as literal text
- **Fixed**: @-mentioned files being silently dropped when pressing Esc to retract a prompt and resubmitting it
- **Fixed**: A crash when preparing API requests for SDK MCP tools named after built-in object properties such as `constructor`
- **Fixed**: WebSearch failing with a 400 error at effort `xhigh`/`max` when thinking is disabled, and sandboxed large uploads failing with TLS errors through the sandbox proxy
- **Fixed**: Team and Enterprise spend-limit messages incorrectly blaming the org's monthly limit instead of your individual spend limit
- **Fixed**: Bedrock authentication with AWS SSO named profiles failing in desktop-managed sessions on Windows machines that set a stray `HOME` environment variable
- **Fixed**: `CLAUDE_CODE_RESUME_INTERRUPTED_TURN=0` not disabling interrupted-turn auto-resume; falsy values are now honored
- **Fixed**: A rare wake-from-sleep race where two Claude Code processes could both refresh the same MCP connector or WIF OAuth token at once, forcing re-authentication
- **Fixed**: Renaming a session from Claude Code Desktop or claude.ai not updating the CLI's session name; session names from every rename surface are now sanitized
- **Fixed**: Plugin- and org-delivered skills named after terminal-only built-ins (e.g. `/help`, `/feedback`) being un-invocable in non-interactive sessions, and the "Plugins changed" notification lingering after plugins reloaded instead of clearing
- **Fixed**: Vim mode, where the yank register now survives dialogs, history search, and the transcript view; undoing back to an empty prompt now arms the "press ← again" confirm before returning to the agent view
- **Improved**: Tool search on Google Vertex AI re-enabled for Claude 4.5-generation and newer models
- **Improved**: Auto mode permission checks for parallel tool calls are now cache-efficient, with reduced prompt-cache costs, and switching modes while a check is pending reliably prompts instead of applying the stale result
- **Improved**: Stats panel counts cache tokens in its token totals, with a breakdown by input, output, cache read, and cache write
- **Improved**: `/ultrareview` error messages when a repo shares no history with its base: a checkout with no branches is refused up front with advice to create one
- **Improved**: Windows startup reads process creation times via a native kernel32 call instead of spawning PowerShell, so endpoint security tools that gate `powershell.exe` no longer prompt
- **Changed**: Background sessions commit and push to preserve work, open a draft PR only when the task calls for one, follow your CLAUDE.md git instructions, and always end by reporting where the work lives
- **Changed**: `/plugin install` refreshes a stale marketplace catalog and retries before reporting a plugin not found; plugins installed from `/plugin` activate immediately when safe instead of always requiring `/reload-plugins`
- **Changed**: Plugins accept `"."` as a `skills` path, and the root-level `SKILL.md` validation error now suggests using the plugin root
- **Changed**: `/status` shows the session kind: `interactive`, or a background job that is `attached` or `unattended`
- **Changed**: Sessions forked with `/fork` create a new worktree of their own instead of working in the original session's checkout
- **Changed**: Claude in Chrome closes the browser tabs it opens once it no longer needs them; fast mode reports on the stream when usage credits run out mid-session instead of failing silently
- **Removed**: The repeated "Permission mode changed while the auto-mode classifier call was queued" notice from approval prompts

### v2.1.220 (2026-07-24)

- **Fixed**: Bug fixes and reliability improvements

### v2.1.219 (2026-07-24)

> Model release. Claude Opus 5 takes over as the default Opus model, and the subagent nesting limit lifted two releases ago comes back at depth 3.

- ⭐ **Added**: Claude Opus 5 (`claude-opus-5`), now the default Opus model, with 1M context and fast mode at $10/$50 per Mtok
- **Added**: `sandbox.network.strictAllowlist` to deny non-allowlisted hosts for sandboxed commands without prompting
- **Added**: The `DirectoryAdded` hook, firing after `/add-dir` or the SDK `register_repo_root` control request registers a new working directory mid-session
- **Added**: `mcp_server_errors` to the headless stream-json init event, listing `--mcp-config` entries skipped by config validation; terminal runs print a startup warning
- **Added**: The `workflowSizeGuideline` settings key, so the advisory Dynamic workflow size guideline can be set from any settings file (the `/config` row hides while one is set)
- **Added**: Nested subagent forwarding in stream-json, so subagents spawned at depth 2 and deeper appear when `--forward-subagent-text` is set, keyed by their spawning Agent `tool_use` id
- **Added**: The current default workflow size to the running-workflow status line, with a pointer to `/config`
- **Fixed**: `claude -p` text output dropping the answer already produced when a turn died on a mid-stream API error
- **Fixed**: The `/model` picker showing the merged Opus row as plain "Opus" instead of "Opus (1M context)", and the Fable model row showing "Requires usage credits" for plans that include it
- **Fixed**: Copy-on-select inside GNU screen printing base64 into the terminal instead of copying the selection
- **Fixed**: Remote Control clients keeping a stale fast-mode status after a model switch, reconnect, or failed org check
- **Fixed**: `CLAUDE_CODE_GIT_BASH_PATH` on Windows exiting or being used as bash when the path isn't a bash/sh binary; it is now ignored with a warning
- **Fixed**: Vim mode where pressing ← on an empty prompt returned to the agent view only from INSERT, not NORMAL mode
- **Fixed**: Screen-reader mode rewriting the entire input line on every keystroke instead of echoing only the typed character
- **Added**: HTTP status and error text to `claude mcp list` and `/mcp` when a server fails to connect, plus a warning for MCP config values with hidden leading or trailing whitespace
- **Changed**: Subagents spawn nested subagents up to depth 3 by default (was 1 since 2.1.217); set `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=1` to disable nesting
- **Changed**: Dynamic workflows default to a medium size guideline (aim for fewer than 15 agents); pick another size or unrestricted with Dynamic workflow size in `/config`
- **Changed**: Managed MCP allowlist/denylist `${VAR}` entries resolve from the startup environment and managed-settings env instead of settings-file env
- **Changed**: The `/model` picker highlights only the newest model's name, so the highlight marks the new release
- **Removed**: Opus 4.7 from fast mode; `/fast` now applies to Opus 5 and Opus 4.8
- **Changed**: The claude-api skill defaults to Claude Opus 5, with a migration path from Opus 4.8

### v2.1.218 (2026-07-22)

> Large bug-fix release, plus a change in how `/code-review` runs and a workspace-trust requirement for agent frontmatter hooks.

- **Changed**: `/code-review` runs as a background subagent, so review work no longer fills the conversation and stacked slash commands stay its review target
- **Security**: Agent frontmatter hooks now require the agent file's own folder to have accepted workspace trust, so hooks no longer run from untrusted folders
- **Fixed**: Windows paths with `\u`-prefixed segments (like `C:\Users\unicorn`) being corrupted into CJK characters in tool inputs, which made those files inaccessible
- **Fixed**: The left arrow key discarding the conversation with no undo; presses right after editing now ask to confirm, and Esc in the agent view returns to the conversation it backgrounded
- **Fixed**: Multi-line paste collapsing into one line with `j` in place of newlines in terminals that encode pasted newlines as Ctrl+J
- **Fixed**: `/context` reporting stale pre-compact token usage after compacting from the message picker
- **Fixed**: `/ultrareview` failing on descriptive arguments like "review my auth changes"; they now run a review of the current branch with the text applied as a note to the findings
- **Fixed**: `/code-review ultra` silently running a local review in non-interactive sessions instead of launching the cloud review
- **Fixed**: Gateway spend metering to price Bedrock application-inference-profile ARNs and other config-mapped upstream model IDs at the configured model's rates
- **Fixed**: Spurious "[Request interrupted by user]" messages after interrupted tool calls, and an unpaired `tool_use` block left in the transcript when a tool aborted mid-response
- **Fixed**: Crashes (maximum call stack exceeded) when a deeply nested watched directory tree was deleted or moved, and when rendering deeply nested UI trees
- **Fixed**: A retry loop re-sending identical doomed requests after a context-overflow error with a large thinking budget; `Ctrl+B` backgrounding now applies the same background-shell caps as other paths
- **Fixed**: Fork-session lineage being lost after compaction in headless and SDK sessions, and a resumed session failing every turn or crashing on resume when its history held a malformed delta attachment
- **Fixed**: The Bedrock setup wizard failing profile verification for assume-role profiles in partitioned AWS regions and on proxy-only networks
- **Fixed**: The "N MCP servers need authentication" startup notice over-counting claude.ai connectors that aren't connected in claude.ai
- **Fixed**: Prompt history entries being dropped or duplicated when history writes raced or failed
- **Fixed**: Remote sessions continuing to send heartbeats after their worker was replaced, leaving long-lived desktop and IDE processes retrying a rejected request every few seconds forever
- **Added**: Screen-reader announcements of deleted text for word and line deletions (`Option+Delete`, `Ctrl+W`, `Cmd+Backspace`, `Ctrl+U`, `Ctrl+K`) in `--ax-screen-reader` mode
- **Added**: An announcement when fast mode changes as a result of switching models via `/config model=<x>` or Remote Control
- **Changed**: Auto mode adjudicates the dangerous-rm, background-`&`, and suspicious-Windows-path checks instead of opening permission dialogs, and plan mode with auto no longer prompts for Bash commands the static analyzer can't prove read-only
- **Changed**: `/deep-research` starts only when invoked manually; Claude no longer launches it on its own
- **Changed**: Skills with `context: fork` run in the background by default; opt out per skill with `background: false`
- **Changed**: Agent markdown files reject agent names containing `:`, which is reserved for plugin namespacing
- **Changed**: Server-managed settings so benign feature and cost toggles no longer trigger the settings-approval prompt
- **Added**: `yes`/`no`/`on`/`off`/`1`/`0` (case-insensitive) as accepted values for skill and plugin frontmatter booleans, alongside `true`/`false`

### v2.1.217 (2026-07-21)

> Subagent fan-out gets budget guardrails: a concurrency cap, nesting off by default, and `--max-budget-usd` finally halting background agents.

- **Added**: A cap on concurrently-running subagents (default 20, override with `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`) so one message can't fan out unbounded background agents
- **Changed**: Subagents no longer spawn nested subagents by default; set `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` to allow deeper nesting (restored to depth 3 in v2.1.219)
- **Fixed**: `--max-budget-usd` not stopping background subagents; once the cap is reached, new spawns are denied and running background agents are halted
- **Added**: Emoji shortcode autocomplete in the prompt input (type `:heart:` to insert ❤️, or `:hea` for suggestions), disabled with the `emojiCompletionEnabled` setting
- **Added**: Warnings when transcript writes are failing (disk full, for instance) or when session saving is off due to an inherited environment variable, instead of losing transcripts silently
- **Fixed**: A memory leak where truncated MCP tool outputs kept the full untruncated result in memory for the rest of the session
- **Security**: Background session isolation not canonicalizing symlinked working directories, which could let sessions escape their workspace folder
- **Fixed**: Windows auto-update failures that could leave `claude.exe` missing; failed updates now restore the preserved executable automatically
- **Fixed**: Auto-compact never triggering for Claude Opus 4.8 on Bedrock, and `/compact` failing once over the limit
- **Fixed**: Corporate mTLS, TLS-verify, OAuth scope, and proxy settings being ignored in Claude Desktop sessions
- **Fixed**: Managed settings that set `OTEL_EXPORTER_OTLP_ENDPOINT` not governing all signals; lower-scope signal-specific overrides no longer redirect telemetry away from the managed endpoint
- **Fixed**: `--resume`/`--continue` and `/resume` failing with a TypeError when a transcript has a malformed attachment entry
- **Fixed**: Remote Control sessions not showing a pending permission prompt or dialog to viewers that connected after it appeared
- **Fixed**: Background shells sometimes becoming impossible to stop after a session is sent to the background (`/background` or `←`) or when the session exits on a heavily loaded machine, most visible on Windows
- **Fixed**: A `CLAUDE.md` or `SKILL.md` `paths` frontmatter value with many brace groups OOM-killing or stalling the CLI at startup; brace expansion is now budget-bounded
- **Fixed**: Screen reader mode's startup announcement being cut off by the first prompt render, and the thinking status row re-rendering every few seconds
- **Improved**: Footer PR badge links are clickable hyperlinks even when terminal support can't be detected (over ssh or tmux); set `FORCE_HYPERLINK=0` to opt out
- **Changed**: The login-expiry warning appears 3 days before expiry instead of 5, and the frontend-design plugin suggestion tip is capped at 3 lifetime impressions

### v2.1.216 (2026-07-20)

- **Added**: `sandbox.filesystem.disabled` to skip filesystem isolation while keeping network egress control
- **Fixed**: A slowdown in long sessions where message normalization cost grew quadratically with the number of turns, causing multi-second stalls and slow resumes
- **Fixed**: Auto mode denying commands with "HTTP 401" classifier errors after the OAuth token expired or rotated mid-session
- **Fixed**: AskUserQuestion telling Claude to continue even when the answer asked it to wait or explain first; free-text answers now get neutral wording
- **Fixed**: Claude Code on the web re-asking the same question and dropping the answer after the session sat idle for a few minutes

### v2.1.215 (2026-07-19)

- **Changed**: Claude no longer runs the `/verify` and `/code-review` skills on its own; invoke them with `/verify` or `/code-review` when you want them

### v2.1.214 (2026-07-18)

> Security-heavy release. Eight separate Bash permission-check holes closed, plus a large sweep across background sessions, the PowerShell tool on Windows, and OpenTelemetry instrumentation.

- ⭐ **Security**: Fixed single-segment `dir/**` allow rules like `Edit(src/**)` auto-approving writes to nested `src/` directories anywhere in the tree instead of only `<cwd>/src`
- **Security**: Fixed a permission-check bypass affecting commands run in Windows PowerShell 5.1 sessions
- **Security**: Bash permission checks now fail closed on file-descriptor redirect forms that bash parses differently than the permission analyzer
- **Security**: Commands over 10,000 characters now always prompt instead of running automatically
- **Security**: zsh variable subscripts and modifiers in `[[ ]]` comparisons are no longer treated as inert text, so those commands prompt for approval
- **Security**: Certain `help` and `man` commands that could run unsafe options, command substitutions, or backslash paths are no longer auto-approved
- **Security**: Fixed permission prompts on remote sessions that could proceed before the local confirmation dialog
- **Added**: The EndConversation tool, letting Claude end sessions with highly abusive users or jailbreak attempts, as on claude.ai since 2025 ([research post](https://www.anthropic.com/research/end-subset-conversations))
- **Added**: A periodic progress heartbeat for long-running tool calls that previously went silent
- **Added**: `message.uuid`, `client_request_id`, and `tool_source` attributes to OpenTelemetry log events for message-level correlation and tool provenance
- **Added**: `CLAUDE_CODE_OTEL_CONTENT_MAX_LENGTH` to configure the 60 KB truncation limit on OpenTelemetry content attributes
- **Added**: Reasoning effort in the `subagentStatusLine` payload, so custom agent rows can render model and effort
- **Added**: An ISO `modified` timestamp to memory file frontmatter
- **Fixed**: Background sessions parked with `←` or `/background` and left idle keeping the daemon and a worker process alive indefinitely, completed sessions being impossible to remove via `claude rm`, and a displaced daemon deleting its successor's control socket on shutdown
- **Fixed**: PowerShell tool commands hanging until timeout when a child process waited on standard input, Python scripts crashing with UnicodeDecodeError or UnicodeEncodeError, and `>`/`>>` writing UTF-16LE files that other tools couldn't read (Windows)
- **Fixed**: Hooks with exit code 2 not blocking as documented when the hook's stdout JSON fails schema validation
- **Fixed**: Session cost and token telemetry double-counting on streams that emit multiple cumulative `message_delta` frames
- **Fixed**: Plugins enabled via the `--settings` CLI flag not loading (regression since v2.1.181)
- **Fixed**: Streaming turns failing with "Socket is closed" behind corporate proxies on Windows, and stream-json output truncating at exit for slow-reading SDK consumers
- **Fixed**: Unbounded memory growth when `--settings` points at a device file or multi-GB file; oversized (>2 MiB) settings files now fail at startup with a clear error
- **Fixed**: `/ultrareview` refusing to run in repos with no merge base, and scheduled tasks refusing their own configured prompt as untrusted input
- **Changed**: Single-segment `dir/**` hook `if:` conditions match only `<cwd>/dir`; write `**/dir/**` for any-depth matching (`deny`/`ask` permission rules keep their any-depth match)
- **Changed**: `file` commands using `-m`/`--magic-file` or `-f`/`--files-from` require permission instead of being auto-allowed as read-only
- **Changed**: `docker` commands (including the Podman `docker` shim) carrying daemon-redirect flags (`--url`, `--connection`, `--identity`, Podman remote mode) now prompt for permission
- **Changed**: SessionStart hooks report source `"fork"` when a session begins as a fork instead of `"resume"`

### v2.1.212 (2026-07-16)

> Runaway-loop guardrails plus two security fixes: WebSearch and subagent spawns get session budgets, slow MCP calls auto-background, and `/fork` becomes a real conversation copy.

- ⭐ **Changed**: `/fork` now copies your conversation into a new background session (its own row in `claude agents`) while you keep working; the in-session subagent it used to launch is now `/subtask`
- **Added**: A session-wide WebSearch cap (default 200, `CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION`) and a per-session subagent-spawn cap (default 200, `CLAUDE_CODE_MAX_SUBAGENTS_PER_SESSION`) to stop runaway loops; `/clear` resets the budget
- **Added**: `claude auto-mode reset` restores the default auto-mode configuration, with a confirmation prompt (`--yes` to skip)
- **Improved**: MCP tool calls running longer than 2 minutes move to the background automatically so the session stays usable (`CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS`)
- **Improved**: `/resume` in the agent view opens a picker of past sessions (including deleted ones) and resumes your pick as a background session
- **Security**: Fixed plan mode auto-running file-modifying Bash commands (e.g. `touch`, `rm`) without a permission prompt or SDK `canUseTool` callback
- **Security**: Fixed worktree creation following a repository-committed symlink at `.claude/worktrees`, which could create files outside the repository
- **Deprecated**: The Task tool's `mode` parameter (now ignored); subagents inherit the parent session's permission mode by default

### v2.1.211 (2026-07-15)

- **Added**: `--forward-subagent-text` flag and `CLAUDE_CODE_FORWARD_SUBAGENT_TEXT` environment variable to include subagent text and thinking in stream-json output
- **Security**: Permission previews relayed to chat channels now neutralize bidirectional-override, zero-width, and look-alike quote characters, so tool inputs cannot visually alter the approval message
- **Security**: Auto mode no longer overrides a PreToolUse hook's `ask` decision for unsandboxed Bash; a hook `ask` now floors the decision at a prompt
- **Fixed**: Subagents spawned with an explicit model override reverting to the parent's model when resumed or sent a follow-up message
- **Fixed**: Nested `.claude/rules/*.md` files loading even when setting sources exclude project settings
- **Fixed**: Parallel Claude Code sessions all logging out simultaneously after wake-from-sleep when many sessions share one credential store
- **Fixed**: Plugin MCP servers not reconnecting after an idle web session woke, leaving MCP calls failing until the next message

### v2.1.210 (2026-07-14)

> Broad maintenance release: 30+ fixes across the agent view, background sessions, worktree isolation, and plugin handling, plus two security hardenings.

- **New**: A live elapsed-time counter on the collapsed tool summary line, so long-running tool calls visibly tick instead of looking stuck
- **New**: The agents footer hint shows how many background agents are waiting on your input, with brief color emphasis when the count changes
- **Security**: The Agent tool is hardened against indirect prompt injection via content a subagent read
- **Security**: Fixed `isolation: 'worktree'` subagents being able to run git-mutating commands against the main repo checkout instead of their own worktree
- **Security**: Fixed the `ultracode` keyword opt-in firing on non-human-originated input such as webhook payloads and relayed PR comments
- **Deprecated**: `Write(path)`, `NotebookEdit(path)`, and `Glob(path)` permission rules now trigger a startup warning; use `Edit(path)` or `Read(path)` instead
- **Improved**: Auto mode's permission classifier defaults to Sonnet 5 for external sessions, validated on the session's first request and pinned for the session
- **Improved**: The Bash/PowerShell timeout message now lets the model distinguish a hang from an explicit background request
- **Improved**: Screen reader mode announces permission mode changes aloud when cycling with Shift+Tab
- **Fixed**: `claude attach` failing with "job not found" or "agent is still starting" during session transitions; attach now waits for the daemon to settle
- **Fixed**: A hook callback timeout being misreported to the model as a user rejection, which made unattended sessions stop and wait
- **Fixed**: Claude assuming a `cd` took effect after its command was moved to the background; the tool result now states the working directory is unchanged
- **Fixed**: Plugin-provided MCP servers being torn down when MCP servers are re-synced mid-session
- **Fixed**: Plan approvals without edits being labeled "(edited by user)" and overwriting the plan file with a stale snapshot
- **Fixed**: Unmatched `$1`/`$2` positional placeholders in skills and commands being silently stripped; they are now preserved verbatim
- **Fixed**: `claude agents --effort ultracode` not reaching dispatched sessions; the value was silently dropped
- **Fixed**: Killed background sessions leaving a permanent `git worktree lock` behind; the periodic sweep now releases locks whose owning process is gone
- **Fixed**: Paste markers leaking into external editors opened from Claude Code, appearing as stray È/É characters around pasted text
- **Fixed**: Grep content mode claiming "No matches found" when paginating past the end of results
- **Fixed**: Late-appearing `.claude/*` symlinks not being reconciled into the sandbox deny-write list
- **Changed**: Fable temporarily shows as unavailable in the advisor picker while a server-side issue is fixed

### v2.1.209 (2026-07-14)

- **Fixed**: `/model` and other dialogs being blocked in `claude agents` background sessions (reverts an overly broad guard from 2.1.208)

### v2.1.208 (2026-07-13)

- ⭐ **New**: Screen reader mode, an opt-in plain-text rendering for screen reader users. Run `claude --ax-screen-reader`, set `CLAUDE_AX_SCREEN_READER=1`, or add `"axScreenReader": true` to settings
- **New**: `vimInsertModeRemaps` setting, mapping two-key insert-mode sequences like `jj` to Escape in vim mode
- **New**: `CLAUDE_CODE_PROCESS_WRAPPER`, so the agent view and background service honor a corporate launcher by running every Claude Code self-spawn through a required wrapper executable
- **New**: Mouse-click support for multi-select menus and "Other" input rows in fullscreen mode
- **Fixed**: The context window and auto-compact indicator briefly resetting to 200k after the CLI auto-updates, causing a false "100% context used" when resuming long-context sessions
- **Fixed**: Very large markdown tables stalling rendering or using excessive memory; tables over 200 rows now show the first 200 with a "… N more rows" notice
- **Fixed**: Fast mode staying off after switching back to a model that supports it; it now restores automatically when enabled in settings
- **Fixed**: Replies typed to a background agent being lost when delivery fails; the text is saved and delivered when the session restarts
- **Fixed**: Background-session attach failing permanently ("Couldn't start the background daemon") after an update replaced the binary a running `claude agents` process was launched from
- **Fixed**: Supervised and background sessions crashing when a server closed an HTTP/2 connection with a GOAWAY while requests were in flight
- **Fixed**: Truncated stream-json/JSON output and missing result message when piping large responses from `claude -p`
- **Fixed**: `CLAUDE_CODE_MAX_OUTPUT_TOKENS` and similar env vars silently using the mantissa of scientific-notation values (`1e6` became `1`)
- **Fixed**: The Edit tool failing on files modified after reading when the target text still matches uniquely
- **Fixed**: Read reporting empty files as "shorter than offset", Grep silently returning "No files found" for invalid regex, Grep count mode under-reporting paginated totals, and Glob crashing on null bytes in the pattern or path
- **Fixed**: `apiKeyHelper` script failures being hidden behind a generic 401 after ~10 silent retries; the script's own error now shows within 3 attempts
- **Fixed**: Bedrock streaming failing with a misleading "Truncated event message received" when a gateway transforms the response; the error now names the content-type and points at the proxy
- **Fixed**: `/release-notes` adding viewed notes to the model's context ("Show all" previously injected the entire changelog into every subsequent request)
- **Fixed**: The Agent tool launching with no tools when a subagent's `tools` list resolves to nothing; it now returns a clear error naming the unrecognized entries
- **Fixed**: The workflow save dialog showing `~/.claude/workflows/` instead of the `CLAUDE_CONFIG_DIR` location for user-scope saves
- **Fixed**: Headless stream-json sessions hanging permanently on a `control_request` with a non-string `set_model` payload

### v2.1.207 (2026-07-11)

- ⭐ **Changed**: Bedrock, Vertex AI, and Claude Platform on AWS now default to Claude Opus 4.8
- **Fixed**: Terminal freezing and keystrokes lagging while streaming very long lists, tables, paragraphs, or code blocks
- **Added**: Auto mode now available without the `CLAUDE_CODE_ENABLE_AUTO_MODE` opt-in on Bedrock, Vertex AI, and Foundry (disable via `disableAutoMode`)
- **Security**: Remote managed settings from a non-interactive run (`claude -p`, the SDK) were being recorded as consented without ever showing the consent dialog, now fixed
- **Breaking (plugins)**: `${user_config.*}` in shell-form plugin hook/monitor/headersHelper commands is now rejected (shell-injection fix); use exec form or `$CLAUDE_PLUGIN_OPTION_<KEY>`
- **Breaking (plugins)**: Plugin option values (`pluginConfigs`) are no longer read from project-level `.claude/settings.json`; only user, `--settings`, and managed settings are honored

### v2.1.206 (2026-07-09)

- **Added**: A `/doctor` check that proposes trimming checked-in `CLAUDE.md` files by cutting content Claude can derive from the codebase
- **Added**: `/cd` directory path suggestions, matching `/add-dir` behavior
- **Changed**: `/commit-push-pr` now auto-allows `git push` to the repo's configured push remote (`remote.pushDefault`, or the sole remote), not just `origin`
- **Changed**: Background agents now upgrade in the background right after an update, instead of a slow stale-session upgrade on attach
- **Improved**: `/code-review` findings quality on claude-opus-4-8 across all effort levels
- **Changed**: `EnterWorktree` asks for confirmation before entering a git worktree outside `.claude/worktrees/`

### v2.1.205 (2026-07-08)

- ⭐ **Changed**: `/doctor` is now a full setup checkup that can diagnose and fix issues (`/checkup` is its alias)
- **Improved**: Agent view rows show a colored state word and a classifier-written headline instead of raw tool call text; blocked-session peeks open with the exact ask
- **Security**: Auto mode now blocks tampering with session transcript files, and asks before running `rm -rf` on a variable it can't resolve from context
- **Fixed**: `--json-schema` silently producing unstructured output when the schema was invalid, and schemas using the `format` keyword being rejected
- **Changed**: Background task notifications now state that no human input has occurred, preventing fabricated in-transcript approvals from being acted on

### v2.1.204 (2026-07-08)

- **Fixed**: Hook events not streaming during SessionStart hooks in headless sessions, which could cause remote workers to be idle-reaped mid-hook

### v2.1.203 (2026-07-07)

> Background-agent daemon hardening: macOS open/switch stalls, stale session tokens, crash-looping on deleted directories, and a silent auto-upgrade failure that killed every running session.

- **New**: A warning when your login is about to expire, so you can re-authenticate before background sessions are interrupted
- **New**: A grey ⏸ badge in the footer when in manual permission mode, making the active mode always visible
- **New**: The session's additional working directories are now sent to MCP `roots/list`, with `notifications/roots/list_changed` on changes
- **Fixed**: Opening or switching background agent sessions on macOS stalling 15-20 seconds due to a false low-memory detection (regression in 2.1.196)
- **Fixed**: Background sessions becoming permanently unresponsive to attach, replies, and stop when the daemon's session token went stale (they now recover automatically)
- **Fixed**: Returning to `claude agents` silently stopping running subagents and re-running the prompt from scratch, so their work now carries over
- **Fixed**: A memory and per-turn CPU regression where the context-usage indicator re-analyzed the entire transcript after every turn
- **Fixed**: Background agents inheriting a stale `PATH` from the daemon instead of the dispatching shell (missing tools on Windows)
- **Fixed**: Background and agent-view sessions dropping a shell-exported `ANTHROPIC_BASE_URL`, sending API keys to the default endpoint and failing with 401
- **Fixed**: Bash failing with "argument list too long" in repos with many git worktrees
- **Fixed**: Worktree-isolated subagents sometimes running shell commands in the parent checkout instead of their own worktree
- **Fixed**: A background daemon auto-upgrade failure silently killing all running background sessions
- **Fixed**: `TaskStop` and `TaskOutput` failing to find background agents spawned by another agent (errors now list running agents by id and description)
- **Improved**: Subagent behavior, agents are now less likely to re-delegate their entire task to another subagent
- **Improved**: Binary size reduced by ~7 MB and startup memory by ~7 MB by loading a large bundled dependency lazily instead of inlining it
- **Changed**: Left arrow no longer closes the background tasks, diff, and workflow detail views (press Esc instead)

### v2.1.202 (2026-07-06)

- **New**: A "Dynamic workflow size" setting in `/config` for controlling how large Claude generally makes dynamic workflows (small/medium/large agent counts), an advisory guideline, not an enforced cap
- **New**: `workflow.run_id` and `workflow.name` OpenTelemetry attributes on telemetry emitted by workflow-spawned agents, so a workflow run's activity can be reconstructed from OTel data
- **Fixed**: `/rename` on background sessions being reverted when the job restarts, which broke addressing the session by its new name
- **Fixed**: Commands sent from Remote Control (mobile/web) into an interactive session failing with "Unknown command"
- **Fixed**: Images and files sent from the Remote Control mobile or web app without a caption being silently dropped
- **Fixed**: Resuming a session by name, or opening the resume picker, taking minutes and using a large amount of memory in repositories with many git worktrees
- **Changed**: `/review <pr>` reverted to a fast single-pass review; use `/code-review <level> <pr#>` for the multi-agent review at a chosen effort level

### v2.1.201 (2026-07-03)

- **Fixed**: Claude Sonnet 5 sessions no longer use the mid-conversation system role for harness reminders

### v2.1.200 (2026-07-03)

> Permission mode terminology cleanup: "default" is now called "Manual" everywhere in the UI, and `AskUserQuestion` dialogs stop auto-continuing unless you opt in.

- **Changed**: `AskUserQuestion` dialogs no longer auto-continue by default; opt into an idle timeout via `/config`
- **Changed**: The "default" permission mode is now labeled "Manual" across the CLI, `--help`, VS Code, and JetBrains; `--permission-mode manual` and `"defaultMode": "manual"` are accepted alongside `default`
- **Fixed**: Background sessions silently stopping mid-turn after sleep/wake or when reopening a stalled session
- **Fixed**: Background agents never starting again after a crash left a stale `daemon.lock` whose PID the OS reused
- **Fixed**: Subagents cut off by a rate limit before producing any text output returning an empty result instead of failing cleanly
- **Fixed**: Project-scoped plugins not loading correctly from git worktrees of the same repository
- **Improved**: Screen-reader output, decorative glyphs hidden, transcript symbols read as short labels, nested tables read as `Header: value.` lines

### v2.1.199 (2026-07-02)

> Retry hardening across the board: transient 429s retried automatically for subscribers, streaming partials preserved on mid-stream errors, and subagents now return partial work instead of failing silently.

- **New**: Stacked slash-skill invocations like `/skill-a /skill-b do XYZ` now load all leading skills (up to 5), not just the first
- **New**: Transient server rate-limit errors (429s unrelated to your usage limit) are now retried automatically with backoff for subscribers instead of failing the turn
- **New**: `CLAUDE_CODE_RETRY_WATCHDOG` now raises the default retry count for non-capacity transient errors to 300 and lifts the cap of 15 on `CLAUDE_CODE_MAX_RETRIES`
- **Fixed**: Streaming responses being discarded when the API emits a mid-stream overloaded/server error after partial output; the partial is now kept with an incomplete-response notice
- **Fixed**: Subagents cut off by a rate limit or server error silently failing instead of returning their partial work to the parent
- **Fixed**: Subagents reporting API errors (e.g. usage limit reached) as successful results; the error is now reported to the parent agent
- **Fixed**: SSL certificate errors (TLS-inspecting proxies, missing `NODE_EXTRA_CA_CERTS`, expired certs) burning retries before showing actionable guidance; they now fail immediately with the fix hint
- **Fixed**: The background-agent daemon on Linux killing itself and every running agent every ~50 seconds after an unclean shutdown left a corrupted worker record
- **Fixed**: Background agents failing to cold-start over SSH on macOS with "Could not switch to audit session" (regression in 2.1.196)
- **Fixed**: `claude stop` being silently undone when it raced a background-agent respawn; the respawn now honors the stop
- **Fixed**: `SendMessage` silently misrouting when a re-spawned agent reuses a previous agent's name; the tool now detects the mismatch and asks the caller to retarget
- **Fixed**: `SessionStart`, `Setup`, and `SubagentStart` hooks silently hiding stderr when exiting with code 2; the error is now shown in the transcript
- **Fixed**: Resetting a corrupted config file from the startup recovery dialog destroying it unrecoverably; it now backs up the file first
- **Fixed**: Plan mode not prompting for state-changing browser tool calls; read-only `browser_batch` calls are now correctly auto-allowed
- **Improved**: Idle subagents no longer vanish from the agent panel while others are still working; surplus idle agents collapse into an expandable summary row

---

### v2.1.198 (2026-07-01)

> ⭐ Subagents now run in the background by default, and Claude in Chrome is generally available.

- **New**: ⭐ Subagents now run in the background by default, so Claude keeps working while they run and is notified when they finish (previously a gradual rollout)
- **New**: ⭐ Claude in Chrome is now generally available
- **New**: Background agent notifications in `claude agents`: sessions that need input or finish now fire the `Notification` hook (`agent_needs_input` / `agent_completed`)
- **New**: Background agents launched from `claude agents` now commit, push, and open a draft PR when they finish code work in a worktree, instead of stopping to ask
- **New**: `/dataviz` skill for chart and dashboard design guidance with a runnable color-palette validator
- **New**: Gateway: Claude Platform on AWS (anthropicAws) added as an upstream provider; model-not-found responses now advance the failover chain
- **Improved**: The built-in Explore agent now inherits the main session's model (capped at Opus) instead of running on Haiku
- **Improved**: Subagents and context compaction now inherit the session's extended thinking configuration, improving output quality on delegated tasks
- **Improved**: Subagents now treat messages from the agent that launched them as normal task direction; an agent's message is still never treated as the user's approval
- **Fixed**: Brief network drops mid-response aborting the turn; transient errors like ECONNRESET now retry with backoff instead of failing
- **Fixed**: Agent teams: a teammate that dies on an API error now reports "failed" to the lead, and messaging a stuck teammate wakes it to retry immediately
- **Fixed**: Background tasks in web, desktop, and VS Code task panels getting stuck on "Running" after they finish or after resuming a session
- **Fixed**: `.claude/rules/` conditional rules not loading when the target file is reached via a symlinked path
- **Fixed**: Plan mode not auto-allowing read-only tool calls when a session starts in plan mode
- **Removed**: The `/agents` wizard; ask Claude to create or manage subagents, or edit `.claude/agents/` directly

---

### v2.1.197 (2026-06-30)

> ⭐ Introducing Claude Sonnet 5: the new default model in Claude Code, with a native 1M-token context window and promotional pricing of $2/$10 per Mtok through August 31.

- **New**: Claude Sonnet 5 is now the default model, with a native 1M-token context window and promotional pricing of $2/$10 per Mtok through August 31

---

### v2.1.196 (2026-06-29)

> Org default models in `/model`, clickable file attachments, security fix for self-approved `.mcp.json` servers, streaming idle watchdog on by default.

- **New**: Organization default models, set by admins in the org console; shows as "Org default" (or "Role default") in `/model` when you haven't picked one yourself
- **New**: Readable default names for sessions at start, making them easier to identify and message
- **New**: Clickable file attachments in chat (Cmd/Ctrl-click reveals the file in Finder/Explorer)
- **Security**: `claude mcp list`/`get` no longer spawn `.mcp.json` servers that a repo self-approved via a committed `.claude/settings.json`; untrusted workspaces show `⏸ Pending approval`
- **Fixed**: Waking a background job permanently deleting its conversation and re-running the original prompt when the transcript probe misread a real transcript; the file is now set aside, never deleted
- **Fixed**: Rate-limit warning flickering off and rate-limit telemetry being over-counted when multiple parallel requests hit a usage limit at once
- **Fixed**: Duplicate recap lines after a background session's turn when a schema-rejected StructuredOutput attempt retried
- **Fixed**: PowerShell `git diff`/`git grep`, `egrep`/`fgrep`, and quoted search patterns containing `|` being reported as failures when they exit 1, matching Bash behavior
- **Fixed**: Multiple `claude agents` side panel issues: keyboard focus stuck when opening an agent, background jobs losing their subagent types on every open, sessions showing incorrect status while actively running
- **Fixed**: `claude agents --dangerously-skip-permissions` silently falling back to auto mode instead of showing the bypass disclaimer
- **Fixed**: Mid-turn crash recovery for Remote sessions, so sessions interrupted by a server restart now auto-resume on the next worker
- **Fixed**: Sessions moved with `/cd` reappearing in the old directory's resume list after a non-graceful exit when the old path contained special characters
- **Fixed**: `claude plugin validate` skipping local plugins whose source is "." and stopping after the first error class
- **Fixed**: Esc Esc at an idle prompt not opening the rewind menu (regression); use Ctrl+C or Ctrl+X Ctrl+K to stop background agents
- **Fixed**: MCP OAuth requesting the authorization server's full `scopes_supported` catalog when no scope is specified, causing `invalid_scope` failures on GitLab self-hosted and other enterprise IdPs
- **Fixed**: `/context` showing 0 tokens for all tool groups on Bedrock
- **Fixed**: `/deep-research` misreporting verifier failures as "all claims refuted" instead of `unverified`
- **Fixed**: Plugin dependency version pins not being honored when the marketplace was added as a local folder path backed by a git repo
- **Fixed**: Voice dictation swallowing spaces and spuriously starting a recording during very fast typing when voice mode is enabled
- **Improved**: Background session reliability, so long-running commands and workflows now survive the session's process being stopped, restarted, or updated, including on Windows where background shells are handed off instead of being killed
- **Improved**: Background agents killed by a daemon restart are automatically resumed from where they left off the next time the agents view opens
- **Improved**: `/code-review` workflow merged five cleanup finders into one, cutting token usage by roughly 25%
- **Improved**: Reduced per-frame rendering work in the terminal UI by skipping no-op subtree walks during streaming
- **Changed**: The streaming idle watchdog is now on by default for all providers, aborting and retrying when a response stream produces no events for 5 minutes (set `CLAUDE_ENABLE_STREAM_WATCHDOG=0` to disable)
- **Changed**: Remote Control is now disabled when `ANTHROPIC_BASE_URL` points at a non-Anthropic host, matching the existing behavior under `CLAUDE_CODE_USE_BEDROCK`/`_VERTEX`/`_FOUNDRY`
- **Changed**: Opening the agents view from a foreground session now requires a single `←` press instead of two, matching background sessions

---

### v2.1.195 (2026-06-26)

> Bug fixes: hook exact-match for hyphenated names, voice dictation, background agent daemons, plugin name mismatch; Remote provisioning checklist.

- **Fixed**: Hook matchers with hyphenated identifiers (e.g. `code-reviewer`, `mcp__brave-search`) accidentally substring-matching; they now exact-match. Use `mcp__brave-search__.*` to match all tools from a hyphenated MCP server
- **Fixed**: Voice dictation on macOS capturing silence in long sessions after default input device changes; auto-submit never firing for languages without spaces (Japanese, Chinese, Thai)
- **Fixed**: Linux voice mode now distinguishes "no microphone" from "SoX not installed" when SoX is present
- **Fixed**: External plugins enabled only by project `.claude/settings.json` not requiring install consent on every loader path
- **Fixed**: `/plugin` Enable/Disable not working when a plugin's `plugin.json` `name` differs from its marketplace entry name
- **Fixed**: Background jobs disappearing from `claude agents` or losing data when written by a newer Claude Code version; daemon socket failures blocking restarts
- **Fixed**: Reopening a crashed background task showing blank screen for up to 5 seconds instead of its restart
- **Added**: `CLAUDE_CODE_DISABLE_MOUSE_CLICKS` to disable mouse click/drag/hover in fullscreen mode while keeping wheel scroll
- **Improved**: Remote session startup shows a provisioning checklist while the container starts
- **Improved**: `claude agents` completed list fills available vertical space; short terminals compact the header so live sessions stay visible

---

### v2.1.193 (2026-06-25)

> ⭐ New `claude_code.assistant_response` OTel event (review if you log prompts); `autoMode.classifyAllShell`; live path autocomplete in bash mode.

- **New**: `claude_code.assistant_response` OpenTelemetry log event carries model response text; redacted unless `OTEL_LOG_ASSISTANT_RESPONSES=1`; deployments already logging prompt content start receiving response content on upgrade (set `OTEL_LOG_ASSISTANT_RESPONSES=0` to keep prompts-only)
- **New**: `autoMode.classifyAllShell` setting routes all Bash/PowerShell commands through the auto-mode classifier (not just arbitrary-code-execution patterns)
- **New**: Auto-mode denial reasons added to the transcript, the denial toast, and `/permissions` recent denials
- **New**: Live file path autocomplete in bash mode (`!`) commands
- **New**: Startup notice when MCP servers need authentication, pointing to `/mcp`
- **New**: Automatic memory-pressure reaping for idle background shell commands (disable: `CLAUDE_CODE_DISABLE_BG_SHELL_PRESSURE_REAP=1`)
- **Improved**: Background agents: launch result no longer instructs Claude to "end your response"; Claude keeps working on other tasks while the agent runs
- **Improved**: MCP `headersHelper` auth: the helper re-runs and reconnects automatically when a tool call returns 401/403
- **Improved**: Plugin auto-rename: marketplace `renames` maps are followed automatically, updating settings to the new name
- **Improved**: `/add-dir` message when the directory is already a working directory
- **Fixed**: `/model` and other client-data-gated UI showing stale/empty state immediately after `/login`; backgrounding spuriously cancelling; pinned background agents re-prompted after auto-update; phantom "general-purpose (resumed)" subagent re-running main conversation; agent panel hiding sibling agents when viewing a subagent

---

### v2.1.191 (2026-06-24)

> ⭐ `/rewind` now works after `/clear`; ~37% CPU reduction during streaming; MCP reliability improvements; 20+ bug fixes.

- **New**: `/rewind` can now resume a conversation from before `/clear` was run
- **Improved**: CPU usage during streaming reduced by ~37% by coalescing text updates to 100ms intervals instead of per-token
- **Improved**: Sandbox network permission dialog: hosts allowed with "Yes" are remembered for the rest of the session (no re-prompting per connection)
- **Improved**: MCP server capability discovery (`tools/list`, `prompts/list`, `resources/list`) retries transient network errors with short backoff
- **Improved**: MCP OAuth: discovery and token requests retry once after transient errors; headless environments skip the browser popup and go straight to paste-the-URL prompt
- **Improved**: MCP error messages: HTTP 404 errors now show the URL and point to your MCP config
- **Improved**: Vim mode prompt-history search (NORMAL `/`) hints how to reach slash commands
- **Fixed**: Background agents resurrecting after being stopped from the tasks panel; stopping is now permanent
- **Fixed**: Scroll position jumping to the bottom while reading earlier output during a streaming response
- **Fixed**: `/voice` showing a generic "not available" message when disabled by org policy, with a proper explanation of the restriction
- **Fixed**: Welcome splash art overflowing the default 80×24 macOS Terminal window; `/login` URL truncated in Windows Terminal wrap; Cmd+click links in fullscreen Ghostty over ssh/tmux
- **Fixed**: Hooks with comma-separated matchers (e.g. `"Bash,PowerShell"`) silently never firing
- **Fixed**: `/permissions` Recently-denied tab: approving a denial now persists on close
- **Fixed**: `claude agents` sending builtin slash commands like `/usage` to background sessions as prompt text; job rows showing full filesystem paths for pasted images instead of `[Image #N]`
- **Fixed**: Managed settings: `forceRemoteSettingsRefresh` now takes effect via MDM/file policy with `Cache-Control: no-cache` on fetch

---

### v2.1.190 (2026-06-24)

> Bug fixes and reliability improvements.

---

### v2.1.187 (2026-06-23)

> ⭐ `sandbox.credentials` blocks credential files from sandboxed commands; org model restrictions in all model selection surfaces; MCP 5-minute hang fixed; 15+ bug fixes.

- **New**: `sandbox.credentials` setting: when enabled, blocks sandboxed commands from reading credential files (`.aws/credentials`, `.ssh/`, etc.) and secret environment variables
- **New**: Org-configured model restrictions enforced in the model picker, `--model`, `/model`, and `ANTHROPIC_MODEL`; shows "restricted by your organization's settings" when a restricted model is selected
- **Fixed**: Remote MCP tool calls hanging with no response for 5 minutes now abort with an error; override with `CLAUDE_CODE_MCP_TOOL_IDLE_TIMEOUT`
- **Fixed**: `--resume` failing with "No conversation found" when the original `-p` run produced no model turns
- **Fixed**: `--json-schema` and workflow `agent({schema})` structured output: model can no longer re-call `StructuredOutput` indefinitely after a successful call; follow-up turns now reliably return structured output
- **Fixed**: Remote sessions (Remote Control) taking ~2.7s longer to start after CA system-trust install
- **Fixed**: Pasted Korean/CJK text turning into mojibake in terminals delivering paste as per-byte extended-key events
- **Fixed**: Background jobs in the agents view stuck in "working" indefinitely when the agent ended a turn without structured output
- **Fixed**: Channel connections dropping after navigating to agents view and back, and after `/bg`, `/tui`, or `/update`
- **Fixed**: Agent stop notifications wording improved to "finished"/"stopped"; subagent depth tracking restored on resume; leaked agent worktree registrations cleaned up automatically
- **Fixed**: `claude --help` not listing `--bg`/`--background`; Esc/Ctrl-C/Ctrl-D not working while `/share` is uploading
- **Improved**: `/install-github-app`: GitHub Actions workflow setup is now optional; install just the app and skip the workflow/secret steps
- **Improved**: `/btw` with ←/→ arrow navigation through earlier answers; `/plugin` surfaces recently-unused plugins for cleanup

---

### v2.1.186 (2026-06-23)

> ⭐ `claude mcp login/logout` for CLI-based MCP auth; `!` bash commands now auto-trigger Claude; background subagents surface permission prompts instead of auto-denying; 25+ bug fixes.

- **New**: `claude mcp login <name>` and `claude mcp logout <name>` authenticate MCP servers directly from the CLI without opening the interactive `/mcp` menu; `--no-browser` flag supports stdin redirect for SSH sessions
- **New**: `!` bash commands now trigger Claude to respond to the output automatically; set `"respondToBashCommands": false` in settings.json to keep the previous context-only behavior
- **New**: Status filtering (press `f`) in the `/workflows` agent detail view; "Skills" section added to `/plugin` Installed tab
- **New**: `teammateMode: "iterm2"` setting with warning when auto mode cannot find the `it2` CLI; "Claude Platform on AWS - refresh credentials" option added to `/login`
- **Changed**: Background subagents now surface permission prompts in the main session instead of auto-denying; the dialog shows which agent is asking, and Esc denies just that tool
- **Changed**: `/review <pr>` now uses the same review engine as `/code-review medium`
- **Changed**: `CLAUDE_CODE_MAX_RETRIES` capped at 15; use `CLAUDE_CODE_RETRY_WATCHDOG` for unattended sessions
- **Fixed**: `Agent(type)` deny rules and `Agent(x,y)` allowed-types restrictions not being enforced for named subagent spawns
- **Fixed**: Streaming requests failing with "Content block not found" or JSON parse errors after machine wake from sleep
- **Fixed**: Workflow `agent({schema})` subagents looping forever on repeated schema validation failures instead of aborting after 5 attempts
- **Fixed**: Background session recaps being duplicated; background task previews flashing raw tool names before agent plan loaded
- **Fixed**: Esc and Ctrl+C not responding while background agents are still running after the main turn ends; 15+ additional UI bug fixes

---

### v2.1.185 (2026-06-22)

> Stream-stall hint UX improvement: clearer message and longer delay before triggering.

- **Improved**: Stream-stall hint now reads "Waiting for API response · will retry in …" instead of "No response from API · Retrying in …", and triggers after 20s of silence instead of 10s

---

### v2.1.183 (2026-06-19)

> ⭐ Auto mode safety improvements block destructive git/terraform commands unless explicitly requested; model deprecation warnings; `attribution.sessionUrl` setting; 10+ bug fixes.

- **New**: Auto mode now blocks destructive git commands (`reset --hard`, `checkout -- .`, `clean -fd`, `stash drop`) when you didn't ask to discard local work; `git commit --amend` is blocked when the commit wasn't made by the agent this session; `terraform destroy`/`pulumi destroy`/`cdk destroy` are blocked unless you asked for the specific stack
- **New**: Warning added when the requested model is deprecated or auto-updated to a newer model, shown on stderr in print mode (`-p`) and now covering models set in agent frontmatter
- **New**: `attribution.sessionUrl` setting omits the claude.ai session link from commits and PRs in web and Remote Control sessions
- **New**: `/config --help` lists all available shorthand keys for `/config key=value`
- **Changed**: `/config` toggle: Enter and Space both change the selected setting; Esc now saves and closes instead of reverting
- **Changed**: Startup "setup issues" line removed from under the logo; run `/doctor` or use `--debug` to surface configuration issues
- **Fixed**: `thinking.disabled.display: Extra inputs are not permitted` 400 errors on subagent spawns and session-title generation for affected configurations
- **Fixed**: WebSearch returning empty results in subagents
- **Fixed**: Terminal cursor stranded above the prompt after navigating history in vim mode with native cursor enabled
- **Fixed**: Fullscreen TUI corruption (statusline mid-screen, duplicated spinner rows, merged text) in Windows Terminal under heavy nested-subagent load
- **Fixed**: Turns silently completing with no visible output when the model returned only a thinking block; Claude now re-prompts once
- **Fixed**: User-level skills appearing multiple times in slash-command autocomplete when multiple plugins are enabled
- **Fixed**: MCP servers requiring authentication exposing auth-stub tools to the model in headless/SDK mode
- **Fixed**: tmux teammate panes failing to launch when the shell has slow rc-file initialization; keystrokes typed during agent spawn no longer leak into the new pane
- **Fixed**: Background tasks started by a teammate being killed when the teammate finishes a turn
- **Fixed**: Scheduled task and webhook trigger deliveries treated as keyboard input; they now classify as task notifications and can no longer approve a pending action or set the session title in auto mode
- **Fixed**: Focus mode showing "Ran N PostToolUse hooks" timing lines under each response

---

### v2.1.181 (2026-06-18)

> ⭐ `/config key=value` inline setting syntax, improved streaming + subagent panel, 30+ bug fixes.

- **New**: `/config key=value` syntax sets any setting inline from the prompt (e.g. `/config thinking=false`), works in interactive, `-p`, and Remote Control
- **New**: `sandbox.allowAppleEvents` opt-in lets sandboxed commands send Apple Events on macOS; `CLAUDE_CLIENT_PRESENCE_FILE` suppresses mobile push notifications while at the machine
- **Improved**: Streaming: long paragraphs now appear line-by-line instead of waiting for the first line break
- **Improved**: Subagent panel: idle agents auto-hide after 30s, list caps at 5 rows with scroll hints, keyboard hints now show in the footer
- **Improved**: Auto-retry: API connection drops mid-thinking now automatically retry instead of showing "Connection closed while thinking"
- **Changed**: Fullscreen mode URL opening now requires Cmd+click (macOS) / Ctrl+click, matching native terminal behavior
- **Fixed**: Prompt caching not reading on custom `ANTHROPIC_BASE_URL` and Foundry due to per-request attestation token changing every turn
- **Fixed**: Write/Edit producing 0-byte or truncated files on network drives and cloud-synced folders
- **Fixed**: Startup regression (~120ms per launch in fresh environments, introduced in 2.1.169); startup no longer blocks up to 15 seconds on degraded networks
- **Fixed**: macOS TUI freezing at session start (Ctrl+C unresponsive) when Spotlight is busy reindexing
- **Fixed**: `open`, `osascript`, and browser-based auth flows failing with error -600 on macOS (added Apple Events entitlement)
- **Fixed**: Foreground subagents spawning unbounded nested chains; they now respect the same 5-level depth limit as background subagents
- **Fixed**: `/recap` and conversation forks using the previous model immediately after a model switch
- **Fixed**: 20+ additional fixes: long-running idle session history loss, AWS credential refresh loop, `claude mcp get/list` showing wrong status, `/remote-control` stale "connecting…" line, `/stats` timezone off-by-one, `AskUserQuestion` word-wrap and multi-select free-text, tab-indented code preview indentation

---

### v2.1.179 (2026-06-17)

> Bug fixes: mid-stream connection drops, WSL2 mouse-wheel scrolling, sandbox glob performance, feedback survey, welcome banner.

- **Fixed**: Mid-stream connection drops now preserve partial responses instead of showing a raw error; the spinner no longer gets stuck at "running tool"
- **Fixed**: Mouse-wheel scrolling in WSL2 under Windows Terminal and VS Code (regression introduced in 2.1.172)
- **Fixed**: Sandbox `denyRead`/`allowRead` glob over a large directory tree making the Bash tool description enormous and the session unusable on Linux
- **Fixed**: Feedback survey capturing a single-digit reply as a session rating immediately after a turn completes
- **Fixed**: Welcome screen stacking multiple promotional banners; at most one promo now shows per session
- **Fixed**: Ctrl+O not showing the subagent's transcript when viewing a subagent
- **Fixed**: Clicking the prompt input not returning focus from the subagent/footer panel
- **Fixed**: Remote session background tasks appearing stuck as "still running" between turns
- **Improved**: Plugin loading performance in remote sessions

---

### v2.1.178 (2026-06-17)

> ⭐ `Tool(param:value)` permission syntax, nested `.claude/` directory improvements, auto mode subagent pre-classification, 10+ bug fixes.

- **New**: `Tool(param:value)` syntax for permission rules to match a tool's input parameters (with `*` wildcard), e.g. `Agent(model:opus)` to block Opus subagents
- **New**: Skills in nested `.claude/skills` directories now load when working on files there; on a name clash, the nested skill appears as `<dir>:<name>` so both stay available
- **New**: Nested `.claude/` directories: the agent, workflow, and output-style closest to the working directory wins on name collision; project-scope workflow saves now target the closest existing `.claude/workflows/`
- **Improved**: Auto mode: subagent spawns are now evaluated by the classifier before launch, closing a gap where a subagent could request a blocked action without review
- **Improved**: `/doctor` with consistent flat tree layout across all sections, clearer section status icons, and highlighted command names
- **Improved**: Skill listing truncation warning now shows how many skill descriptions are affected
- **Changed**: Workflow prompt keyword uses a purple shimmer highlight and triggers only on explicit phrases like "run a workflow" or "workflow:", not on any mention of the word
- **Improved**: Remote Control error messages: connection failures now show a persistent red "/rc failed" indicator in the footer; "not yet enabled" error explains whether it's a gate, check failure, stale entitlement, or org policy
- **Changed**: `/bug` now requires a description before submitting; no longer uses model-refusal text as the GitHub issue title
- **Fixed**: Crash (out-of-memory) when the CLI inherits a stale websocket/OAuth file-descriptor environment variable from a parent process
- **Fixed**: Claude in Chrome silently failing to connect when the OAuth token belongs to a different account than Claude Code
- **Fixed**: Nested `.claude/skills` with directory-qualified names blocked by permission prompts in non-interactive runs
- **Fixed**: Subagent transcript view now shows tool results and live progress; messages sent while it finishes are no longer dropped; backgrounding a running subagent (ctrl+b) no longer restarts it from scratch
- **Fixed**: `claude agents` workers failing with `401 Invalid bearer token` when started from a shell with a custom API gateway via `ANTHROPIC_BASE_URL` and `ANTHROPIC_AUTH_TOKEN`
- **Fixed**: Compaction not honoring `--fallback-model`: compaction now falls back to the configured fallback model chain on overload or model-availability errors
- **Fixed**: Model requests continuing to fail with auth errors after credentials were refreshed outside the session (stale cached request configuration)
- **Fixed**: Background sessions created with `/bg` or `←←` after a turn finished showing "Working" forever in the agents list
- **Fixed**: Linux sandbox failing to start when `.claude/skills` or `.claude/hooks` is a symlink
- **Fixed**: `CLAUDE_CODE_PLUGIN_KEEP_MARKETPLACE_ON_FAILURE=1` preventing fresh marketplace installs from cloning
- **Fixed**: MCP server-level specs (`mcp__server`, `mcp__server__*`, `mcp__*`) in subagent `disallowedTools` being silently ignored
- **Fixed**: Vim mode undo: `u` now steps through NORMAL/VISUAL-mode commands one at a time instead of merging quick-succession commands into a single undo step
- **Fixed**: Statusline links with custom URI schemes (e.g. `vscode://`) not opening when clicked in `claude agents`
- **Fixed**: [VSCode] Pressing Esc to dismiss a CJK IME candidate window canceling the running Claude task

---

### v2.1.176 (2026-06-15)

> ⭐ Session titles in conversation language, `footerLinksRegexes` setting, Bedrock credential caching improvement, 15+ bug fixes.

- **New**: Session titles are now generated in the language of your conversation; set the `language` setting to pin a specific language
- **New**: `footerLinksRegexes` setting for regex-matched link badges in the footer row, configurable via user or managed settings
- **Improved**: Bedrock credential caching: credentials from `awsCredentialExport` are now cached until their `Expiration` instead of a fixed 1 hour
- **Fixed**: `availableModels` enforcement: alias model picks can no longer be redirected to a blocked model via `ANTHROPIC_DEFAULT_*_MODEL` env vars; `/fast` now refuses to toggle when it would switch to a blocked model
- **Fixed**: Auto mode failing on Fable 5 for organizations without Opus 4.8 enabled (the classifier now falls back to the best available Opus model)
- **Fixed**: Hook `if` conditions for Read/Edit/Write tool paths: patterns like `Edit(src/**)`, `Read(~/.ssh/**)`, and `Read(.env)` now match correctly
- **Fixed**: Linux sandbox failing to start when `.claude/settings.json` is a symlink with an absolute target
- **Fixed**: `/copy` and mouse-selection copy not reaching the system clipboard inside tmux over SSH; tmux paste buffer not loading on versions older than 3.2
- **Fixed**: Remote Control connecting from web/mobile silently switching the session's model
- **Fixed**: Remote Control disconnect notifications showing a bare numeric code instead of a human-readable reason; connection failures adding a duplicate line to the transcript
- **Fixed**: Remote Control sessions not disconnecting when signing in to a different account
- **Fixed**: `/cd` and worktree moves leaving the session reporting the previous directory's git branch
- **Fixed**: `claude agents`: pressing back in one window no longer detaches other windows attached to the same session
- **Fixed**: Backgrounded sessions showing "Working" forever when `/bg` mid-turn had nothing left to continue
- **Fixed**: Background agent search by PR URL for PRs opened during scheduled wakeups or while a job was blocked
- **Fixed**: Agents view input showing no text cursor on Windows
- **Fixed**: `claude --bg -cn <name>` not seeding the session name
- **Fixed**: Background sessions to neutralize Windows network paths in persisted state before respawn
- **Fixed**: Background-session respawn rejecting malformed resume IDs from corrupted state files
- **Fixed**: Windows background-service daemon not starting when `~/.claude/daemon` has the ReadOnly attribute set
- **Fixed**: Cloud sessions failing with "Could not resolve authentication method" when idle for too long before being claimed
- **Improved**: Background sessions now show clearer guidance when a window left open across an auto-update can't submit a reply; `claude daemon status` explains version-skew behavior

---

### v2.1.175 (2026-06-15)

> ⭐ `enforceAvailableModels` managed setting for enterprise model control.

- **New**: `enforceAvailableModels` managed setting: when enabled, the `availableModels` allowlist also constrains the Default model (a Default that would resolve to a disallowed model now falls back to the first allowed model), and user or project settings can no longer widen a managed `availableModels` list

---

### v2.1.174 (2026-06-15)

> `wheelScrollAccelerationEnabled` setting, improved `/model` picker, VS Code usage attribution, 8+ bug fixes.

- **New**: `wheelScrollAccelerationEnabled` setting to disable mouse-wheel scroll acceleration in fullscreen mode
- **Fixed**: `/model` picker hiding the model family that Default resolves to. Opus now appears as its own row on Max/Team Premium/Enterprise plans, Sonnet on Pro/Team plans, and Opus on pay-as-you-go API accounts
- **Fixed**: `/model` picker showing a hardcoded Sonnet version label when `ANTHROPIC_DEFAULT_SONNET_MODEL` pins a different Sonnet
- **Fixed**: "Fable 5 is now consuming usage credits" banner incorrectly showing for enterprise accounts with usage-based billing
- **Fixed**: Bedrock GovCloud regions (`us-gov-*`) deriving the wrong inference profile prefix (`global` instead of `us-gov`), causing 400 errors on derived model IDs
- **Fixed**: Background sessions inheriting another session's `ANTHROPIC_*` provider env (gateway URL, custom headers, `/model` aliases) from the shell that started the background daemon
- **Fixed**: 1-2 second pause when exiting Claude Code shortly after a shell command was interrupted or killed on macOS and Linux
- **Fixed**: Git commit co-author attribution showing an incorrect model name for some models
- **Fixed**: `/advisor` dialog pre-selecting a saved advisor model that is blocked by the `availableModels` allowlist
- **Fixed**: Skill hot-reload re-sending the entire skill listing when a single skill changed (only changed skills are now re-announced)
- **Fixed**: Workflow tool `agent()` subagents missing per-agent attribution headers
- **Fixed**: Pre-warmed background workers failing with "Could not resolve authentication method" when claimed after sitting idle
- **New [VSCode]**: Usage attribution in the Account & usage dialog (`/usage`) showing cache misses, long context, subagents, and per-skill/agent/plugin/MCP breakdowns over the last 24h or 7d

---

### v2.1.173 (2026-06-11)

> Bug fixes: Fable 5 `[1m]` suffix normalization, Windows sandbox warning fix.

- **Fixed**: Fable 5 model names with a `[1m]` suffix not being normalized (Fable 5 includes 1M context by default, suffix now stripped automatically)
- **Fixed**: Spurious "sandbox dependencies missing" startup warning on Windows when sandbox was enabled in settings

---

### v2.1.172 (2026-06-11)

> ⭐ Sub-agents can spawn sub-agents (5 levels deep), Bedrock region auto-detection, plugin search bar, 20+ bug fixes.

- **New**: Sub-agents can now spawn their own sub-agents up to 5 levels deep
- **New**: Amazon Bedrock now reads the AWS region from `~/.aws` config files when `AWS_REGION` isn't set, matching AWS SDK precedence; `/status` shows where the region came from
- **New**: Added a search bar when browsing a marketplace's plugins in `/plugin`
- **New**: Added `model` attribute to the `claude_code.lines_of_code.count` OTEL metric
- **Fixed**: Sessions using 1M context without usage credits getting permanently stuck; the session now automatically compacts back under the standard context limit
- **Fixed**: Repeating "an image in the conversation could not be processed and was removed" error when the conversation contained multiple images
- **Fixed**: Agents view keeping a session under "Working" with a busy spinner for up to 30 seconds after the worker replied
- **Fixed**: Background agents potentially reading another directory's project settings when dispatched onto a pre-warmed worker
- **Fixed**: Background-session attach failing with EAUTH for sessions started on an older version after the daemon auto-updated
- **Fixed**: A background sub-agent staying stuck as "active" in the agent panel after a nested agent it spawned was stopped
- **Fixed**: `/model` suggestions rendering with a misleading slash prefix and showing models disabled for your org
- **Fixed**: `availableModels` restrictions not being applied to subagent model overrides, the agent dispatch model picker, and the advisor model
- **Fixed**: `availableModels` allowlists hiding the `/model` picker's Opus and Sonnet 1M rows when entries use version-specific IDs like `claude-opus-4-8`
- **Fixed**: `/model` picker on Bedrock offering models the provider doesn't serve: selecting one silently switched the session model and lit the selection marker on multiple rows
- **Fixed**: Model IDs getting a doubled 1M-context suffix (e.g. `[1M][1m]`) when `ANTHROPIC_DEFAULT_OPUS_MODEL` already includes one
- **Fixed**: `opusplan` model setting not shipping with 1M context in plan mode for entitled users; the `opusplan[1m]` workaround now also correctly switches to Opus in plan mode
- **Fixed**: `WebFetch(domain:*.example.com)` wildcard domain rules never matching subdomains; file permission rules with mid-pattern wildcards (e.g. `Read(secrets-*/config.json)`) rejected at startup
- **Fixed**: Up-arrow prompt history showing the main agent's prompts while a subagent's chat tab is open
- **Fixed**: Memory recall not finding mounted team memory stores (`CLAUDE_MEMORY_STORES`) in remote sessions
- **Fixed**: Workflow validation rejecting scripts whose prompt strings or comments mention `Date.now()`/`Math.random()`
- **Fixed**: Mouse tracking on Windows consoles that don't fully support it
- **Fixed**: `/plugin` marketplace list losing its cursor after backing out of a long list; Esc from the plugin browser returning to the wrong tab
- **Improved**: Performance in long conversations (removed redundant message normalization, fewer full message-history transforms)
- **Improved**: Reduced idle CPU usage: `/goal` status chip no longer re-renders the terminal at 5 Hz while idle
- **Improved**: Claude in Chrome browser tools now load in a single batched call instead of one per tool
- **Improved**: Non-interactive Usage Policy refusal message suggests starting a new session or changing the model
- **Improved**: `/code-review` keeps the `ultra` option visible when not signed in to claude.ai, with an explanation
- **Improved**: Remote Control footer indicator shortened to "/rc active", hidden on narrow terminals
- **Improved**: Stopped promoting `/loop` in remote sessions, where pending loops don't keep the container alive
- **Fixed [VSCode]**: PowerShell tool calls rendered as raw JSON instead of a proper command display; ANSI escape codes stripped from displayed shell output

---

### v2.1.170 (2026-06-09)

> ⭐ Claude Fable 5 (Mythos-class model) access, transcript fix for VS Code terminal sessions.

- **New**: Claude Fable 5 is now available: a Mythos-class model exceeding the capabilities of any previously generally available Anthropic model. See [announcement](https://www.anthropic.com/news/claude-fable-5-mythos-5).
- **Fixed**: Sessions launched from the VS Code integrated terminal (or any shell that inherited Claude Code environment variables) were not saving transcripts and not appearing in `--resume`

---

### v2.1.169 (2026-06-09)

> ⭐ `--safe-mode` flag, `/cd` command, `disableBundledSkills` setting, 15+ bug fixes.

- **New**: `--safe-mode` flag (and `CLAUDE_CODE_SAFE_MODE` env var): starts Claude Code with all customizations disabled (CLAUDE.md, plugins, skills, hooks, MCP servers) for troubleshooting
- **New**: `/cd` command: move a session to a new working directory without breaking the prompt cache mid-session
- **New**: `disableBundledSkills` setting and `CLAUDE_CODE_DISABLE_BUNDLED_SKILLS` env var to hide built-in skills, workflows, and slash commands from the model
- **Fixed**: Arrow keys jumping to command history past wrapped rows of a long input line; they now move through each visual row first
- **Fixed**: Enterprise managed MCP policies (`allowedMcpServers`/`deniedMcpServers`) not enforced on reconnect, IDE-typed configs, `--mcp-config` servers during first session after install, or before remote settings loaded
- **Fixed**: ~30-50ms UI stall at the start of each turn for macOS users logged in with claude.ai credentials
- **Fixed**: `claude -p` slow or hanging on Windows while waiting for slash-command/skill scan (regression since 2.1.161)
- **Fixed**: Remote Control getting stuck on "reconnecting" after OAuth token refresh during session resume
- **Fixed**: Git Credential Manager "Connect to GitHub" popup on Windows at startup
- **Fixed**: Footer hints (e.g. "esc to interrupt") not showing for users with a custom statusline
- **Fixed**: `claude agents --json` omitting blocked and just-dispatched background sessions; added `--all` to include completed sessions plus new `id` and `state` fields
- **Fixed**: Background agents ignoring project-level `env` values (e.g. `ANTHROPIC_MODEL`) when dispatched onto a pre-warmed worker
- **Improved**: `TaskCreate` reliability: malformed inputs are repaired automatically; validation errors for unloaded tools include the schema
- **Improved**: Reduced CPU usage while responses stream and during spinner animations
- **Improved**: `/workflows` now opens immediately even while a turn is in progress

---

### v2.1.168 (2026-06-06)

> Bug fixes and reliability improvements.

---

### v2.1.167 (2026-06-06)

> Bug fixes and reliability improvements.

---

### v2.1.166 (2026-06-06)

> `fallbackModel` setting, deny rule glob patterns, thinking disable on default-thinking models, hardened `SendMessage`, 15+ bug fixes.

- **New**: `fallbackModel` setting: configure up to 3 fallback models tried in order when the primary model is overloaded or unavailable; `--fallback-model` also works in interactive sessions
- **New**: Glob pattern support in deny rule tool-name position (`"*"` denies all tools); allow rules reject non-MCP globs; unknown tool names in deny rules warn at startup
- **Security**: Hardened cross-session messaging: messages relayed via `SendMessage` no longer carry user authority; receivers refuse relayed permission requests and auto mode blocks them
- **Changed**: `MAX_THINKING_TOKENS=0`, `--thinking disabled`, and per-model thinking toggle now disable thinking on models that think by default via the Claude API (3P providers unchanged)
- **Changed**: Claude Code retries a turn once on the fallback model when the API rejects unexpected non-retryable errors; auth, rate-limit, request-size, and transport errors still surface immediately
- **Changed**: `claude update` now announces the target version before downloading
- **New**: `claude agents`: typing a URL into the list filters to the session whose first prompt contained it
- **Fixed**: Background sessions becoming stuck when a backend disruption occurred during worker registration at startup
- **Fixed**: JetBrains IDE terminal flickering (IntelliJ, PyCharm, WebStorm) on 2026.1+, synchronized output enabled
- **Fixed**: Shift+non-ASCII characters (e.g. Shift+ä → Ä) dropped in terminals using the Kitty keyboard protocol (WezTerm, Ghostty, kitty)
- **Fixed**: PowerShell command validation hanging on Windows when a killed process's children held output pipes
- **Fixed**: Orphaned `claude --bg-pty-host` processes spinning at 100% CPU on macOS after daemon death
- **Fixed**: Managed settings with an invalid entry silently disabling remaining valid policies
- **Fixed**: `allowedMcpServers`/`deniedMcpServers` predicates not matching with `${VAR}` references
- **Fixed**: Background agent sessions in git worktrees crash-looping with "No conversation found" when reopened
- **Fixed**: Duplicated thinking text in the Ctrl+O transcript view while streaming

---

### v2.1.165 (2026-06-05)

> Bug fixes and reliability improvements.

---

### v2.1.163 (2026-06-04)

> `requiredMinimumVersion`/`requiredMaximumVersion` managed settings, `/plugin list`, Stop hook `additionalContext`, 10+ bug fixes.

- **New**: `requiredMinimumVersion` and `requiredMaximumVersion` managed settings: Claude Code refuses to start if its version is outside the allowed range and directs the user to an approved version
- **New**: `/plugin list` command to list installed plugins, with `--enabled`/`--disabled` filters
- **New**: Added "c to copy" shortcut to `/btw`, copies the raw markdown answer to the clipboard
- **Changed**: Stop and SubagentStop hooks can now return `hookSpecificOutput.additionalContext` to give Claude feedback and keep the turn going without being labeled a hook error
- **Changed**: Skills: added `\$` escape syntax to include a literal `$` before a digit in command bodies
- **Changed**: stdio MCP servers now receive the same `CLAUDE_CODE_SESSION_ID` as hooks/Bash on `--resume`
- **Fixed**: `claude -p` hanging forever after its final result when a backgrounded command never exits; background shells stopped ~5s after result once stdin closes
- **Fixed**: `claude -p` failing with "ANTHROPIC_API_KEY required" on Bedrock/Vertex/Foundry when `CI=true` and no Anthropic API key is set
- **Fixed**: Bash commands failing under bazel and EDR-protected Go workflows: `$TMPDIR` was overridden to `/tmp/claude-{uid}` for all commands, not just sandboxed ones (regression since 2.1.154)
- **Fixed**: Bash commands failing on Windows with "EEXIST: file already exists" on the session-env directory when inside OneDrive or with read-only attribute
- **Fixed**: Org-managed permission rules not applying when managed settings fetch completed during startup on a fresh config directory
- **Fixed**: Background sessions losing running background tasks when reattached after a Claude Code update
- **Fixed**: Terminal misalignment and multi-second hang when exiting the agent view with Esc
- **Fixed**: Hook `if: "Bash(...)"` conditions firing on every Bash command containing `$()` or `$VAR`

---

### v2.1.162 (2026-06-03)

> Quieter startup, agents `waitingFor`, slash-command fill-in, Windsurf renamed to Devin Desktop, 25+ bug fixes.

- **New**: `claude agents --json` now includes `waitingFor` showing what a waiting session is blocked on (e.g. permission prompt)
- **New**: `--tools`: explicitly listing `Grep`/`Glob` now provides the dedicated search tools on native builds with embedded search
- **New**: `/effort` now confirms when your chosen level will persist as the default for new sessions
- **Changed**: Clicking a slash command in the autocomplete menu fills it into the prompt instead of running it immediately; press Enter to run
- **Changed**: Remote Control now shows as a persistent footer pill (with a link to the session) instead of a startup message
- **Changed**: Renamed Windsurf to Devin Desktop in `/ide`, `/terminal-setup`, and `/scroll-speed`, following the editor's rebrand
- **Fixed**: Silent startup hang when config directory is read-only; Claude Code now starts with in-memory config and surfaces errors
- **Fixed**: `WebFetch` permission rules not applied to built-in preapproved domains; explicit `deny`/`ask`/`allow` rules now take precedence
- **Fixed**: Windows permission rules never matching backslash-spelled paths (`~\`, `\\server\share`) or case-variant paths
- **Fixed**: MCP per-server `timeout` values below 1000 ms being floored to a 1-second watchdog that aborted every tool call
- **Fixed**: LSP `workspaceSymbol` operation returning no results; now accepts a `query` parameter
- **Fixed**: `claude agents` cutting live status text at 60-120 columns on wide terminals; truncating session names at 40 columns
- **Fixed**: `claude agents` Ctrl+V image paste doing nothing in dispatch input and session reply box
- **Fixed**: Cross-session messaging (`SendMessage`) silently breaking with deep `CLAUDE_CODE_TMPDIR` or `$TMPDIR` paths
- **Improved**: Quieter startup: notices group by severity, session info and announcements share a single line per launch
- **Improved**: Background service startup and `claude update` verification wait out endpoint-security scanning instead of failing after 5 seconds
- **Removed**: "Claude in Chrome enabled" and "marketplace installed" startup messages; model auto-updates and team-onboarding tip now show as quiet notices

---

### v2.1.161 (2026-06-02)

> OTEL custom dimensions, `done/total` in agents view, parallel tool-call isolation, 20+ bug fixes.

- **New**: `OTEL_RESOURCE_ATTRIBUTES` values included as labels on metric datapoints for custom dimensions (team, repo)
- **New**: `claude agents` rows show `done/total` before the detail when work is fanned out; peek shows the longest-running item
- **New**: `/mcp` collapses claude.ai connectors you've never signed in to behind a "Show unused connectors" row
- **Changed**: Parallel tool calls: a failed Bash command no longer cancels other calls in the same batch; each tool returns its own result independently
- **Improved**: Fullscreen mode clipboard on Linux uses `wl-copy`/`xclip`/`xsel` when available; copies to clipboard and PRIMARY selection for middle-click paste
- **Improved**: Terminal rendering performance by stabilizing the layout engine's JIT compilation profile; rendering performance for large file writes
- **Fixed**: `/effort` dialog, workflow animations, and prompt keyword shimmer not honoring "Reduce motion" setting
- **Fixed**: `forceLoginOrgUUID`/`forceLoginMethod` managed-settings policies blocking third-party provider sessions (regression in 2.1.146)
- **Fixed**: Background subagent output corrupting `claude -p` stdout with `--output-format text` or `json`
- **Fixed**: `claude mcp` list/get/add printing secrets to terminal; `${VAR}` references no longer expanded, credential headers and URL secrets redacted
- **Fixed**: Workflow agents with `isolation: "worktree"` in background sessions blocked from editing files inside their own worktree
- **Fixed**: Background sessions dispatched from `claude agents` booting on stale model from daemon environment instead of `settings.json`
- **Fixed**: OpenTelemetry log events dropped when emitted before telemetry initialization completed
- **Fixed**: Completed subagents getting stuck showing as running when an error occurs while finalizing their result
- **Added**: [VSCode] Tip suggesting disabling terminal GPU acceleration (or running `/terminal-setup`) to fix garbled glyphs

---

### v2.1.160 (2026-06-01)

> `ultracode` replaces `workflow` keyword, security prompts for startup files, Edit after grep, 20+ bug fixes.

> **Breaking**: The dynamic-workflow trigger keyword changed from `workflow` to `ultracode`. The word "workflow" no longer triggers a run; asking for one in your own words still works. The trigger keyword is highlighted in violet in the prompt input.

- **Changed**: Renamed dynamic-workflow trigger keyword from `workflow` to `ultracode`; violet shimmer in prompt input; asking in your own words still works
- **Security**: Added prompt before writing to shell startup files (`.zshenv`, `.zlogin`, `.bash_login`) and `~/.config/git/`, which could otherwise lead to unintended command execution
- **Security**: `acceptEdits` mode now prompts before writing build-tool config files that grant code execution (`.npmrc`, `.yarnrc*`, `bunfig.toml`, `.bazelrc`, `.pre-commit-config.yaml`, `.devcontainer/`)
- **Improved**: Edit no longer requires a separate Read after viewing a file with `grep`; single-file `grep`/`egrep`/`fgrep` commands now satisfy the read-before-edit check
- **Improved**: Auto mode classifier latency reduced by lowering reasoning on routine actions; fewer "could not evaluate this action" blocks
- **Improved**: Background-session teardown sends SIGTERM to running shell subprocesses before SIGKILL so cleanup handlers run
- **Removed**: `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` (deprecated in 2.1.154; now a no-op)
- **Removed**: JetBrains plugin install suggestion from startup
- **Fixed**: 20+ bug fixes: WSL clipboard via PowerShell interop, completed sessions from `claude agents` dropping chat history, overnight retired sessions losing conversation, voice mode with non-ASCII project/branch names, auto mode unavailability message on third-party providers, past replies disappearing on brief mode resume, vim mode `p` paste position

---

### v2.1.159 (2026-05-31)

> Internal infrastructure improvements (no user-facing changes).

---

### v2.1.158 (2026-05-30)

> Auto mode on Bedrock, Vertex, and Foundry for Opus 4.7/4.8.

- **New**: Auto mode is now available on Bedrock, Vertex, and Foundry for Opus 4.7 and Opus 4.8; opt in by setting `CLAUDE_CODE_ENABLE_AUTO_MODE=1`

---

### v2.1.157 (2026-05-29)

> Plugin auto-loading from `.claude/skills` (no marketplace), `claude plugin init`, mid-session worktree switching, 20+ bug fixes.

- **New**: Plugins in `.claude/skills` directories are now automatically loaded, no marketplace required
- **New**: `claude plugin init <name>` scaffolds a new plugin directly in `.claude/skills`
- **New**: Autocomplete for `/plugin` arguments: subcommands, installed plugin names, and plugins from known marketplaces
- **New**: `claude agents`: the `agent` field in `settings.json` is now honored for dispatched sessions; use `--agent <name>` to override it
- **New**: `EnterWorktree` can now switch between Claude-managed worktrees mid-session
- **New**: `tool_decision` telemetry events now include `tool_parameters` (bash commands, MCP/skill names) when `OTEL_LOG_TOOL_DETAILS=1`
- **Improved**: Worktrees managed by Claude are left unlocked after the agent finishes, so `git worktree remove`/`prune` can clean them up
- **Improved**: Long and resumed conversations are faster due to eliminated redundant message-rendering recomputations
- **Improved**: `/terminal-setup` now disables GPU acceleration in VS Code/Cursor/Windsurf integrated terminals to prevent garbled-text rendering
- **Fixed**: Unprocessable images (zero-byte, corrupt) attached via paste, MCP, or dialog no longer crash the request; they become text placeholders
- **Fixed**: Sandbox network permission prompts no longer appear in auto and bypass-permissions mode for desktop app, IDE extensions, and SDK
- **Fixed**: Background agent worktrees under `.claude/worktrees/` no longer get orphaned after the 30-day job retention sweep
- **Fixed**: Background sessions re-attached after sleep/wake now report the correct date to the model
- **Fixed (regression 2.1.153)**: Copy-on-select in `claude agents` now reaches the system clipboard inside tmux with `set-clipboard on`
- **Fixed**: `--resume` now reports background subagents that were running when the previous Claude Code process exited
- **Fixed**: `--worktree` and `--worktree --tmux` now return to the correct linked worktree instead of the canonical repo root
- **Fixed**: `/model` picker no longer shows an incorrect "Newer version available" hint when the selected model is already the newest in its family
- **Fixed**: Right-click paste no longer duplicates the clipboard in VS Code, Cursor, and Windsurf integrated terminals
- **Fixed (WSL)**: Image paste (`alt+v`), screenshot paste on Windows 11, and dragging images from Windows Explorer now work correctly
- **Fixed**: Several `claude agents` issues: completed sessions not retiring, pressing Esc not cancelling "opening…", terminal freeze after managed-settings dialog
- **Fixed**: Literal markdown markers (backticks, asterisks) no longer appear in in-progress message text in fullscreen mode

---

### v2.1.156 (2026-05-28)

> Hotfix: Opus 4.8 API crash from modified thinking blocks.

- **Fixed**: An issue where thinking blocks were modified when using Opus 4.8, leading to API errors

---

### v2.1.154 (2026-05-28)

> Opus 4.8, dynamic workflows orchestrating hundreds of background agents, lean system prompt as default, 30+ bug fixes.

- **New (Model)**: Opus 4.8 is available and defaults to high effort; use `/effort xhigh` for your hardest tasks
- **New (Model)**: Fast mode on Opus 4.8 at 2x the standard rate for 2.5x the speed
- **New**: Dynamic workflows: Claude can orchestrate work across tens to hundreds of background agents in one session; run `/workflows` to monitor runs
- **New**: The lean system prompt is now the default for all models except Haiku, Sonnet, and Opus 4.7 and earlier
- **Changed**: `/simplify` now runs a cleanup-only review (reuse, simplification, efficiency, altitude) and applies the fixes, instead of running the full `/code-review --fix` bug-hunting review
- **Changed**: `/effort` slider labels renamed from "Speed"/"Intelligence" to "Faster"/"Smarter"
- **New**: `claude agents`: type `! <command>` to run a shell command as a background session you can attach and detach from; also available as `claude --bg --exec '<command>'`
- **New**: `claude agents`: `/logout` now signs you out instead of being sent to a background session
- **New**: `←←` to open the agents view now works on Bedrock, Vertex, Foundry, and with telemetry disabled
- **New**: Claude in Chrome: pick which connected browser to use via `/chrome` → "Select browser…", or in-chat when multiple browsers are connected
- **New**: Plugins can declare `defaultEnabled: false` in `plugin.json` or a marketplace entry; enable with `/plugin` or `claude plugin enable`
- **New**: The `/plugin` Discover tab pins plugins matching the current directory with a "suggested for this directory" annotation
- **New**: Streaming tool execution always enabled, including on Bedrock/Vertex/Foundry (previously behind a feature flag)
- **New**: Stdio MCP server subprocesses receive `CLAUDE_CODE_SESSION_ID` and `CLAUDECODE=1` in their environment
- **New**: `claude mcp list`/`get` now show unapproved `.mcp.json` servers as `⏸ Pending approval` instead of auto-approving
- **Improved**: Auto-mode classifier detection of data exfiltration improved, particularly for bulk repository transfers
- **Deprecated**: `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` (removed 2026-06-01); use `/model claude-opus-4-6[1m]` then `/fast on`
- **Fixed (VSCode)**: Claude Code processes not shutting down cleanly when VS Code closed on Windows
- **Fixed**: 30+ fixes including orphaned `--bg-pty-host` processes spinning at 100% CPU after daemon exit, number key shortcuts not working below the divider in option dialogs, `worktree.baseRef: "head"` resolving to wrong HEAD when spawning subagents from inside a linked worktree, intermittent rendering corruption in VS Code from thinking spinner colors, plan file names containing `[Image #N]`/`[Pasted text #N]` placeholders, phantom expand affordance on short ANSI-colored lines, invalid `allowedMcpServers`/`deniedMcpServers` entry discarding all managed-settings policy, API 400 errors on models without effort parameter when `CLAUDE_CODE_ALWAYS_ENABLE_EFFORT` is set, Windows update failure showing generic error, auto mode blocking actions when safety classifier ran out of output tokens while reasoning
- **Breaking**: `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` deprecated (removed 2026-06-01)
- **Breaking**: `/simplify` behavior changed: now cleanup-only review, not full code-review fix

---

### v2.1.153 (2026-05-28)

> `/model` saves as default by default (IDE parity), `skipLfs` for plugin marketplace, `claude agents` autocomplete improvements, 25+ bug fixes.

- **Changed**: `/model` now saves your selection as the default for new sessions (matching IDE behavior); press `s` in the picker to switch current session only, reversing the 2.1.144 behavior where session-only was the default and `d` set the default
- **New**: `skipLfs` option for `github`/`git` plugin marketplace sources to skip Git LFS downloads during clone and update
- **New**: Status line commands receive `COLUMNS` and `LINES` environment variables so scripts can size output to the terminal width
- **New**: `claude agents` dispatch input autocomplete now suggests native slash commands and bundled skills, not just project skills
- **New**: `claude agents` PR column shows `PR #N` for a single PR or `N PRs` for multiple
- **New**: `claude doctor` shows the result of your last update attempt; one-time notice when npm global install can't auto-update (with `/doctor` listing fixes)
- **Changed (macOS)**: Background agents now appear as "Claude Code" in Privacy & Security, keeping permission grants across upgrades
- **Fixed**: 25+ fixes including stateful MCP servers without optional GET SSE reconnect-looping (regression from 2.1.147), API gateway receiving user's Anthropic OAuth credential instead of gateway token, subagent `Agent` tool frontmatter MCP servers ignoring `--strict-mcp-config`/enterprise managed policies, `Agent` tool with `subagent_type: 'claude'` silently discarding outputs written to gitignored paths, Windows PowerShell installer reporting success when installation actually failed, `claude update` installing latest instead of configured release channel's version, excessive memory when resuming sessions by transcript file path, stream-json mode hang on stdin closed without EOF, malformed `file://` links not clickable, `--help` unwrapped on narrow terminals, MCP tool progress in collapsed view, `/bg` response continuing in background instead of dropping, multiple background session fixes (clipboard/copy in tmux, /rename immediate update, IME candidate window position, 256-color terminal background bleed, zombie session entries after exiting `claude agents` with Remote Control), Windows update rollback restoration
- **Breaking**: `modelPicker:setAsDefault` keybinding renamed to `modelPicker:thisSessionOnly` in `keybindings.json` (the `d` action was replaced by `s`)

---

### v2.1.152 (2026-05-27)

> `/code-review --fix`, `disallowed-tools` frontmatter for skills, `MessageDisplay` hook, auto mode opt-in removed, 35+ bug fixes.

- **New**: `/code-review --fix` now applies review findings to your working tree after the review; `/simplify` now invokes `/code-review --fix`
- **New**: Skills and slash commands can set `disallowed-tools` in frontmatter to remove tools from the model while the skill is active
- **New**: `/reload-skills` command re-scans skill directories without restarting the session
- **New**: `SessionStart` hooks can return `reloadSkills: true` to make newly installed skills available in the same session, and can set the session title via `hookSpecificOutput.sessionTitle` on startup and resume
- **New**: `MessageDisplay` hook event lets hooks transform or hide assistant message text as it is displayed
- **New**: `pluginSuggestionMarketplaces` managed setting so admins can allowlist org marketplaces whose plugins may be suggested via context-aware tips
- **New**: `--fallback-model` switches to a configured fallback for the rest of the session when the primary model is not found, instead of failing every request
- **New (Vim)**: `/` in NORMAL mode opens reverse history search (like Ctrl+R), matching bash/zsh vi-mode behavior
- **Improved**: `/usage` breakdown now includes large session files; files scanned with a streaming read so memory usage stays flat
- **Improved**: Thinking summaries in the collapsed group stay readable for at least 3 seconds, render as markdown, and cap at 10 lines (Ctrl+O shows full thinking)
- **Improved**: Fullscreen mode "Thinking for Ns" indicator counts up live while the model is thinking
- **Changed**: Auto mode no longer requires opt-in consent
- **Fixed**: 35+ fixes including terminal styling degrading in long sessions, sandbox warning missing in condensed startup, loading spinner state across tool calls, focus mode spurious hidden-message count, link click inside tool result collapsing the section, markdown table cell border color bleeding from inline code, plugin MCP servers with same command but different env vars being deduplicated, `/doctor` errors for stale `enabledPlugins` entries, plugin git-branch updates silently stopping, remote MCP servers failing with egress proxy, effort-change dialog appearing with no messages or same effective effort, Agent tool description with `--bare`, background worker crash after stale permission prompt cancellation, `cache_creation_input_tokens` reporting as 0 when API uses nested breakdown, `PushNotification` false negative in SDK-hosted sessions, sessions stuck after model/login switch left stale thinking-block signatures in history

---

### v2.1.150 (2026-05-23)

> Internal infrastructure improvements: no user-facing changes.

---

### v2.1.149 (2026-05-23)

> `/usage` per-category breakdown, GFM task list checkboxes, two security fixes, 20+ bug fixes.

- **New**: `/usage` now shows a per-category breakdown of what drives your limits usage: skills, subagents, plugins, and per-MCP-server cost
- **New**: Markdown output renders GFM task list checkboxes (`- [ ] todo` / `- [x] done`) natively instead of plain bullets
- **New (Enterprise)**: `allowAllClaudeAiMcps` managed setting to load claude.ai cloud MCP connectors alongside `managed-mcp.json`
- **Security**: PowerShell permission bypass fixed: built-in `cd` functions (`cd..`, `cd\`, `cd~`, `X:`) changed the working directory undetected, letting later commands read outside the workspace
- **Security**: Sandbox write allowlist in git worktrees was covering the entire main repository root instead of only the shared `.git` directory (with `hooks/` and `config` denied)
- **Fixed**: `/diff` detail view can now be scrolled with keyboard (arrows, `j`/`k`, `PgUp`/`PgDn`, `Space`, `Home`/`End`)
- **Fixed**: PowerShell prefix/wildcard allow rules (e.g. `PowerShell(dotnet.exe build *)`) now pre-approve native executables and scripts
- **Fixed**: Permission-analysis gap where parser trusted stale variable-tracking values for `PWD`/`OLDPWD`/`DIRSTACK` across `cd`/`pushd`/`popd`
- **Fixed**: `find` in Bash tool exhausting the macOS system file/vnode table on large directory trees
- **Fixed**: Managed-settings approval dialog leaving the terminal frozen after accepting at startup
- **Fixed**: `/ultraplan` and remote session creation failing with "Could not capture uncommitted changes" when the working tree has no real changes
- **Fixed**: `otelHeadersHelper` failing silently when the script path contains spaces; failures now reported in `/doctor` and debug log
- **Fixed**: Thinking spinner staying amber across tool calls and onto fresh thinking bursts
- **Fixed**: Collapsed Bash output reporting the wrong hidden-line count for outputs with many short lines
- **Fixed**: Slash-command argument-hint clipping trailing typed characters when the hint overflows the input box
- **Fixed**: Argument-hint and progressive arg suggestions not appearing after Tab-completing a skill whose frontmatter `name:` differs from its directory basename
- **Fixed**: Status bar showing the user's baseline `/effort` setting instead of the effort level applied by skill/agent `effort:` frontmatter
- **Fixed**: Ctrl+O transcript view freezing at the moment it was opened instead of tailing new messages
- **Fixed**: Editing a recalled prompt-history entry losing the edit when navigating further up/down
- **Fixed**: `/config` exit summary reporting phantom changes to auto-compact and theme when toggling unrelated settings
- **Fixed**: `/insights` crashing when cached session-meta files are missing optional fields
- **Fixed**: Renaming a Remote Control session from claude.ai or the Claude mobile app not updating the local session name for `claude --resume`
- **Fixed**: Race where a just-submitted prompt could appear twice in up-arrow history
- **Fixed**: "Jump to bottom" pill in fullscreen mode not dismissing immediately after tap
- **Improved**: `/feedback` reports now include the conversation before context compaction, making issues from earlier in long sessions easier to triage

---

### v2.1.148 (2026-05-22)

> Hotfix: Bash tool exit code 127 regression from 2.1.147.

- **Fixed**: Bash tool returning exit code 127 on every command (regression introduced in 2.1.147)

---

### v2.1.147 (2026-05-22)

> Pinned background sessions (Ctrl+T), /code-review --comment for inline GitHub PR comments, improved auto-updater, 30+ bug fixes.

- **New**: Pinned background sessions: `Ctrl+T` in `claude agents` pins a session so it stays alive when idle, auto-restarts in place to apply CC updates, and is shed under memory pressure only after non-pinned sessions
- **New**: `/code-review --comment`: post findings as inline GitHub PR comments
- **Improved**: Auto-updater now retries transient network failures, reports specific error categories and OS error codes on failure, and shows the current version when an update fails
- **Fixed**: Prompt history no longer records consecutive duplicate entries
- **Fixed**: Hook `if` conditions like `PowerShell(git push*)` now match correctly (only `PowerShell(*)` worked before)
- **Fixed**: Pasted text now delivered as actual content instead of `[Pasted text #N]` placeholder
- **Fixed**: Plugin component counts in `claude plugin details` and `/plugin` were doubled when paths overlapped default directories
- **Fixed**: Slash commands followed by a tab or newline no longer treated as unknown commands
- **Fixed**: Shell snapshot no longer drops user functions whose names start with a single underscore
- **Fixed**: Plugin agents declaring multiple `Agent(...)` types in `tools:` frontmatter now retain all entries
- **Fixed**: PowerShell tool no longer drops output for commands relying on the default formatter
- **Fixed**: Windows "Yes, and don't ask again" for PowerShell script invocations now writes a rule that matches on subsequent runs
- **Fixed**: Full-screen strobing in attached background sessions on Windows Terminal while streaming
- **Fixed**: On Windows, removing a background-job worktree no longer follows NTFS junctions into the main repo
- **Fixed**: `/effort` slider now opens at the current effort level (was always starting at wrong level)
- **Fixed**: Several spacing and layout glitches in `/plugin`, `/status`, `/mobile`, `/sandbox`, `/permissions` menus
- **Fixed**: 10+ additional fixes: stale/doubled rows in agent view with CJK on Windows, stripped images prompting repeated re-reads, rare scroll-settle hang on Windows, `&amp;` in `!` command output, unknown slash commands now show an error in headless/SDK mode, `/help` rendering on small terminals

---

### v2.1.146 (2026-05-21)

> /code-review command (renamed from /simplify), AskUserQuestion restored in auto mode, 15+ bug fixes.

- **Changed**: `/simplify` renamed to `/code-review` with optional effort level (e.g. `/code-review high`)
- **Fixed**: Auto mode no longer suppresses `AskUserQuestion` when the user or a skill explicitly relies on it
- **Fixed**: Windows PowerShell tool failing with "command line is invalid" when `pwsh` is installed via winget or Microsoft Store (regression in v2.1.124)
- **Fixed**: MCP `resources/list`, `resources/templates/list`, and `prompts/list` now return all pages on paginating servers
- **Fixed**: `/background` no longer refuses sessions whose only typed input was a skill or custom slash command
- **Fixed**: Backgrounded sessions no longer re-prompt for tool permissions already granted with "don't ask again"
- **Fixed**: `/theme` color editor and "New custom theme" dialogs now respond to Esc
- **Fixed**: `CLAUDE_CODE_SUBAGENT_MODEL` now forwarded to child processes in multi-agent sessions
- **Fixed**: `forceLoginOrgUUID` and `forceLoginMethod` managed-settings policies enforced against third-party-provider and API-key sessions
- **Fixed**: 10+ additional fixes: Windows GNOME Terminal paste, background daemon spawn fallback, Windows background session worktree removal, Agent SDK uncaught exception at end of streaming, diff rendering performance for large file edits

---

### v2.1.145 (2026-05-20)

> claude agents --json for scripting, /plugin previews before install, tab title shows awaiting-input count, security fix for Bash permission-prompt bypass, 20+ bug fixes.

- **New**: `claude agents --json`: list all live Claude sessions as JSON for scripting (tmux-resurrect, status bars, session pickers)
- **New**: `agent_id` and `parent_agent_id` attributes added to `claude_code.tool` OTEL spans; background subagent spans now nest under dispatching Agent tool span
- **New**: `/plugin` Discover and Browse screens now preview a plugin's commands, agents, skills, hooks, and MCP/LSP servers before installation
- **New**: `claude agents` terminal tab title shows awaiting-input count so an alt-tabbed window indicates when an agent needs attention
- **New**: Slash command and @-mention suggestion list supports mouse hover and click in fullscreen mode
- **New**: Stop and SubagentStop hook input now includes `background_tasks` and `session_crons` fields
- **New**: Status line JSON input now includes GitHub repo and PR information when detected
- **Security**: Fixed permission-prompt bypass where bare variable assignments to non-allowlisted environment variables in Bash commands were auto-approved
- **Fixed**: MCP paginated `resources/list`, `resources/templates/list`, and `prompts/list` dropping items past page 1
- **Fixed**: MCP prompt slash commands now show the missing argument name and expected usage instead of raw server validation errors
- **Fixed**: Read tool now returns a truncated first page with "PARTIAL view" notice instead of a hard error when whole-file read exceeds token limit
- **Fixed**: Task lists no longer rendered in random order when several tasks are created at once
- **Fixed**: Agent Teams teammates with non-ASCII names no longer fail every API call (invalid header encoding)
- **Fixed**: `/review` no longer errors on repos with Classic Projects (deprecated `projectCards` GraphQL query removed)
- **Fixed**: `claude plugin validate` now flags `skills:` entries pointing at a file instead of a directory
- **Fixed**: Skill with `context: fork` no longer repeatedly re-invokes itself in an infinite loop

---

### v2.1.144 (2026-05-19)

> /resume lists background sessions, /model session-only (d for default), usage credits rename, fixed 75s startup hang, terminal rendering fixes, 40+ bug fixes.

- **New**: `/resume` now lists background sessions started via `claude --bg` or agent view alongside interactive ones, marked with `bg`
- **New**: Elapsed duration shown in background subagent completion notifications (e.g. "Agent completed · 3h 2m 5s")
- **Changed**: `/model` now changes the model for the current session only: press `d` in the picker to set a default for new sessions
- **Changed**: "extra usage" renamed to "usage credits" across CLI copy; `/extra-usage` is now `/usage-credits` (old name still works)
- **Fixed**: Startup no longer hangs up to 75s when `api.anthropic.com` is unreachable: side-channel API calls now time out after 15s
- **Fixed**: Terminal rendering corruption self-heals on missed window-resize events; progressive glitch in long sessions cleared; VS Code spinner uses fewer colors to reduce glitches
- **Fixed**: macOS background sessions crashing with "exit 1 before init" under Full Disk Access-protected folders (regression in 2.1.143)
- **Fixed**: MCP servers with paginated `tools/list` now return all pages (was silently dropping tools past page 1)
- **Fixed**: File descriptor exhaustion in skill directories: non-`.md` files no longer trigger skill reloads
- **Fixed**: 40+ additional fixes: `/branch` after worktree entry, Escape in AskUserQuestion notes field, Bedrock/Vertex Opus 1M context picker, remote login with `forceLoginMethod`, background session scroll on Windows, and more

---

### v2.1.143 (2026-05-16)

> Plugin dependency enforcement, projected context cost in /plugin marketplace, worktree.bgIsolation: "none", PowerShell -ExecutionPolicy Bypass by default, stop hook block cap, 30+ bug fixes.

- **New**: Plugin dependency enforcement: `claude plugin disable` refuses when another enabled plugin depends on the target, with a copy-pasteable disable-chain hint; `claude plugin enable` force-enables transitive dependencies
- **New**: Projected context cost (per-turn and per-invocation token estimates) in the `/plugin` marketplace browse pane
- **New**: `worktree.bgIsolation: "none"` setting: lets background sessions edit the working copy directly without `EnterWorktree` (useful for repos where worktrees are impractical)
- **New**: PowerShell tool now passes `-ExecutionPolicy Bypass` by default: opt out with `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1`
- **Improved**: Background sessions now preserve the model and effort level set after waking from idle
- **Improved**: Shift+Tab in attached agent sessions now includes auto mode in the cycle
- **Fixed**: Stop hooks that block repeatedly no longer loop forever: turn ends with a warning after 8 consecutive blocks (override via `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP`)
- **Fixed**: Esc/Ctrl+C now cancels a pending `/loop` wakeup while Claude is idle between iterations
- **Fixed**: `/goal` evaluator no longer fires while background shells or delegated subagents are still running
- **Fixed**: `NO_COLOR`/`FORCE_COLOR` in `settings.json` env now apply to subprocesses only (no longer strips Claude Code's own UI colors)
- **Fixed**: `claude agents --allow-dangerously-skip-permissions` now makes bypass mode available in the permission cycle (was incorrectly defaulting sessions to bypass mode)
- **Fixed**: 20+ additional fixes: background session model+effort preservation after retire/wake, Windows event-loop with network-drive working directories, `claude --bg --dangerously-skip-permissions` persisting across retire/wake, background color bleed on 256-color terminals, stale fragment rendering on Windows Terminal

---

### v2.1.142 (2026-05-15)

> Fast mode upgraded to Opus 4.7 by default, new claude agents dispatch flags, root-level SKILL.md plugin support, /plugin shows LSP servers, MCP_TOOL_TIMEOUT fix, 25+ bug fixes.

- **New**: Fast mode now uses **Opus 4.7** by default (previously Opus 4.6): set `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE=1` to pin to Opus 4.6
- **New**: `claude agents` gains dispatch flags: `--add-dir`, `--settings`, `--mcp-config`, `--plugin-dir`, `--permission-mode`, `--model`, `--effort`, and `--dangerously-skip-permissions` to configure background sessions
- **New**: Plugins with a root-level `SKILL.md` and no `skills/` subdirectory are now automatically surfaced as a skill
- **New**: `/plugin` details pane and `claude plugin details` now show LSP servers a plugin provides
- **New**: `/web-setup` warns before replacing an existing GitHub App connection
- **Fixed**: `MCP_TOOL_TIMEOUT` now correctly raises the per-request fetch timeout for remote HTTP and SSE MCP servers (was capped at 60 seconds regardless of the configured value)
- **Fixed**: Background sessions now recognize pre-existing git worktrees (was blocking Edit while `EnterWorktree` refused to create a duplicate)
- **Fixed**: Daemon now exits cleanly after binary upgrade (e.g. `brew upgrade`): was causing dispatched agents to crash-loop on the deleted path
- **Fixed**: Background agents no longer crash-loop when Claude-in-Chrome extension is connected without a shared tab
- **Fixed**: Clicking links in an attached `claude agents` session: headless browser shim no longer applies while attached
- **Fixed**: `claude agents` "v to open in editor" now uses your shell's `$EDITOR`/`$VISUAL` instead of the daemon's default editor
- **Fixed**: `claude agents` deadlock on Windows with network-drive working directories; Ctrl+C now works during startup
- **Fixed**: `claude --bg --dangerously-skip-permissions` now persists across retire/wake
- **Fixed**: Plugins using `skills: ["./"]` no longer show a false "path escapes plugin directory" error
- **Fixed**: Plugin cache cleanup no longer deletes the active plugin version directory when no installation metadata is present
- **Improved**: Reactive compaction: first summarize attempt seeds from the original request's overflow size, avoiding a wasted near-full-context retry
- **Improved**: Hook configuration error: configuring a prompt- or agent-type hook for `SessionStart`/`Setup`/`SubagentStart` now shows a clear "use a command-type hook instead" message

---

### v2.1.141 (2026-05-14)

> Hook terminalSequence output field, claude agents --cwd, Rewind "Summarize up to here", 50+ bug fixes.

- **New**: Hook `terminalSequence` field in JSON output: emit desktop notifications, window titles, and bells from hooks without needing a controlling terminal
- **New**: `CLAUDE_CODE_PLUGIN_PREFER_HTTPS`: clones GitHub plugin sources over HTTPS instead of SSH (useful in environments without a GitHub SSH key)
- **New**: `ANTHROPIC_WORKSPACE_ID` environment variable for workload identity federation: scopes the minted token to a specific workspace
- **New**: `claude agents --cwd <path>`: scope the session list to a specific directory
- **New**: `/feedback` can now include recent sessions (last 24h or 7 days) for issues spanning more than the current session
- **New**: Rewind menu: "Summarize up to here": compress earlier context while keeping recent turns intact
- **Improved**: Auto mode permission dialog now explains when a `permissions.ask` rule caused the prompt
- **Improved**: "View diff in your IDE" option restored on file-edit permission prompts when an IDE is connected
- **Improved**: Background agents launched via `/bg` or `←←` now preserve current permission mode instead of reverting to default
- **Improved**: `claude agents`: agents that finish work but leave a background shell running now move to Completed
- **Improved**: Spinner warms to amber after 10 seconds to signal Claude is still working during long thinking periods
- **Improved**: Plugin menu navigation: `→`/Tab switch tabs, `↑` moves to the tab strip, tab headers and search box clickable in fullscreen
- **Fixed**: Bedrock `awsCredentialExport` now always runs when configured (was skipped when ambient AWS credentials resolved), fixing cross-account access
- **Fixed**: Plugin MCP servers with unset config variables now show a "config issue" message with a fix-it hint instead of a generic connection failure
- **Fixed**: MCP HTTP/SSE servers returning 403 on connect now show "needs auth" instead of "failed"
- **Fixed**: Remote MCP servers no longer disconnect unnecessarily when the optional server-events stream fails to reconnect: tool calls continue over POST
- **Fixed**: Remote Control MCP connectors failing with 401 when worker session token rotated mid-session
- **Fixed**: Remote Control no longer re-enrolls a trusted device when the server rejects a stale token: loops through `/login` properly
- **Fixed**: 40+ additional fixes: markdown table cell-wrap regression, Ctrl+C in vim INSERT/VISUAL mode, alternative `chat:submit` keybindings, `voice:pushToTalk` custom keybindings, Windows Alt+V image paste, `/tui` with running background shells, `/model` changing autocompact threshold in other sessions, transcript view letter shortcuts after mouse click

---

### v2.1.140 (2026-05-13)

> Agent tool subagent_type case-insensitive matching, plugin folder warnings, targeted bug fixes.

- **Improved**: `Agent` tool `subagent_type` matching now case- and separator-insensitive: `"Code Reviewer"` resolves to `code-reviewer`, `"backend_architect"` to `backend-architect`
- **Improved**: Updated agent color palette
- **Improved**: Plugins now warn when a default component folder (e.g. `commands/`) is silently ignored because `plugin.json` sets the matching key: shown in `/doctor`, `claude plugin list`, and `/plugin`
- **Fixed**: `/goal` silently hanging when `disableAllHooks` or `allowManagedHooksOnly` is set: now shows a clear message
- **Fixed**: Symlinked settings hot-reload regression: symlinked files caused misattributed change events and spurious `ConfigChange` hooks
- **Fixed**: `claude --bg` failing with "connection dropped mid-request" when the background service was about to idle-exit
- **Fixed**: Background service startup failing on machines with enterprise endpoint security (allows more startup time)
- **Fixed**: Remote managed settings not retrying on 401: now retries once with a force-refreshed token
- **Fixed**: Managed `extraKnownMarketplaces` auto-update policy not being persisted to `known_marketplaces.json`
- **Fixed**: `/loop` scheduling redundant wakeups to poll for background tasks that already notify on completion
- **Fixed**: Windows event-loop stall when a missing executable (e.g. `gh`) triggered synchronous `where.exe` re-spawns on every check
- **Fixed**: `Read` tool calls failing validation when `offset` is passed as a whitespace-padded or `+`-prefixed string
- **Fixed**: Native terminal cursor not staying at the input caret when the terminal loses focus

---

### v2.1.139 (2026-05-12)

> Agent view (Research Preview), /goal command, hook exec form + continueOnBlock, 40+ bug fixes.

- **New**: Agent view (Research Preview): `claude agents` opens a single list of all sessions (running, blocked on you, or done). Each row shows the session status, last response preview, and time since last interaction. Navigate with left arrow from any session or launch directly from the terminal. Select a session to peek at the last turn and reply inline without fully attaching; press Enter to attach. Background any session with `/bg`, or launch directly to the background with `claude --bg [task]`. Available on Pro, Max, Team, Enterprise, and API plans.
- **New**: `/goal` command: set a completion condition; Claude keeps working across turns until met, with live elapsed/turns/tokens overlay panel
- **New**: `/scroll-speed` command to tune mouse wheel scroll speed with live preview
- **New**: `claude plugin details <name>`: shows plugin component inventory and projected per-session token cost
- **New**: Transcript view navigation: `?` for shortcuts, `{`/`}` to jump between user prompts, `v` to toggle shortcut panel
- **New**: Hook `args: string[]` field (exec form): spawns command directly without a shell, path placeholders need no quoting
- **New**: Hook `continueOnBlock` config option for `PostToolUse`: set `true` to feed rejection reason back to Claude and continue the turn
- **New**: MCP stdio servers now receive `CLAUDE_PROJECT_DIR` in environment; plugin configs can reference `${CLAUDE_PROJECT_DIR}` in commands
- **Improved**: Compaction prompt now asks the model to preserve sensitive user instructions
- **Fixed**: `/mcp` Reconnect picks up `.mcp.json` edits without a restart; shows HTTP status + URL when reconnect fails
- **Fixed**: Deadlock where expired credentials + `forceRemoteSettingsRefresh` blocked `claude auth login/logout/status`
- **Fixed**: `autoAllowBashIfSandboxed` not auto-approving commands with shell expansions like `$VAR` and `$(cmd)`
- **Fixed**: Unbounded MCP SSE memory growth: response bodies now capped at 16 MB per SSE frame
- **Fixed**: `Skill(name *)` wildcard permission rules now work as prefix match (matching `Bash(ls *)` behavior)
- **Fixed**: Settings hot-reload not detecting edits to symlinked `~/.claude/settings.json`
- **Fixed**: 30+ additional fixes: hook terminal corruption, plugin dependency stale count, mouse wheel speed in Cursor/VS Code, MCP resources from disconnected servers in autocomplete, CJK/emoji border overflow, bash history up-arrow, multi-image paste

---

### v2.1.138 (2026-05-11)

> Internal fixes.

- **Fixed**: Internal fixes (no user-visible changes)

---

### v2.1.137 (2026-05-11)

> [VSCode] Fixed extension failing to activate on Windows.

- **Fixed**: VS Code extension failing to activate on Windows

---

### v2.1.136 (2026-05-11)

> settings.autoMode.hard_deny, CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL, MCP /clear disappear fix, 40+ UI/terminal bug fixes.

- **New**: `settings.autoMode.hard_deny`: auto mode classifier rules that block unconditionally regardless of user intent or allow exceptions
- **New**: `CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL` to re-enable the session quality survey for enterprises capturing responses via OpenTelemetry
- **Fixed**: MCP servers (`.mcp.json`, plugins, claude.ai connectors) silently disappearing after `/clear` in VS Code extension, JetBrains plugin, and Agent SDK
- **Fixed**: MCP OAuth refresh tokens lost when multiple servers refresh concurrently: no more daily re-authentication for multi-server setups
- **Fixed**: Rare login loop where a concurrent credential write could overwrite a freshly-rotated OAuth token and force re-login
- **Fixed**: API error (400) when extended thinking emitted a redacted thinking block after a tool call
- **Fixed**: `--resume` / `--continue` not finding sessions when the project path contains underscores
- **Fixed**: Plan mode not blocking file writes when a matching `Edit(...)` allow rule exists
- **Fixed**: WSL2: image paste from Windows clipboard now works via PowerShell fallback when xclip/wl-paste cannot read image data
- **Fixed**: Plugin `Stop`/`UserPromptSubmit` hooks failing when cache cleanup deletes a version still in use
- **Improved**: Visual consistency across slash command dialogs: standardized footer hints, spacing, arrow-key styling; dialog frame appears immediately during loading
- **Fixed**: Colors appearing at wrong positions in bash command output and markdown code blocks
- **Fixed**: ReasonML diffs rendering corrupted "undefined" text artifacts at word-diff boundaries
- **Fixed**: `@` file picker not matching files created mid-session, and not finding files in directories with 100+ entries
- **Fixed**: 30+ additional UI/terminal fixes: failed tool calls expand in fullscreen, Backspace/Ctrl+Backspace swap fix, `/usage` weekly reset date display, CJK terminal overflow, `/insights` crash on malformed tool calls, renderer crash on collapsibility change, shell-integration lock files not respecting `CLAUDE_CONFIG_DIR`, trailing whitespace in copied output, plugin uninstall case-insensitivity, `AskUserQuestion` multi-select array fix, `CronList` missing qualifiers, MCP tool results invisible on content-block returns

---

### v2.1.133 (2026-05-08)

> worktree.baseRef setting, effort level in hooks, subagent skills fix, 15+ bug fixes.

> **Breaking**: `worktree.baseRef` defaults to `fresh` (branches from `origin/<default>`), reverting 2.1.128 behavior where `EnterWorktree` used local HEAD. Set `worktree.baseRef: "head"` in settings to restore prior behavior.

- **New**: `worktree.baseRef` setting (`fresh` | `head`): `fresh` (default) branches from `origin/<default-branch>`; `head` keeps local HEAD including unpushed commits. Applies to `--worktree`, `EnterWorktree`, and agent-isolation worktrees
- **New**: `sandbox.bwrapPath` / `sandbox.socatPath` managed settings (Linux/WSL) to specify custom bubblewrap and socat binary locations
- **New**: `parentSettingsBehavior` admin-tier key (`first-wins` | `merge`) to let admins opt SDK `managedSettings` into policy merge
- **New**: Hooks receive active effort level via `effort.level` JSON field and `$CLAUDE_EFFORT` env var in Bash subcommands
- **Improved**: Focus mode behavior and memory usage (background workers released under memory pressure)
- **Fixed**: Subagents not discovering project/user/plugin skills via the Skill tool
- **Fixed**: Parallel sessions dead-ending at 401 after refresh-token race wiped shared credentials
- **Fixed**: `HTTP(S)_PROXY` / `NO_PROXY` / mTLS not respected for full MCP OAuth flow (discovery, client registration, token exchange, refresh)
- **Fixed**: Read/Write/Edit denied on mapped network drives via `--add-dir` / SDK `additionalDirectories`
- **Fixed**: Remote Control stop/interrupt from claude.ai not fully canceling the CLI session (queued messages stalled after interrupting stuck tool)
- **Fixed**: `/effort` in one session unexpectedly changing effort level of other concurrent sessions
- **Fixed**: `claude --help` now lists `--remote-control` flag
- **Fixed**: VS Code extension: `claudeCode.claudeProcessWrapper` failing with "Unsupported platform" when extension build doesn't bundle a Claude binary

---

### v2.1.132 (2026-05-08)

> CLAUDE_CODE_SESSION_ID in Bash env, CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN opt-out, MCP memory fix, 20+ terminal/TUI fixes.

- **New**: `CLAUDE_CODE_SESSION_ID` env var now passed to Bash tool subprocess environment (matches `session_id` in hook JSON input)
- **New**: `CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1` to opt out of the fullscreen alternate-screen renderer and keep output in the terminal's native scrollback
- **New**: "Pasting…" footer hint while a Ctrl+V image paste is being read from the clipboard
- **Fixed**: Unbounded memory growth (10GB+ RSS) when a stdio MCP server writes non-protocol data to stdout
- **Fixed**: External SIGINT (`kill -INT`, IDE stop button) not running graceful shutdown: terminal modes now restored and `--resume` hint printed
- **Fixed**: `--resume` failing with `no low surrogate in string` when tool error truncation split an emoji; pre-corrupted sessions sanitized on load
- **Fixed**: `--permission-mode` flag ignored when resuming a plan-mode session with `-p --continue`/`--resume`; plan mode not re-applied after `ExitPlanMode` within the same session
- **Fixed**: Fullscreen mode showing blank screen after laptop sleep/wake or Ctrl+Z/`fg` until next keystroke
- **Fixed**: Cursor landing mid-grapheme on Ctrl+E/A/K/U/arrow keys with Indic conjuncts or ZWJ emoji wrapping across lines
- **Fixed**: Vim operators corrupting text with decomposed (NFD) accented characters
- **Fixed**: Pasting text starting with `/` silently swallowing input or triggering unknown-command reply
- **Fixed**: Stray escape sequences in prompt when focus events or mouse-tracking reports interleave with bracketed paste
- **Fixed**: Mouse wheel scrolling too fast in Cursor and VS Code 1.92–1.104 (upstream xterm.js bug); scroll-wheel runaway in JetBrains IDE 2025.2
- **Fixed**: `/usage` Ctrl+S hanging when copying stats screenshot to clipboard on Linux/X11
- **Fixed**: `/terminal-setup` showing contradictory error in Windows Terminal (Shift+Enter is natively supported)
- **Fixed**: `/effort` picker not reflecting `CLAUDE_CODE_EFFORT_LEVEL` env var override
- **Fixed**: `/status` showing wrong default model for some users
- **Fixed**: Slash command autocomplete popup capped at ~3–5 visible commands instead of scaling with terminal height
- **Fixed**: Statusline `context_window` token counts showing cumulative session totals instead of current context usage
- **Fixed**: Alt+T (thinking toggle) not working on macOS without "Option as Meta" enabled (iTerm2, Terminal.app defaults)
- **Fixed**: Dead keyboard input on Windows after re-opening a background session from `claude agents`
- **Fixed**: MCP servers failing `tools/list` silently showing 0 tools: now retries once and shows "connected · tools fetch failed" in `/mcp`
- **Fixed**: Unauthorized claude.ai MCP connectors showing as "failed" instead of "needs auth"; headless `-p` mode no longer retries non-transient 4xx failures
- **Fixed**: Bedrock and Vertex 400 errors when `ENABLE_PROMPT_CACHING_1H` is set

---

### v2.1.131 (2026-05-06)

> VS Code extension Windows activation fix, Mantle auth fix.

- **Fixed**: VS Code extension failing to activate on Windows due to a hardcoded build path in the bundled SDK (`createRequire` polyfill bug)
- **Fixed**: Mantle endpoint authentication failing with missing `x-api-key` header

---

### v2.1.129 (2026-05-06)

> --plugin-url flag, CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE, Ctrl+R all-projects history restored, skillOverrides fix, 20+ bug fixes.

- **New**: `--plugin-url <url>` flag to fetch a plugin `.zip` archive from a URL for the current session
- **New**: `CLAUDE_CODE_FORCE_SYNC_OUTPUT=1` env var to force-enable synchronized output on terminals where auto-detection fails (e.g. Emacs `eat`)
- **New**: `CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE`: when set, Homebrew or WinGet installations run the upgrade command in the background and prompt to restart
- **Changed**: Plugin manifest `themes` and `monitors` declarations should now go under `"experimental": { ... }`: top-level still works but `claude plugin validate` will warn
- **Changed**: Gateway `/v1/models` discovery is now opt-in via `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1` (was automatic in 2.1.126–2.1.128)
- **Improved**: Ctrl+R history picker defaults to all projects again (pre-2.1.124 behavior): press Ctrl+S to narrow to current project or session
- **Improved**: Third-party deployments (Bedrock, Vertex, Foundry, `ANTHROPIC_BASE_URL` gateway) no longer see spinner tips pointing at first-party Anthropic surfaces
- **Fixed**: `skillOverrides` setting now works: `off` hides from model and `/`, `user-invocable-only` hides from model only, `name-only` collapses description
- **Fixed**: `claude_code.pull_request.count` OTel metric now counts PRs/MRs created via MCP tools (not just shell commands)
- **Fixed**: Policy refusal error messages now include API Request ID for easier support debugging
- **Fixed**: API errors with unrecognized 400 status codes showing raw JSON instead of the underlying error message
- **Fixed**: `/clear` not resetting the terminal tab title after a conversation
- **Fixed**: Session title chip from `/rename` disappearing while a permission or other dialog is active
- **Fixed**: Agent panel below the prompt hidden when subagents are running (regression in 2.1.122)
- **Fixed**: External-editor handoff (Ctrl+G) blanking the conversation history above the prompt
- **Fixed**: `/context` dumping its rendered ASCII visualization grid into the conversation (~1.6k tokens wasted per call)
- **Fixed**: `/agents` Library list arrow-key navigation: highlighted agent stays visible when list exceeds viewport
- **Fixed**: `/branch` success message not including the new branch's session id for `/resume`
- **Fixed**: Bold headers with keycap/ZWJ/skin-tone emoji losing trailing characters in fullscreen mode
- **Fixed**: Server-managed settings policy not applying for enterprise/team users with stored OAuth credentials lacking `user:inference` scope
- **Fixed**: OAuth refresh race after wake-from-sleep that could log out all running sessions
- **Fixed**: 1-hour prompt cache TTL being silently downgraded to 5 minutes
- **Fixed**: Cache-miss warning appearing spuriously after `/clear` or compaction when changing `/effort` or `/model`
- **Fixed**: `Bash(mkdir *)`, `Bash(touch *)` and similar allow rules not honored for in-project paths
- **Fixed**: `deniedMcpServers` patterns with `*://` scheme wildcard not matching mixed-case hostnames
- **Fixed**: Harmless WebSocket warning logged as error in `--debug` during voice mode
- **Fixed**: [VSCode] `/clear` not clearing the conversation context and displayed transcript

---

### v2.1.128 (2026-05-05)

> EnterWorktree branch from local HEAD, --plugin-dir .zip support, --channels console auth, /mcp tool count, parallel bash tool fix, sub-agent prompt cache fix, 35+ bug fixes.

- **Fixed**: `EnterWorktree` now creates the new branch from local HEAD as documented: unpushed commits are no longer dropped when branching
- **New**: `--plugin-dir` accepts `.zip` plugin archives in addition to directories
- **New**: `--channels` now works with console (API key) authentication: managed orgs must set `channelsEnabled: true` in managed settings
- **Improved**: `/mcp` shows tool count for each connected server and flags servers that connected with 0 tools
- **Improved**: Reconnecting MCP servers no longer flood the conversation with full tool-name lists on every reconnect: re-announced tools are summarized by server prefix
- **Improved**: SDK hosts receive a persistent `localSettings` suggestion for Bash permission prompts, so "Always allow" writes to `.claude/settings.local.json`
- **Improved**: Bare `/color` (no args) now picks a random session color
- **Improved**: `/model` picker collapses duplicate Opus 4.7 entries; current Opus shows as "Opus" instead of "Opus 4.7"
- **Improved**: Subprocesses (Bash, hooks, MCP, LSP) no longer inherit `OTEL_*` env vars: OTEL-instrumented apps run via Bash no longer pick up the CLI's own OTLP endpoint
- **Fixed**: Parallel shell tool calls: a failing read-only command (grep, git diff, ls) no longer cancels sibling calls
- **Fixed**: Sub-agent progress summaries missing the prompt cache (~3× `cache_creation` reduction)
- **Fixed**: Sessions on 1M-context models with a smaller autocompact window falsely blocked with "Prompt is too long"
- **Fixed**: MCP stdio servers receiving corrupted arguments when `CLAUDE_CODE_SHELL_PREFIX` is set and an argument contains spaces or shell metacharacters
- **Fixed**: `/plugin update` never detecting new versions of npm-sourced plugins
- **Fixed**: MCP: `workspace` is now a reserved server name: existing servers with that name are skipped with a warning
- **Fixed**: Markdown link labels lost on terminals without OSC 8 hyperlink support: links now render as `label (url)`
- **Fixed**: Tab navigation in `/config` stranding focus: the tab header stays focused so arrows and Esc keep working
- **Fixed**: Fenced code blocks inside list items carrying leading whitespace into the clipboard on copy-paste
- **Fixed**: MCP tool results dropping images when the server returns both structured content and content blocks
- **Fixed**: Terminal progress indicator (OSC 9;4) flickering off between tool calls
- **Fixed**: 20+ additional terminal, clipboard, and session management bug fixes

---

### v2.1.126 (2026-05-01)

> Gateway /v1/models listing in /model picker, claude project purge, OAuth paste code for WSL2/SSH, Windows PowerShell 7 as primary shell, security fix, 40+ bug fixes.

- **New**: `/model` picker now lists models from your gateway's `/v1/models` endpoint when `ANTHROPIC_BASE_URL` points at an Anthropic-compatible gateway
- **New**: `claude project purge [path]` deletes all Claude Code state for a project (transcripts, tasks, file history, config entry): supports `--dry-run`, `-y/--yes`, `-i/--interactive`, and `--all`
- **Improved**: `--dangerously-skip-permissions` now bypasses prompts for writes to `.claude/`, `.git/`, `.vscode/`, shell config files, and other previously-protected paths (catastrophic removal commands still prompt as a safety net)
- **Improved**: `claude auth login` accepts the OAuth code pasted into the terminal when the browser callback can't reach localhost (WSL2, SSH, containers)
- **Improved**: `claude_code.skill_activated` OpenTelemetry event now fires for user-typed slash commands with a new `invocation_trigger` attribute (`"user-slash"`, `"claude-proactive"`, or `"nested-skill"`)
- **Improved**: Auto mode spinner now turns red when a permission check stalls, instead of looking like the tool is running
- **Improved**: Windows: PowerShell 7 installed via Microsoft Store, MSI without PATH, or `.NET global tool` is now detected; when PowerShell tool is enabled, Claude treats PowerShell as the primary shell instead of defaulting to Bash
- **Improved**: Read tool: removed the per-file malware-assessment reminder that caused spurious refusals on legacy models
- **Security**: Fixed `allowManagedDomainsOnly` / `allowManagedReadPathsOnly` being ignored when a higher-priority managed-settings source lacked a `sandbox` block
- **Fixed**: Pasting an image larger than 2000px no longer breaks the session: images are downscaled on paste, oversized images in history are automatically removed and the request retried
- **Fixed**: OAuth login failing with timeout on slow or proxied connections, in IPv6-only devcontainers, and when the browser callback can't reach localhost
- **Fixed**: "Stream idle timeout" error after waking Mac from sleep mid-request; background and remote sessions no longer falsely abort during long model thinking pauses
- **Fixed**: Japanese/Korean/Chinese text rendering as garbled characters on Windows in no-flicker mode
- **Fixed**: `Ctrl+L` clearing the prompt input: it now only forces a screen redraw, matching readline behavior
- **Fixed**: Deferred tools (WebSearch, WebFetch, etc.) not available to skills with `context: fork` on their first turn
- **Fixed**: Windows clipboard writes no longer expose copied content in process command-line arguments visible to EDR/SIEM telemetry; also fixes >22KB selections not reaching the clipboard
- **Fixed**: Agent SDK hang when the model emits a malformed tool name in a parallel tool call batch
- **Fixed**: `/plugin` Uninstall reporting "Enabled" instead of "Uninstalled"

---

### v2.1.123 (2026-04-29)

> Hotfix: OAuth 401 retry loop when CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1.

- **Fixed**: OAuth authentication failing with a 401 retry loop when `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1` is set

---

### v2.1.122 (2026-04-28)

> ANTHROPIC_BEDROCK_SERVICE_TIER env var, PR URL in /resume search, Vertex AI/Bedrock fixes, image resize fix, many bug fixes.

- **New**: `ANTHROPIC_BEDROCK_SERVICE_TIER` environment variable to select a Bedrock service tier (`default`, `flex`, or `priority`) via `X-Amzn-Bedrock-Service-Tier` header
- **New**: Pasting a PR URL into the `/resume` search box now finds the session that created that PR (GitHub, GitHub Enterprise, GitLab, and Bitbucket)
- **Improved**: `/mcp` now shows claude.ai connectors hidden by a manually-added server with the same URL, with a hint to remove the duplicate
- **Fixed**: `/branch` producing forks that fail with "tool_use ids were found without tool_result blocks" from rewound timelines
- **Fixed**: `/model` not showing Effort option for Bedrock application inference profile ARNs
- **Fixed**: Vertex AI / Bedrock returning `invalid_request_error: output_config: Extra inputs are not permitted` on title generation and structured-output queries
- **Fixed**: Vertex AI `count_tokens` endpoint returning 400 errors for users behind proxy gateways
- **Fixed**: `!exit` / `!quit` in bash mode terminating the CLI instead of running as a shell command
- **Fixed**: Images sent to newer models being resized to 2576px instead of the correct 2000px maximum
- **Fixed**: Remote control session idle status redrawing twice per second, flooding `tmux -CC` control pipes
- **Fixed**: `ToolSearch` missing MCP tools that connected after session start in nonblocking mode
- **Fixed**: A malformed hooks entry in `settings.json` no longer invalidating the entire file
- **Fixed**: `spinnerTipsOverride.excludeDefault` not suppressing time-based spinner tips
- **Fixed**: Assistant messages appearing blank in some sessions due to a stale view preference

---

### v2.1.121 (2026-04-27)

> alwaysLoad MCP config, plugin prune, PostToolUse output replacement for all tools, critical memory leak fixes, many bug fixes.

- **New**: `alwaysLoad` option in MCP server config: when `true`, all tools from that server skip tool-search deferral and are always available
- **New**: `claude plugin prune` removes orphaned auto-installed plugin dependencies; `plugin uninstall --prune` cascades
- **New**: Type-to-filter search box in `/skills` for finding a skill without scrolling
- **New**: `PostToolUse` hooks can now replace tool output for all tools via `hookSpecificOutput.updatedToolOutput` (previously MCP-only)
- **New**: Vertex AI: support X.509 certificate-based Workload Identity Federation (mTLS ADC)
- **Improved**: Fullscreen mode: typing into the prompt no longer jumps scroll to the bottom after scrolling up
- **Improved**: Dialogs that overflow the terminal are now scrollable with arrow keys, PgUp/PgDn, home/end, and mouse wheel
- **Improved**: Clicking any line of a long URL wrapping across rows in fullscreen now opens the full URL
- **Improved**: `--dangerously-skip-permissions` no longer prompts for writes to `.claude/skills/`, `.claude/agents/`, and `.claude/commands/`
- **Improved**: `/terminal-setup` now enables iTerm2's "Applications in terminal may access clipboard" for `/copy` in tmux
- **Improved**: MCP servers that hit a transient startup error now auto-retry up to 3 times
- **Improved**: Terminal tab session title is now generated in your configured `language` setting
- **Improved**: Claude.ai connectors with the same upstream URL are now deduplicated
- **Improved**: LSP diagnostic summaries now expand on click/ctrl+o and show the expand hint
- **Improved**: OpenTelemetry: added `stop_reason`, `gen_i.response.finish_reasons`, and `user_system_prompt` (gated behind `OTEL_LOG_USER_PROMPTS`)
- **[VSCode]**: `/context` now opens a native token usage dialog; voice dictation respects `accessibility.voice.speechLanguage`
- **Fixed**: Unbounded memory growth (multi-GB RSS) when processing many images in a session
- **Fixed**: `/usage` leaking up to ~2GB of memory on machines with large transcript histories
- **Fixed**: Memory leak when long-running tools fail to emit a clear progress event
- **Fixed**: Bash tool becoming permanently unusable when the start directory is deleted or moved mid-session
- **Fixed**: `--resume` crashing on startup in external builds
- **Fixed**: `--resume` failing on large sessions when a transcript line was corrupted by an unclean shutdown
- **Fixed**: `thinking.type.enabled is not supported` error with Bedrock application inference profile ARNs
- **Fixed**: Microsoft 365 MCP OAuth failing with duplicate or unsupported `prompt` parameter
- **Fixed**: Scrollback duplication when pressing Ctrl+L in non-fullscreen mode on tmux, GNOME Terminal, Windows Terminal, Konsole
- **Fixed**: claude.ai MCP connectors silently disappearing on transient auth error at startup
- **Fixed**: "Always allow" rules for built-in tools in remote sessions not surviving worker restarts
- **Fixed**: `NO_PROXY` not respected for all HTTP clients when set via `managed-settings.json` on native build
- **Fixed**: Managed settings approval prompt exiting the session even when accepted

---

### v2.1.120 (2026-04-24)

> Windows no longer requires Git Bash, claude ultrareview CI subcommand, ${CLAUDE_EFFORT} in skills, many bug fixes.

- **New**: Windows: Git for Windows (Git Bash) is no longer required: when absent, Claude Code uses PowerShell as the shell tool
- **New**: `claude ultrareview [target]` subcommand to run `/ultrareview` non-interactively from CI or scripts; `--json` for raw output; exits 0 on completion or 1 on failure
- **New**: Skills can reference the current effort level with `${CLAUDE_EFFORT}` in their content
- **New**: `AI_AGENT` environment variable set for subprocesses so `gh` can attribute traffic to Claude Code
- **Improved**: Faster session start when many claude.ai connectors are configured but not authorized
- **Improved**: `claude plugin validate` now accepts `$schema`, `version`, and `description` at the top level of `marketplace.json`
- **Improved**: Auto-compact in auto mode now displays `auto` (lowercase) instead of a misleading token value
- **Improved**: Spinner tips recommending the desktop app or creating skills/agents are hidden when you already have them
- **Improved**: Show a "use PgUp/PgDn to scroll" hint when the terminal sends arrow keys instead of scroll events
- **Fixed**: Pressing Esc during a stdio MCP tool call closing the entire server connection (regression in 2.1.105)
- **Fixed**: `/rewind` and other interactive overlays not responding to keyboard input after `--resume`
- **Fixed**: Terminal scrollback duplication in non-fullscreen mode (resize, dialog dismiss, long sessions)
- **Fixed**: `DISABLE_TELEMETRY` / `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` not suppressing usage metrics telemetry for API and enterprise users
- **Fixed**: False-positive "Dangerous rm operation" permission prompts in auto mode for multi-line bash with pipe and redirect
- **Fixed**: Long selection menus clipping below the terminal in fullscreen mode
- **Fixed**: Write tool output collapsing instead of expanding when clicking "+N lines" in fullscreen
- **Fixed**: Slash command picker jumping while typing; highlight now only matches contiguous substrings
- **Fixed**: `/plugin` marketplace failing to load when one entry uses an unrecognized source format
- **Fixed**: `find` in the Bash tool exhausting open file descriptors on large directory trees, causing host-wide crashes (macOS/Linux native builds)
- **[VSCode]**: `/usage` now opens the native Account & Usage dialog; voice dictation respects the `language` setting

---

### v2.1.119 (2026-04-24)

> /config settings persist to settings.json with override precedence, --from-pr supports GitLab/Bitbucket/GitHub Enterprise, agent frontmatter improvements, security fix for blockedMarketplaces, 30+ bug fixes.

- **New**: `/config` settings (theme, editor mode, verbose, etc.) now persist to `~/.claude/settings.json` and participate in project/local/policy override precedence
- **New**: `prUrlTemplate` setting to point the footer PR badge at a custom code-review URL instead of github.com
- **New**: `CLAUDE_CODE_HIDE_CWD` environment variable to hide the working directory in the startup logo
- **New**: `--from-pr` now accepts GitLab merge-request, Bitbucket pull-request, and GitHub Enterprise PR URLs
- **Improved**: `--print` mode now honors the agent's `tools:` and `disallowedTools:` frontmatter, matching interactive-mode behavior
- **Improved**: `--agent <name>` now honors the agent definition's `permissionMode` for built-in agents
- **Improved**: PowerShell tool commands can now be auto-approved in permission mode, matching Bash behavior
- **Improved**: `PostToolUse` and `PostToolUseFailure` hook inputs now include `duration_ms` (tool execution time, excluding permission prompts and PreToolUse hooks)
- **Improved**: Subagent and SDK MCP server reconfiguration now connects servers in parallel instead of serially
- **Improved**: Plugins pinned by another plugin's version constraint now auto-update to the highest satisfying git tag
- **Improved**: Vim mode: Esc in INSERT no longer pulls a queued message back into the input; press Esc again to interrupt
- **Improved**: Slash command suggestions now highlight the characters that matched your query; picker wraps long descriptions instead of truncating
- **Improved**: `owner/repo#N` shorthand links now use your git remote's host instead of always pointing at github.com
- **Security**: `blockedMarketplaces` now correctly enforces `hostPattern` and `pathPattern` entries
- **Fixed**: Pasting CRLF content (Windows clipboards, Xcode console) inserting an extra blank line between every line
- **Fixed**: Glob and Grep tools disappearing on native macOS/Linux builds when Bash tool is denied via permissions
- **Fixed**: Scrolling up in fullscreen mode snapping back to the bottom every time a tool finishes
- **Fixed**: Auto mode overriding plan mode with conflicting "Execute immediately" instructions
- **Fixed**: `Agent` tool with `isolation: "worktree"` reusing stale worktrees from prior sessions
- **Fixed**: `TaskList` returning tasks in arbitrary filesystem order instead of sorted by ID
- **Fixed**: `/plan` and `/plan open` not acting on the existing plan when entering plan mode
- **Fixed**: Skills invoked before auto-compaction being re-executed against the next user message
- **Fixed**: Verbose output setting not persisting after restart; disabled MCP servers appearing as "failed" in `/status`
- **Fixed**: `${ENV_VAR}` placeholders in `headers` for HTTP/SSE/WebSocket MCP servers not being substituted
- **Fixed**: MCP OAuth `--client-secret` not sent during token exchange for `client_secret_post` servers
- **Fixed**: `/skills` Enter key closing dialog instead of pre-filling `/<skill-name>` in the prompt
- **Fixed**: Spurious "GitHub API rate limit exceeded" hints from PR titles mentioning "rate limit"
- **Fixed**: Async `PostToolUse` hooks emitting no response writing empty entries to session transcript
- **Fixed**: `@`-file Tab completion replacing the entire prompt when used inside a slash command with an absolute path

### v2.1.118 (2026-04-23)

> Vim visual mode, /usage merging /cost+/stats, custom named themes, hooks invoke MCP tools directly, many bug fixes.

- **New**: Vim visual mode (`v`) and visual-line mode (`V`) with selection, operators (d, y, c, >, <), and visual feedback
- **New**: `/cost` and `/stats` merged into `/usage`: both old commands remain as typing shortcuts that open the relevant tab
- **New**: Create and switch between named custom themes from `/theme`, or hand-edit JSON files in `~/.claude/themes/`; plugins can ship themes via a `themes/` directory
- **New**: Hooks can now invoke MCP tools directly via `type: "mcp_tool"` in hook configuration
- **New**: `DISABLE_UPDATES` env var completely blocks all update paths including manual `claude update` (stricter than `DISABLE_AUTOUPDATER`)
- **New**: WSL on Windows can inherit Windows-side managed settings via `wslInheritsWindowsSettings` policy key
- **Improved**: Auto mode `"$defaults"` sentinel: include in `autoMode.allow`, `autoMode.soft_deny`, or `autoMode.environment` to add custom rules alongside built-in list instead of replacing it
- **Improved**: "Don't ask again" option added to auto mode opt-in prompt
- **Improved**: `--continue`/`--resume` now find sessions that added the current directory via `/add-dir`
- **Improved**: `/color` syncs the session accent color to claude.ai/code when Remote Control is connected
- **Improved**: `/model` picker now honors `ANTHROPIC_DEFAULT_*_MODEL_NAME`/`_DESCRIPTION` overrides when using a custom `ANTHROPIC_BASE_URL` gateway
- **Improved**: `claude plugin tag` to create release git tags for plugins with version validation
- **Improved**: Auto-update skip due to version constraints now appears in `/doctor` and `/plugin` Errors tab
- **Fixed**: `/mcp` menu hiding OAuth Authenticate/Re-authenticate for servers with `headersHelper`, and HTTP/SSE servers stuck in "needs authentication" after a transient 401
- **Fixed**: MCP OAuth tokens with no `expires_in` in response requiring re-authentication every hour
- **Fixed**: MCP step-up authorization silently refreshing instead of prompting when `insufficient_scope` 403 names a scope already held
- **Fixed**: macOS keychain race where concurrent token refresh could overwrite a freshly-refreshed OAuth token
- **Fixed**: Credential save crash on Linux/Windows corrupting `~/.claude/.credentials.json`
- **Fixed**: `/login` having no effect in sessions launched with `CLAUDE_CODE_OAUTH_TOKEN` env var
- **Fixed**: Agent-type hooks failing with "Messages are required for agent hooks" for non-Stop events
- **Fixed**: `prompt` hooks re-firing on tool calls made by an agent-hook verifier subagent
- **Fixed**: `/fork` writing full parent conversation to disk per fork: now writes a pointer and hydrates on read
- **Fixed**: Alt+K / Alt+X / Alt+^ / Alt+_ freezing keyboard input
- **Fixed**: `plugin install` on an already-installed plugin not re-resolving a dependency at wrong version
- **Fixed**: Subagents resumed via `SendMessage` not restoring their explicit `cwd`

### v2.1.117 (2026-04-22)

> Default effort now `high` for Pro/Max on Opus 4.6 + Sonnet 4.6, native bfs/ugrep on macOS/Linux, Opus 4.7 1M context fix, /model persistence, 15+ bug fixes.

- **Changed**: Default effort level changed to `high` for Pro/Max subscribers on Opus 4.6 and Sonnet 4.6 (was `medium`)
- **Fixed**: Opus 4.7 sessions were computing `/context` percentage against a 200K window instead of the native 1M: causing inflated percentages and premature autocompact
- **New**: Native macOS/Linux builds now use embedded `bfs` (search) and `ugrep` (grep) replacing the Glob/Grep tools: faster without an extra tool round-trip (Windows and npm-installed builds unchanged)
- **Improved**: `/model` selections now persist across restarts even when the project pins a different model; startup header shows when the active model comes from a project or managed-settings pin
- **Improved**: `/resume` now offers to summarize stale, large sessions before re-reading them (matching existing `--resume` behavior)
- **Improved**: Faster startup when both local and claude.ai MCP servers are configured (concurrent connect now default)
- **Improved**: `plugin install` on an already-installed plugin now installs any missing dependencies instead of stopping at "already installed"; dependency errors say "not installed" with an install hint
- **Improved**: `cleanupPeriodDays` retention sweep now also covers `~/.claude/tasks/`, `~/.claude/shell-snapshots/`, and `~/.claude/backups/`
- **Improved**: Agent frontmatter `mcpServers` are now loaded for main-thread agent sessions via `--agent`
- **Improved**: OpenTelemetry `user_prompt` events now include `command_name` and `command_source` for slash commands; cost/token/API events include `effort` attribute when supported
- **Fixed**: Plain-CLI OAuth sessions dying with "Please run /login" when access token expires mid-session: token now refreshed reactively on 401
- **Fixed**: `WebFetch` hanging on very large HTML pages (truncates input before HTML-to-markdown conversion)
- **Fixed**: Crash when a proxy returns HTTP 204 No Content
- **Fixed**: `/login` having no effect when launched with `CLAUDE_CODE_OAUTH_TOKEN` env var and that token expires
- **Fixed**: Prompt-input undo (`Ctrl+_`) doing nothing immediately after typing, and skipping a state on each undo step
- **Fixed**: `NO_PROXY` not being respected for remote API requests when running under Bun
- **Fixed**: Bedrock application-inference-profile requests failing with 400 when backed by Opus 4.7 with thinking disabled

### v2.1.116 (2026-04-21)

> Regression fix release: ends the six-week Triple Harness Incident (Mar 4–Apr 20, 2026). Also: /resume up to 67% faster on large sessions, inline thinking progress spinner, sandbox security fix, many bug fixes.

- **Regression fix**: All three harness-level changes responsible for the six-week quality regression (effort defaults, thinking-budget clear, verbosity instruction) are reverted or fixed in this release: see [Triple Harness Incident](./known-issues.md#triple-harness-incident-effort-thinking-tokens-verbosity-mar-apr-2026) for the full timeline
- **Improved**: `/resume` is up to 67% faster on sessions 40MB+ and handles sessions with many dead-fork entries more efficiently
- **Improved**: Faster MCP startup when multiple stdio servers are configured; `resources/templates/list` is deferred to the first `@`-mention
- **Improved**: Smoother fullscreen scrolling in VS Code, Cursor, and Windsurf; `/terminal-setup` now configures the editor's scroll sensitivity
- **Improved**: Thinking spinner shows inline progress ("still thinking", "thinking more", "almost done thinking") replacing the separate hint row
- **Improved**: `/config` search now matches option values (e.g., searching "vim" finds the Editor mode setting)
- **Improved**: `/doctor` can now be opened while Claude is responding, without waiting for the current turn to finish
- **Improved**: `/reload-plugins` and background plugin auto-update now auto-install missing dependencies from already-added marketplaces
- **Improved**: Bash tool surfaces a hint when `gh` commands hit GitHub's API rate limit, so agents can back off instead of retrying
- **Improved**: Usage tab shows 5-hour and weekly usage immediately and no longer fails when the usage endpoint is rate-limited
- **Improved**: Agent frontmatter `hooks:` now fire when running as a main-thread agent via `--agent`
- **Improved**: Slash command menu shows "No commands match" when filter has zero results, instead of disappearing
- **Security**: Sandbox auto-allow no longer bypasses the dangerous-path safety check for `rm`/`rmdir` targeting `/`, `$HOME`, or other critical system directories
- **Fixed**: Devanagari and other Indic scripts rendering with broken column alignment in the terminal UI
- **Fixed**: `Ctrl+-` not triggering undo in terminals using the Kitty keyboard protocol (iTerm2, Ghostty, kitty, WezTerm, Windows Terminal)
- **Fixed**: `Cmd+Left/Right` not jumping to line start/end in Kitty protocol terminals (Warp fullscreen, kitty, Ghostty, WezTerm)
- **Fixed**: `Ctrl+Z` hanging the terminal when Claude Code is launched via a wrapper process (e.g., `npx`, `bun run`)
- **Fixed**: Scrollback duplication in inline mode where resizing the terminal or large output bursts would repeat earlier conversation history
- **Fixed**: Modal search dialogs overflowing the screen at short terminal heights, hiding the search box and keyboard hints
- **Fixed**: Scattered blank cells and disappearing composer chrome in the VS Code integrated terminal during scrolling
- **Fixed**: Intermittent API 400 error related to cache control TTL ordering that could occur when a parallel request completed during request setup
- **Fixed**: `/branch` rejecting conversations with transcripts larger than 50MB
- **Fixed**: `/resume` silently showing an empty conversation on large session files instead of reporting the load error
- **Fixed**: `/plugin` Installed tab showing the same item twice when it appears under Needs attention or Favorites
- **Fixed**: `/update` and `/tui` not working after entering a worktree mid-session

---

### v2.1.114 (2026-04-18)

> Fixed crash in permission dialog when an agent teams teammate requested tool permission.

- **Fixed**: Crash in the permission dialog when an agent teams teammate requested tool permission

---

### v2.1.113 (2026-04-18)

> Native Claude Code binary spawning, sandbox.network.deniedDomains setting, security hardening, many bug fixes.

- **New**: CLI now spawns a native Claude Code binary via a per-platform optional dependency instead of bundled JavaScript
- **New**: `sandbox.network.deniedDomains` setting: block specific domains even when a broader `allowedDomains` wildcard would otherwise permit them
- **Improved**: Fullscreen mode: `Shift+↑/↓` now scrolls the viewport when extending a selection past the visible edge
- **Improved**: `Ctrl+A` and `Ctrl+E` now move to the start/end of the current logical line in multiline input (readline behavior)
- **Improved**: Windows: `Ctrl+Backspace` now deletes the previous word
- **Improved**: Long URLs in responses and bash output stay clickable when they wrap across lines (in terminals with OSC 8 hyperlinks)
- **Improved**: `/loop`: pressing Esc now cancels pending wakeups; wakeups display as "Claude resuming /loop wakeup" for clarity
- **Improved**: `/extra-usage` now works from Remote Control (mobile/web) clients
- **Improved**: Remote Control clients can now query `@`-file autocomplete suggestions
- **Improved**: `/ultrareview`: faster launch with parallelized checks, diffstat in the launch dialog, animated launching state
- **Improved**: Subagents that stall mid-stream now fail with a clear error after 10 minutes instead of hanging silently
- **Improved**: Bash tool: multi-line commands whose first line is a comment now show the full command in the transcript, closing a UI-spoofing vector
- **Improved**: Running `cd <current-directory> && git …` no longer triggers a permission prompt when the `cd` is a no-op
- **Security**: On macOS, `/private/{etc,var,tmp,home}` paths are now treated as dangerous removal targets under `Bash(rm:*)` allow rules
- **Security**: Bash deny rules now match commands wrapped in `env`/`sudo`/`watch`/`ionice`/`setsid` and similar exec wrappers
- **Security**: `Bash(find:*)` allow rules no longer auto-approve `find -exec`/`-delete`
- **Fixed**: MCP concurrent-call timeout handling where a message for one tool call could silently disarm another call's watchdog
- **Fixed**: Cmd-backspace / `Ctrl+U` to once again delete from the cursor to the start of the line
- **Fixed**: Markdown tables breaking when a cell contains an inline code span with a pipe character
- **Fixed**: Session recap auto-firing while composing unsent text in the prompt
- **Fixed**: `/copy` "Full response" not aligning markdown table columns for pasting into GitHub, Notion, or Slack
- **Fixed**: Messages typed while viewing a running subagent hidden from its transcript and misattributed to the parent AI
- **Fixed**: `Bash dangerouslyDisableSandbox` running commands outside the sandbox without a permission prompt
- **Fixed**: `/effort auto` confirmation now says "Effort level set to max" to match the status bar label
- **Fixed**: The "copied N chars" toast overcounting emoji and other multi-code-unit characters
- **Fixed**: `/insights` crashing with `EBUSY` on Windows
- **Fixed**: Exit confirmation dialog mislabeling one-shot scheduled tasks as recurring: now shows a countdown
- **Fixed**: Slash/@ completion menu not sitting flush against the prompt border in fullscreen mode
- **Fixed**: `CLAUDE_CODE_EXTRA_BODY output_config.effort` causing 400 errors on subagent calls to models without effort support and on Vertex AI
- **Fixed**: Prompt cursor disappearing when `NO_COLOR` is set
- **Fixed**: `ToolSearch` ranking so pasted MCP tool names surface the actual tool instead of description-matching siblings
- **Fixed**: Compacting a resumed long-context session failing with "Extra usage is required for long context requests"
- **Fixed**: `plugin install` succeeding when a dependency version conflicts with an already-installed plugin: now reports `range-conflict`
- **Fixed**: "Refine with Ultraplan" not showing the remote session URL in the transcript
- **Fixed**: SDK image content blocks that fail to process crashing the session: now degrade to a text placeholder
- **Fixed**: Remote Control sessions not streaming subagent transcripts
- **Fixed**: Remote Control sessions not being archived when Claude Code exits
- **Fixed**: `thinking.type.enabled is not supported` 400 error when using Opus 4.7 via a Bedrock Application Inference Profile ARN

---

### v2.1.111 (2026-04-16)

> Claude Opus 4.7 xhigh effort level, /ultrareview cloud code review, /less-permission-prompts skill, Auto mode for Max subscribers.

- **New**: Claude Opus 4.7 `xhigh` effort level: between `high` and `max`; available via `/effort`, `--effort`, and the model picker; other models fall back to `high`
- **New**: Auto mode for Max subscribers on Opus 4.7: no longer requires `--enable-auto-mode`
- **New**: `/ultrareview` skill: runs comprehensive code review in the cloud using parallel multi-agent analysis; invoke without arguments for current branch, or `/ultrareview <PR#>` for a specific GitHub PR
- **New**: `/less-permission-prompts` skill: scans transcripts for common read-only Bash and MCP tool calls, proposes a prioritized allowlist for `.claude/settings.json`
- **New**: "Auto (match terminal)" theme option: follows your terminal's dark/light mode; selectable via `/theme`
- **New**: `/effort` opens an interactive slider when called without arguments; arrow-key navigation + Enter to confirm
- **Improved**: Plan files now named after your prompt (e.g. `fix-auth-race-snug-otter.md`) instead of purely random words
- **Improved**: Read-only bash commands with glob patterns (e.g. `ls *.ts`) and commands starting with `cd <project-dir> &&` no longer trigger a permission prompt
- **Improved**: `/setup-vertex` and `/setup-bedrock` show the actual `settings.json` path when `CLAUDE_CONFIG_DIR` is set, seed model candidates from existing pins on re-run, offer a "with 1M context" option
- **Improved**: `/skills` menu now supports sorting by estimated token count: press `t` to toggle
- **Improved**: `Ctrl+U` clears the entire input buffer (`Ctrl+Y` restores); `Ctrl+L` forces full screen redraw
- **Improved**: Typo suggestions for near-miss `claude <word>` invocations (e.g. `claude udpate` → "Did you mean `claude update`?")
- **Improved**: Headless `--output-format stream-json` includes `plugin_errors` on the init event; `OTEL_LOG_RAW_API_BODIES` env var emits full API bodies as OpenTelemetry log events
- **Fixed**: Terminal display tearing (random characters, drifting input) in iTerm2 + tmux setups when terminal notifications are sent
- **Fixed**: `@` file suggestions re-scanning entire project on every turn in non-git directories; only config files shown in freshly-initialized git repos with no tracked files
- **Fixed**: LSP diagnostics from before an edit appearing after it, causing model to re-read already-edited files
- **Fixed**: Tab-completing `/resume` immediately resuming an arbitrary titled session instead of showing the session picker
- **Fixed**: `/clear` dropping the session name set by `/rename`, causing statusline to lose `session_name`
- **Fixed**: Claude calling non-existent `commit` skill showing "Unknown skill: commit" for users without a custom `/commit` command
- **Fixed**: 429 rate-limit errors on Bedrock/Vertex/Foundry incorrectly referencing status.claude.com
- **Fixed**: Multiple additional issues: bare URLs unclickable when terminal wraps them across lines, feedback surveys appearing back-to-back, Windows `CLAUDE_ENV_FILE` and SessionStart hook env files now apply, drive-letter path permission rules correctly root-anchored
- **Fixed**: Plugin error handling improvements: dependency errors distinguish conflicting/invalid/overly complex version requirements; stale resolved versions after `plugin update`; `plugin install` recovers from interrupted installs
- **Reverted**: v2.1.110 cap on non-streaming fallback retries: it traded long waits for more outright failures during API overload

---

### v2.1.110 (2026-04-16)

> /tui fullscreen command, push notification tool, --resume resurrects scheduled tasks, /focus command, 30+ bug fixes.

- **New**: `/tui` command and `tui` setting: run `/tui fullscreen` to switch to flicker-free rendering within the same conversation
- **New**: Push notification tool (`PushNotification`): Claude can send mobile push notifications when Remote Control and "Push when Claude decides" config are enabled
- **New**: `--resume`/`--continue` now resurrects unexpired scheduled tasks
- **New**: `/focus` command: focus view is now toggled separately; `Ctrl+O` reverts to toggling between normal and verbose transcript only
- **New**: `autoScrollEnabled` config: disable conversation auto-scroll in fullscreen mode
- **New**: Option to show Claude's last response as commented context in the `Ctrl+G` external editor (enable via `/config`)
- **Improved**: `/plugin` Installed tab: items needing attention and favorites appear at the top; disabled items hidden behind a fold; `f` to favorite
- **Improved**: `/doctor` warns when an MCP server is defined in multiple config scopes with different endpoints
- **Improved**: Session recap now enabled for users with telemetry disabled (Bedrock, Vertex, Foundry, `DISABLE_TELEMETRY`); opt out via `/config` or `CLAUDE_CODE_ENABLE_AWAY_SUMMARY=0`
- **Improved**: Write tool informs the model when you edit proposed content in the IDE diff before accepting; Bash tool enforces documented maximum timeout
- **Fixed**: MCP tool calls hanging indefinitely when server connection drops mid-response on SSE/HTTP transports
- **Fixed**: Non-streaming fallback retries causing multi-minute hangs when API is unreachable
- **Fixed**: `PermissionRequest` hooks returning `updatedInput` not being re-checked against `permissions.deny` rules; `setMode:'bypassPermissions'` now respects `disableBypassPermissionsMode`
- **Fixed**: `PreToolUse` hook `additionalContext` dropped when the tool call fails
- **Fixed**: stdio MCP servers that print stray non-JSON lines to stdout being disconnected on first stray line (regression in 2.1.105)
- **Fixed**: Headless/SDK auto-title firing an extra Haiku request when `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` or `CLAUDE_CODE_DISABLE_TERMINAL_TITLE` is set
- **Fixed**: Garbled startup rendering in macOS Terminal.app and other terminals without synchronized output support
- **Security**: Hardened "Open in editor" actions against command injection from untrusted filenames
- **Fixed**: Multiple additional issues: high CPU usage in fullscreen, dropped keystrokes after relaunch, `/skills` menu not scrolling, Remote Control session renames not persisting, session cleanup not removing subagent transcripts

---

### v2.1.109 (2026-04-15)

> Improved extended-thinking indicator with a rotating progress hint.

- **Improved**: Extended-thinking indicator now shows a rotating progress hint for better visibility during long thinking phases

---

### v2.1.108 (2026-04-15)

> 1-hour prompt cache TTL option, /recap session context feature, built-in slash commands discoverable via Skill tool, /undo alias for /rewind.

- **New**: `ENABLE_PROMPT_CACHING_1H` env var: opt into 1-hour prompt cache TTL on API key, Bedrock, Vertex, and Foundry (`ENABLE_PROMPT_CACHING_1H_BEDROCK` deprecated but still honored); `FORCE_PROMPT_CACHING_5M` to force 5-minute TTL
- **New**: `/recap` feature: provides context when returning to a session after a break; configurable in `/config`; force with `CLAUDE_CODE_ENABLE_AWAY_SUMMARY` if telemetry disabled
- **New**: Model can now discover and invoke built-in slash commands like `/init`, `/review`, `/security-review` via the Skill tool
- **New**: `/undo` is now an alias for `/rewind`
- **New**: "verbose" indicator when viewing the detailed transcript (`Ctrl+O`)
- **New**: Startup warning when prompt caching is disabled via `DISABLE_PROMPT_CACHING*` environment variables
- **Improved**: `/model` now warns before switching models mid-conversation (next response re-reads full history uncached)
- **Improved**: `/resume` picker defaults to sessions from the current directory; press `Ctrl+A` to show all projects
- **Improved**: Error messages distinguish server rate limits from plan usage limits; 5xx/529 errors link to status.claude.com; unknown slash commands suggest closest match
- **Improved**: Memory footprint for file reads, edits, and syntax highlighting reduced by loading language grammars on demand
- **Fixed**: Paste not working in the `/login` code prompt (regression in 2.1.105)
- **Fixed**: `DISABLE_TELEMETRY` subscribers falling back to 5-minute prompt cache TTL instead of 1 hour
- **Fixed**: Bash tool producing no output when `CLAUDE_ENV_FILE` (e.g. `~/.zprofile`) ends with a `#` comment line
- **Fixed**: `--resume <session-id>` losing session's custom name and color set via `/rename`
- **Fixed**: Diacritical marks (accents, umlauts, cedillas) being dropped from responses when `language` setting is configured
- **Fixed**: `--teleport` and `--resume <id>` precondition errors (dirty git tree, session not found) exiting silently

---

### v2.1.107 (2026-04-14)

> Show thinking hints sooner during long operations.

- **Improved**: Thinking hints now appear sooner during long operations for better real-time feedback

---

### v2.1.105 (2026-04-13)

> EnterWorktree path parameter, PreCompact hook blocking, plugin background monitors, /proactive alias, WebFetch strips CSS/JS, /doctor with status icons and f-to-fix, and multiple bug fixes.

- **New**: `path` parameter on `EnterWorktree` tool: switch into an existing worktree of the current repository
- **New**: PreCompact hook support: hooks can block compaction by exiting with code 2 or returning `{"decision":"block"}`
- **New**: Background monitor support for plugins via a top-level `monitors` manifest key: auto-arms at session start or on skill invoke
- **New**: `/proactive` is now an alias for `/loop`
- **Improved**: Stalled API streams now abort after 5 minutes of no data and retry non-streaming instead of hanging indefinitely
- **Improved**: Network error messages show retry immediately instead of a silent spinner
- **Improved**: `/doctor` layout with status icons; press `f` to have Claude fix reported issues
- **Improved**: `WebFetch` strips `<style>` and `<script>` contents: CSS-heavy pages no longer exhaust content budget before reaching actual text
- **Improved**: Skill description listing cap raised from 250 to 1,536 characters; startup warning when descriptions are truncated
- **Improved**: Stale agent worktree cleanup now removes worktrees whose PR was squash-merged
- **Fixed**: Images attached to queued messages (sent while Claude is working) being dropped
- **Fixed**: Screen going blank when prompt input wraps to second line in long conversations
- **Fixed**: `/model` picker on Bedrock in non-US regions persisting invalid `us.*` model IDs when inference profile discovery is in-flight
- **Fixed**: 429 rate-limit errors showing raw JSON dump instead of clean message for API-key, Bedrock, and Vertex users
- **Fixed**: MCP tools missing on first turn of headless/remote-trigger sessions when MCP servers connect asynchronously
- **Fixed**: Various crash and `/resume` failures including malformed text blocks and `/help` layout at short terminal heights
- **Fixed**: `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` in one project settings permanently disabling usage metrics for all projects

---

### v2.1.101 (2026-04-10)

> /team-onboarding command for teammate ramp-up, OS CA certificate store trusted by default for enterprise TLS proxies, /ultraplan auto-creates cloud environment, and 40+ bug fixes including --resume context loss, Bedrock SigV4 auth, sub-agent worktree file access, and Grep ENOENT self-heal.

- **New**: `/team-onboarding` command: generates a teammate ramp-up guide from your local Claude Code usage patterns
- **New**: OS CA certificate store is now trusted by default: enterprise TLS proxies work without extra config; set `CLAUDE_CODE_CERT_STORE=bundled` to revert to bundled CAs only
- **New**: `/ultraplan` and other remote-session features now auto-create a default cloud environment instead of requiring web setup first
- **Improved**: `claude -p --resume <name>` now accepts session titles set via `/rename` or `--name`
- **Improved**: Unrecognized hook event names in `settings.json` no longer cause the entire file to be ignored
- **Improved**: Rate-limit retry messages show which limit was hit and when it resets (instead of opaque countdown)
- **Improved**: Brief mode retries once when Claude responds with plain text instead of a structured message
- **Fixed**: `--resume`/`--continue` losing conversation context on large sessions when the loader anchored on a dead-end branch
- **Fixed**: Bedrock SigV4 authentication failing with 403 when `ANTHROPIC_AUTH_TOKEN`, `apiKeyHelper`, or `ANTHROPIC_CUSTOM_HEADERS` set an Authorization header
- **Fixed**: Sub-agents running in isolated worktrees denied Read/Edit access to files inside their own worktree
- **Fixed**: `RemoteTrigger` tool's `run` action sending an empty body and being rejected by the server
- **Fixed**: Grep tool ENOENT when the embedded ripgrep binary path becomes stale (VS Code extension auto-update, macOS App Translocation): now falls back to system `rg` and self-heals mid-session
- **Fixed**: Hardcoded 5-minute request timeout aborting slow backends (local LLMs, extended thinking, slow gateways) regardless of `API_TIMEOUT_MS`
- **Fixed**: Command injection vulnerability in POSIX `which` fallback used by LSP binary detection
- **Fixed**: `permissions.deny` rules not overriding a PreToolUse hook's `permissionDecision: "ask"`
- **Fixed**: Memory leak where long sessions retained dozens of historical copies of the message list in the virtual scroller
- **Fixed**: `/btw` writing a full conversation copy to disk on every use

### v2.1.98 (2026-04-10)

> Vertex AI interactive setup wizard, Monitor tool for background script streaming, major Bash security hardening (8+ permission bypasses fixed), and subprocess PID namespace sandboxing.

- **New**: Interactive Vertex AI setup wizard from the login screen (select "3rd-party platform"): guides through GCP authentication, project and region configuration, credential verification, and model pinning
- **New**: Monitor tool for streaming events from background scripts
- **New**: `CLAUDE_CODE_PERFORCE_MODE` env var: Edit/Write/NotebookEdit fail on read-only files with a `p4 edit` hint instead of silently overwriting
- **New**: Subprocess sandboxing with PID namespace isolation on Linux when `CLAUDE_CODE_SUBPROCESS_ENV_SCRUB` is set; `CLAUDE_CODE_SCRIPT_CAPS` env var to limit per-session script invocations
- **New**: `--exclude-dynamic-system-prompt-sections` flag in print mode for improved cross-user prompt caching
- **New**: W3C `TRACEPARENT` env var injected into Bash tool subprocesses when OTEL tracing is enabled
- **New**: LSP: Claude Code now identifies itself via `clientInfo` in the initialize request
- **Security (Bash)**: Fixed permission bypass where backslash-escaped flags could be auto-allowed as read-only and execute arbitrary code
- **Security (Bash)**: Fixed compound commands bypassing forced permission prompts in auto and bypass-permissions modes
- **Security (Bash)**: Fixed read-only commands with unknown env-var prefixes not prompting (only `LANG`, `TZ`, `NO_COLOR`, etc. are now safe-listed)
- **Security (Bash)**: Fixed `/dev/tcp/...` and `/dev/udp/...` redirects not prompting
- **Security (Bash)**: Fixed `grep -f FILE` / `rg -f FILE` not prompting when reading pattern files outside the working directory
- **Fixed**: Stalled streaming responses timing out instead of falling back to non-streaming mode
- **Fixed**: `--dangerously-skip-permissions` silently downgraded to accept-edits mode after approving a protected-path Bash write
- **Fixed**: Managed-settings allow rules remaining active after admin removal until process restart
- **Fixed**: `permissions.additionalDirectories` changes not applying mid-session; `--add-dir` access unaffected by removal
- **Fixed**: MCP OAuth `oauth.authServerMetadataUrl` not honored on token refresh: fixes ADFS and similar IdPs
- **Fixed**: 429 retries burning all attempts in ~13s with small `Retry-After`: exponential backoff now applies as minimum
- **Fixed**: Capital letters dropped to lowercase in xterm/VS Code integrated terminal with kitty keyboard protocol active
- **Fixed**: macOS text replacements deleting trigger word instead of inserting substitution
- **Fixed**: Agent team members not inheriting leader's permission mode with `--dangerously-skip-permissions`
- **Fixed**: `CLAUDE_CODE_MAX_CONTEXT_TOKENS` now honors `DISABLE_COMPACT`
- **Improved**: `/agents` with tabbed layout: Running tab shows live subagents, Library tab adds Run and View actions
- **Improved**: `/resume` filter hint labels; project/worktree/branch names in filter indicator
- **Improved**: Accept Edits mode auto-approves filesystem commands prefixed with safe env vars or process wrappers
- **Improved**: Write tool diff computation 60% faster on files with tabs/`&`/`$`

### v2.1.97 (2026-04-09)

> Major bug-fix release with 30+ fixes across NO_FLICKER mode, /resume, permissions, and MCP: plus focus view toggle and status line enhancements.

- **New**: Focus view toggle (`Ctrl+O`) in NO_FLICKER mode: shows prompt, one-line tool summary with edit diffstats, and final response
- **New**: `refreshInterval` status line setting: re-runs the status line command every N seconds
- **New**: `workspace.git_worktree` field added to status line JSON input, populated when inside a linked git worktree
- **New**: `● N running` indicator in `/agents` next to agent types with live subagent instances
- **New**: Syntax highlighting for Cedar policy files (`.cedar`, `.cedarpolicy`)
- **Fixed (permissions)**: `--dangerously-skip-permissions` silently downgraded to accept-edits mode after approving a write to a protected path
- **Fixed (permissions)**: Permission rules with names matching JS prototype properties (e.g. `toString`) causing `settings.json` to be silently ignored
- **Fixed (permissions)**: Managed-settings allow rules remaining active after admin removal until process restart
- **Fixed (permissions)**: `permissions.additionalDirectories` changes not applying mid-session; removing a dir now correctly revokes access without affecting `--add-dir` entries
- **Fixed (MCP)**: HTTP/SSE connections accumulating ~50 MB/hr of unreleased buffers on reconnect
- **Fixed (MCP)**: OAuth `oauth.authServerMetadataUrl` not honored on token refresh after restart: fixes ADFS and similar IdPs
- **Fixed (rate limits)**: 429 retries burning all attempts in ~13 s when server returns small `Retry-After`: exponential backoff now applies as minimum
- **Fixed (rate limits)**: Rate-limit upgrade options disappearing after context compaction
- **Fixed (/resume)**: 6 fixes: `--resume <name>` opened uneditable, Ctrl+A wiped search, empty list swallowed navigation, task-status replaced conversation summary, cross-project staleness, file-edit diffs disappearing for files >10 KB
- **Fixed (transcript)**: `--resume` cache misses from attachment messages not saved; messages typed during Claude's response not persisted
- **Fixed (hooks)**: `Stop`/`SubagentStop` hooks failing on long sessions; hook evaluator API errors showing "JSON validation failed" instead of actual message
- **Fixed (subagents)**: Worktree isolation / `cwd:` override leaking working directory back to parent Bash tool
- **Fixed (compaction)**: Duplicate multi-MB subagent transcript files on prompt-too-long retries
- **Fixed (plugins)**: `claude plugin update` reporting "already at latest" for git-based marketplace plugins with newer remote commits; slash command picker breaking when plugin frontmatter `name` is a YAML boolean keyword
- **Fixed (NO_FLICKER, 15 fixes)**: Wrapped URL spaces, zellij scroll artifacts, MCP result hover crash, API retry memory leak, slow Windows Terminal mouse-wheel, custom status line hidden on terminals <24 rows, Shift+Enter/Alt+arrow in Warp, CJK text garbled on Windows copy, footer indicator wrapping, blockquote left bar across wrapped lines, transient context-low notification
- **Fixed (Bedrock)**: SigV4 auth failing when `AWS_BEARER_TOKEN_BEDROCK` / `ANTHROPIC_BEDROCK_BASE_URL` set to empty strings (as GitHub Actions does for unset inputs)
- **Improved**: Accept Edits mode auto-approves filesystem commands prefixed with safe env vars or process wrappers (e.g. `LANG=C rm foo`, `timeout 5 mkdir out`)
- **Improved**: Auto mode and bypass-permissions mode auto-approve sandbox network access prompts; `sandbox.network.allowMachLookup` now takes effect on macOS
- **Improved**: Pasted and attached images compressed to same token budget as Read tool images
- **Improved**: Slash command and `@`-mention completion now triggers after CJK sentence punctuation: Japanese/Chinese input no longer requires a space before `/` or `@`
- **Improved**: Bridge sessions show local git repo, branch, and working directory on the claude.ai session card
- **Improved**: Session transcript size reduced by skipping empty hook entries and capping stored pre-edit file copies; per-block entries now carry final token usage
- **Updated**: `/claude-api` skill covers Managed Agents alongside the Claude API

---

### v2.1.96 (2026-04-08)

> Hotfix release addressing a Bedrock authentication regression introduced in v2.1.94.

- **Fixed**: Bedrock requests failing with `403 "Authorization header is missing"` when using `AWS_BEARER_TOKEN_BEDROCK` or `CLAUDE_CODE_SKIP_BEDROCK_AUTH` (regression from v2.1.94)

---

### v2.1.94 (2026-04-07)

> Feature release adding Amazon Bedrock Mantle support, raising the default effort level for professional users, and improving plugin skill naming.

- **New**: Amazon Bedrock powered by Mantle support: set `CLAUDE_CODE_USE_MANTLE=1`
- **New**: Default effort level changed from medium to **high** for API-key, Bedrock/Vertex/Foundry, Team, and Enterprise users (control with `/effort`)
- **New**: Plugin skills declared via `"skills": ["./"]` now use frontmatter `name` instead of directory basename: stable naming across install methods
- **New**: Compact `Slacked #channel` header with clickable link for Slack MCP send-message tool calls
- **New**: `keep-coding-instructions` frontmatter field support for plugin output styles
- **New**: `hookSpecificOutput.sessionTitle` on `UserPromptSubmit` hooks for setting session title programmatically
- **Fixed**: Agents stuck after 429 rate-limit with long Retry-After: error surfaces immediately instead of silently waiting
- **Fixed**: Console login on macOS silently failing with "Not logged in" when login keychain is locked: error now surfaced with `claude doctor` fix guidance
- **Fixed**: Plugin skill hooks defined in YAML frontmatter being silently ignored
- **Fixed**: Scrollback showing duplicate diffs and blank pages in long-running sessions

---

### v2.1.92 (2026-04-04)

> Feature release adding interactive Bedrock wizard, fail-closed managed settings enforcement, and /cost per-model breakdown.

- **New**: Interactive Bedrock setup wizard from the login screen ("3rd-party platform"): step-by-step AWS auth, region config, credential verification, and model pinning
- **New**: `forceRemoteSettingsRefresh` policy setting: blocks CLI startup until managed settings are freshly fetched, exits with error if fetch fails (fail-closed enforcement)
- **New**: Per-model and cache-hit cost breakdown in `/cost` for subscription users
- **New**: `/release-notes` is now an interactive version picker
- **New**: Remote Control session names use hostname as default prefix (e.g. `myhost-graceful-unicorn`), overridable with `--remote-control-session-name-prefix`
- **New**: Pro users see a footer hint when returning after prompt cache expiry, estimating uncached tokens for next turn
- **Fixed**: Subagent spawning permanently failing with "Could not determine pane count" after tmux windows are killed or renumbered
- **Fixed**: API 400 error when extended thinking produced a whitespace-only text block alongside real content
- **Fixed**: Linux sandbox `apply-seccomp` helper now shipped in both npm and native builds: restores unix-socket blocking for sandboxed commands
- **Improved**: Write tool diff computation 60% faster for large files with tabs/`&`/`$`
- **Removed**: `/tag` command
- **Removed**: `/vim` command: toggle vim mode via `/config` → Editor mode

---

### v2.1.91 (2026-04-03)

> Maintenance release with MCP result size override, plugin executable support, and Edit tool token reduction.

- **New**: MCP tool result size override via `_meta["anthropic/maxResultSizeChars"]` annotation (up to 500K): large DB schemas and API payloads pass through without truncation
- **New**: `disableSkillShellExecution` setting: disable inline shell execution in skills, slash commands, and plugin commands
- **New**: Plugins can ship executables under `bin/` for direct Bash tool invocation without full path
- **New**: Multi-line prompts now supported in `claude-cli://open?q=` deep links (`%0A` encoded newlines accepted)
- **Fixed**: `--resume` losing conversation history when async transcript writes fail silently
- **Fixed**: `cmd+delete` not deleting to start of line in iTerm2, Kitty, WezTerm, Ghostty, Windows Terminal
- **Fixed**: Plan mode in remote sessions losing track of plan file after container restart
- **Fixed**: JSON schema validation for `permissions.defaultMode: "auto"` in settings.json
- **Improved**: Edit tool uses shorter `old_string` anchors: reduces output tokens
- **Improved**: `/claude-api` skill guidance expanded with agent design patterns (tool surface decisions, context management, caching strategy)
- **Improved**: `stripAnsi` ~2x faster on Bun via `Bun.stripANSI`

---

### v2.1.90 (2026-04-02)

> Feature release adding `/powerup` interactive lessons, PowerShell tool hardening, and key performance/reliability fixes.

- **New**: `/powerup` command: interactive animated lessons teaching Claude Code features with live terminal demos
- **Fixed**: Infinite loop crashing sessions when rate-limit options dialog repeatedly auto-opened after hitting usage limit
- **Fixed**: `--resume` causing full prompt-cache miss on first request for users with deferred tools, MCP servers, or custom agents (regression since v2.1.69)
- **Fixed**: `PreToolUse` hooks that emit JSON to stdout and exit with code 2 not correctly blocking the tool call
- **Fixed**: Collapsed search/read summary badge appearing multiple times in fullscreen scrollback during CLAUDE.md auto-load
- **Fixed**: Auto mode not respecting explicit user boundaries ("don't push", "wait for X before Y")
- **Fixed**: Headers disappearing when scrolling `/model`, `/config`, and other selection screens
- **Hardened**: PowerShell tool permissions: trailing `&` background job bypass, `-ErrorAction Break` debugger hang, archive-extraction TOCTOU, parse-fail fallback deny-rule degradation
- **Improved**: SSE transport handles large streamed frames in linear time (was quadratic)
- **Improved**: Eliminated per-turn JSON.stringify of MCP tool schemas on cache-key lookup
- **Improved**: `/resume` all-projects view loads project sessions in parallel
- **Changed**: `--resume` picker no longer shows sessions created by `claude -p` or SDK invocations

---

### v2.1.89 (2026-04-01)

> Large bugfix + feature release with new hook types, headless workflow improvements, and notable behavior changes.

- **New**: `"defer"` permission decision for `PreToolUse` hooks: headless sessions can pause at a tool call and resume with `-p --resume` to re-evaluate
- **New**: `PermissionDenied` hook: fires after auto mode classifier denials; return `{retry: true}` to let the model retry with an alternative approach
- **New**: Named subagents now appear in `@` mention typeahead suggestions for easier invocation
- **New**: `CLAUDE_CODE_NO_FLICKER=1` env var to opt into flicker-free alt-screen rendering with virtualized scrollback
- **New**: `MCP_CONNECTION_NONBLOCKING=true` for `-p` mode: skips MCP connection wait; `--mcp-config` servers bounded at 5s
- **New**: Auto mode denied commands now show a notification and appear in `/permissions` → Recent tab
- **Changed**: Thinking summaries are no longer generated by default in interactive sessions: add `showThinkingSummaries: true` to `settings.json` to restore
- **Improved**: `/env` now applies to PowerShell tool commands (previously only affected Bash)
- **Improved**: PowerShell tool prompt with version-appropriate syntax guidance (5.1 vs 7+)
- **Fixed**: `StructuredOutput` schema cache bug causing ~50% failure rate in workflows with multiple schemas
- **Fixed**: Edit/Write tools doubling CRLF on Windows and stripping Markdown hard line breaks (two trailing spaces)
- **Fixed**: Hooks `if` condition filtering not matching compound commands (`ls && git push`) or commands with env-var prefixes (`FOO=bar git push`)
- **Fixed**: Prompt cache misses in long sessions caused by tool schema bytes changing mid-session
- **Fixed**: Nested CLAUDE.md files being re-injected dozens of times in long sessions that read many files
- **Fixed**: Memory leaks: large JSON LRU cache key retention, LSP diagnostic data, StructuredOutput cache
- **Fixed**: Crashes: large file edits (>1 GiB), large session file removal (>50 MB), `--resume` with old tool results
- **Fixed**: Voice mode: macOS Apple Silicon microphone permission, Windows WebSocket 101 error, modifier-combo push-to-talk
- **Fixed**: `/stats` losing historical data beyond 30 days; `/stats` undercounting tokens from subagent/fork usage
- **Fixed**: Scrollback disappearing when scrolling up in long sessions; rendering artifacts on main-screen terminals
- **Fixed**: SDK error result messages (`error_during_execution`, `error_max_turns`) now correctly set `is_error: true`
- **Fixed**: PreToolUse/PostToolUse hooks not providing `file_path` as absolute path for Write/Edit/Read tools

> **Breaking**: Thinking summaries now off by default. Set `showThinkingSummaries: true` in settings.json to restore.

---

### v2.1.87 (2026-03-30)

- **Fixed**: Messages in Cowork Dispatch not getting delivered

---

### v2.1.86 (2026-03-28)

- **New**: `X-Claude-Code-Session-Id` header added to API requests: proxies can aggregate requests by session without parsing the body
- **New**: `.jj` and `.sl` added to VCS directory exclusion lists so Grep and file autocomplete don't descend into Jujutsu or Sapling metadata
- **Improved**: Reduced token overhead when mentioning files with `@`: raw string content no longer JSON-escaped
- **Improved**: Better prompt cache hit rate for Bedrock, Vertex, and Foundry users by removing dynamic content from tool descriptions
- **Improved**: Read tool now uses compact line-number format and deduplicates unchanged re-reads, reducing token usage
- **Improved**: Skill descriptions in `/skills` listing capped at 250 characters to reduce context usage; `/skills` menu now sorted alphabetically
- **Improved**: Reduced startup event-loop stalls when many claude.ai MCP connectors are configured (macOS keychain cache extended from 5s to 30s)
- **Fixed**: Official marketplace plugin scripts failing with "Permission denied" on macOS/Linux since v2.1.83
- **Fixed**: `--resume` failing with "tool_use ids were found without tool_result blocks" on sessions created before v2.1.85
- **Fixed**: Write/Edit/Read failing on files outside the project root (e.g., `~/.claude/CLAUDE.md`) when conditional skills or rules are configured
- **Fixed**: Unnecessary config disk writes on every skill invocation: could cause performance issues and config corruption on Windows
- **Fixed**: Potential out-of-memory crash when using `/feedback` on very long sessions with large transcript files
- **Fixed**: `--bare` mode dropping MCP tools in interactive sessions and silently discarding messages enqueued mid-turn
- **Fixed**: `c` shortcut copying only ~20 characters of the OAuth login URL instead of the full URL
- **Fixed**: Masked input (e.g., OAuth code paste) leaking the start of the token when wrapping across multiple lines on narrow terminals
- **Fixed**: Statusline showing another session's model when running multiple Claude Code instances and using `/model`
- **Fixed**: Scroll not following new messages after wheel scroll or click-to-select at bottom of a long conversation
- **Fixed**: `/plugin` uninstall dialog: pressing `n` now correctly uninstalls while preserving the plugin's data directory
- **Fixed**: Regression where pressing Enter after clicking could leave the transcript blank until the response arrived
- **Fixed**: `ultrathink` hint lingering after deleting the keyword
- **Fixed**: Memory growth in long sessions from markdown/highlight render caches retaining full content strings
- **Fixed (VSCode)**: Extension incorrectly showing "Not responding" during long-running operations
- **Fixed (VSCode)**: Extension defaulting Max plan users to Sonnet after OAuth token refresh (8 hours after login)

### v2.1.85 (2026-03-27)

- **New**: Conditional `if` field for hooks: filter when hooks run using permission rule syntax (e.g., `Bash(git *)`) to reduce unnecessary process spawning overhead
- **New**: `CLAUDE_CODE_MCP_SERVER_NAME` and `CLAUDE_CODE_MCP_SERVER_URL` env vars for MCP `headersHelper` scripts, allowing one helper script to serve multiple MCP servers
- **New**: PreToolUse hooks can now satisfy `AskUserQuestion` by returning `updatedInput` alongside `permissionDecision: "allow"`: enables headless integrations to collect answers via their own UI
- **New**: Timestamp markers in transcripts when scheduled tasks (`/loop`, `CronCreate`) fire
- **New**: Deep link queries (`claude-cli://open?q=…`) now support up to 5,000 characters with a "scroll to review" warning for long pre-filled prompts
- **New**: MCP OAuth now follows RFC 9728 Protected Resource Metadata discovery to find the authorization server
- **New**: Plugins blocked by organization policy (`managed-settings.json`) are now hidden from marketplace views and cannot be installed/enabled
- **New**: `tool_parameters` in OpenTelemetry `tool_result` events are now gated behind `OTEL_LOG_TOOL_DETAILS=1`
- **Improved**: Scroll performance with large transcripts: WASM yoga-layout replaced with pure TypeScript implementation
- **Improved**: `@`-mention file autocomplete performance on large repositories
- **Improved**: PowerShell dangerous command detection
- **Fixed**: `/compact` failing with "context exceeded" when the conversation itself was too large for the compact request to fit
- **Fixed**: `deniedMcpServers` setting not blocking claude.ai MCP servers
- **Fixed**: Terminal left in enhanced keyboard mode after exit in Ghostty, Kitty, WezTerm: Ctrl+C and Ctrl+D now work correctly after quitting
- **Fixed**: `--worktree` exiting with an error in non-git repositories before the `WorktreeCreate` hook could run
- **Fixed**: MCP step-up authorization failing when a refresh token exists (servers requesting elevated scopes via `403 insufficient_scope`)
- **Fixed**: Prompts getting stuck in queue after running certain slash commands (up-arrow unable to retrieve them)
- **Fixed**: Raw key sequences appearing in prompt when running over SSH or in VS Code integrated terminal
- **Fixed**: `shift+enter` and `meta+enter` being intercepted by typeahead suggestions instead of inserting newlines
- **Fixed**: Remote Control session status stuck on "Requires Action" after a permission is resolved
- **Fixed**: Memory leak in remote sessions when a streaming response is interrupted
- **Fixed**: Python Agent SDK: `type:'sdk'` MCP servers passed via `--mcp-config` no longer dropped during startup
- **Fixed**: Crash when `OTEL_LOGS_EXPORTER`, `OTEL_METRICS_EXPORTER`, or `OTEL_TRACES_EXPORTER` is set to `none`
- **Fixed**: Diff syntax highlighting not working in non-native builds
- **Fixed**: Stale content bleeding through when scrolling up during streaming

### v2.1.84 (2026-03-26)

- **New**: PowerShell tool for Windows (opt-in preview): direct PowerShell access alongside Bash tool. Learn more at https://code.claude.com/docs/en/tools-reference#powershell-tool
- **New**: `TaskCreated` hook fires when a task is created via `TaskCreate`
- **New**: `WorktreeCreate` hook now supports `type: "http"`: return the created worktree path via `hookSpecificOutput.worktreePath` in the response JSON
- **New**: `allowedChannelPlugins` managed setting for team/enterprise admins to define a channel plugin allowlist
- **New**: `ANTHROPIC_DEFAULT_{OPUS,SONNET,HAIKU}_MODEL_SUPPORTS` env vars to override effort/thinking capability detection for pinned models on Bedrock, Vertex, Foundry; `_MODEL_NAME`/`_DESCRIPTION` to customize the `/model` picker label
- **New**: `CLAUDE_STREAM_IDLE_TIMEOUT_MS` env var to configure the streaming idle watchdog threshold (default 90s)
- **New**: Idle-return prompt nudging users back after 75+ minutes to `/clear`, reducing unnecessary token re-caching on stale sessions
- **New**: Deep links (`claude-cli://`) now open in your preferred terminal instead of whichever terminal is detected first
- **New**: `x-client-request-id` header added to API requests for debugging timeouts
- **New**: Rules and skills `paths:` frontmatter now accepts a YAML list of globs
- **New**: MCP tool descriptions and server instructions capped at 2KB to prevent OpenAPI-generated servers from bloating context
- **New**: `ANTHROPIC_CUSTOM_MODEL_OPTION` env var to add a custom entry to the `/model` picker
- **New**: Managed settings can now be set via macOS plist or Windows Registry
- **Improved**: Global system-prompt caching now works when `ToolSearch` is enabled, including for users with many MCP tools
- **Improved**: Better dangerous-removal detection for Windows drive roots (`C:\`, `C:\Windows`, etc.)
- **Improved**: Interactive startup ~30ms faster (parallel `setup()` with slash command/agent loading)
- **Improved**: Stats screenshot (Ctrl+S in `/stats`) now works in all builds and is 16x faster
- **Improved**: p90 prompt cache hit rate improved
- **Fixed**: `ANTHROPIC_BETAS` environment variable being silently ignored when using Haiku models
- **Fixed**: Startup performance issue on partial clone repositories (Scalar/GVFS) that triggered mass blob downloads
- **Fixed**: Spurious "Not logged in" errors on macOS caused by transient keychain read failures
- **Fixed**: Cold-start race where core tools could be deferred without their bypass active (Edit/Write failing with InputValidationError)
- **Fixed**: Native terminal cursor not tracking input caret (IME composition for CJK now renders inline)
- **Fixed**: Workflow subagents failing with API 400 when outer session uses `--json-schema` and subagent also specifies a schema
- **Fixed**: Hang when generating attachment snippets for large edited files; MCP tool/resource cache leak on reconnect
- **Fixed**: Voice push-to-talk leaking characters into text input; transcripts now insert at correct position
- **Fixed**: `Ctrl+U` (kill-to-line-start) being a no-op at line boundaries in multiline input
- **Fixed**: Null-unbinding a default chord binding still entering chord-wait mode instead of freeing the prefix key
- **Changed**: Issue/PR references only become clickable links when written as `owner/repo#123`: bare `#123` no longer auto-linked
- **Changed**: Slash commands unavailable for current auth setup (`/voice`, `/mobile`, `/chrome`, `/upgrade`, etc.) are now hidden instead of shown
- **VSCode**: Added rate limit warning banner with usage percentage and reset time
- **VSCode**: Fixed Windows PATH inheritance for Bash tool regression (regression from v2.1.78 fix)

### v2.1.83 (2026-03-25)

- **New**: `managed-settings.d/` drop-in directory alongside `managed-settings.json`: separate teams can deploy independent policy fragments that merge alphabetically
- **New**: `CwdChanged` and `FileChanged` hook events for reactive environment management (e.g., direnv, auto-toolchain switching)
- **New**: `sandbox.failIfUnavailable` setting: exits with an error when sandbox is enabled but cannot start, instead of running unsandboxed
- **New**: `disableDeepLinkRegistration` setting to prevent `claude-cli://` protocol handler registration
- **New**: `CLAUDE_CODE_SUBPROCESS_ENV_SCRUB=1` strips Anthropic and cloud provider credentials from Bash tool, hooks, and MCP stdio server subprocess environments
- **New**: Transcript search: press `/` in transcript mode (Ctrl+O) to search, `n`/`N` to step through matches
- **New**: `Ctrl+X Ctrl+E` as an alias for opening the external editor (readline-native binding; `Ctrl+G` still works)
- **New**: Pasted images now insert an `[Image #N]` chip at cursor for positional referencing in prompts
- **New**: Agents can declare `initialPrompt` in frontmatter to auto-submit a first turn
- **New**: `chat:killAgents` and `chat:fastMode` are now rebindable via `~/.claude/keybindings.json`
- **Security**: Fixed `--mcp-config` CLI flag bypassing `allowedMcpServers`/`deniedMcpServers` managed policy enforcement
- **Fixed**: Claude Code hanging on exit on macOS
- **Fixed**: Screen flashing blank after being idle for a few seconds
- **Fixed**: Mouse tracking escape sequences leaking to shell prompt after exit
- **Fixed**: Background subagents becoming invisible after context compaction (could cause duplicate agents)
- **Fixed**: `--mcp-config` CLI flag bypassing `allowedMcpServers`/`deniedMcpServers` managed policy
- **Fixed**: Native modules not loading on Amazon Linux 2 and glibc 2.26 systems; Linux sandbox failing with "ripgrep not found"
- **Fixed**: Sessions with `saved_hook_context` causing startup performance issues
- **Fixed**: Conditional `.claude/rules/*.md` and nested CLAUDE.md files not loading in print mode
- **Fixed**: Agents from `.claude/agents/` not discovered in git worktrees (now loads from main repo)
- **Improved**: `WebFetch` identifies as `Claude-User` in requests; binary content (PDFs, audio) saved to disk with correct extension
- **Improved**: Reduced scrollback resets from once per turn to once per ~50 messages
- **Improved**: Increased non-streaming fallback token cap (21k → 64k) and timeout (120s → 300s)
- **Changed**: "Stop all background agents" keybinding moved from `Ctrl+F` to `Ctrl+X Ctrl+K`

### v2.1.81 (2026-03-22)

- **New**: `--bare` flag for scripted `-p` calls: skips hooks, LSP, plugin sync, and skill directory walks; requires `ANTHROPIC_API_KEY` or `apiKeyHelper` via `--settings` (OAuth and keychain auth disabled); auto-memory fully disabled
- **New**: `--channels` permission relay: channel servers that declare the permission capability can now forward tool approval prompts to your phone
- **Changed**: Plan mode hides the "clear context" option by default (restore with `"showClearContextOnPlanAccept": true` in settings)
- **Improved**: MCP read/search tool calls collapse into a single "Queried {server}" line (expand with Ctrl+O)
- **Improved**: `!` bash mode discoverability: Claude now suggests it when you need to run an interactive command
- **Improved**: Plugin freshness: ref-tracked plugins re-clone on every load to pick up upstream changes
- **Improved**: Remote Control session titles refresh after your third message; `/rename` now syncs title for RC sessions
- **Improved**: MCP OAuth updated to support Client ID Metadata Document (CIMD / SEP-991) for servers without Dynamic Client Registration
- **Fixed**: Resuming a worktree session now switches back to that worktree automatically
- **Fixed**: Multiple concurrent sessions requiring repeated re-authentication when one session refreshes its OAuth token
- **Fixed**: Voice mode silently swallowing retry failures with misleading "check your network" message; voice audio not recovering when server silently drops WebSocket
- **Fixed**: `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS` not suppressing the structured-outputs beta header (caused 400 errors on Vertex/Bedrock proxies)
- **Fixed**: Race condition where background agent task output could hang indefinitely when task completed between polling intervals
- **Fixed**: `/btw` not including pasted text when used during an active response
- **Fixed**: Plugin hooks blocking prompt submission when plugin directory is deleted mid-session
- **Fixed**: Remote Control `/exit` not reliably archiving the session
- **Fixed**: Node.js 18 crash
- **Fixed**: Unnecessary permission prompts for Bash commands containing dashes in strings
- **Disabled**: Line-by-line response streaming on Windows (including WSL in Windows Terminal) due to rendering issues
- **VSCode**: Fixed Windows PATH inheritance for Bash tool when using Git Bash (regression in v2.1.78)

### v2.1.80 (2026-03-20)

- **New**: `rate_limits` field in statusline scripts for displaying Claude.ai rate limit usage (5-hour and 7-day windows with `used_percentage` and `resets_at`)
- **New**: `source: 'settings'` plugin marketplace source: declare plugin entries inline in `settings.json`
- **New**: CLI tool usage detection to plugin tips, in addition to file pattern matching
- **New**: `effort` frontmatter support for skills and slash commands to override the model effort level when invoked
- **New**: `--channels` (research preview): allow MCP servers to push messages into your session
- **Fixed**: `--resume` dropping parallel tool results: sessions with parallel tool calls now restore all tool_use/tool_result pairs instead of showing `[Tool result missing]` placeholders
- **Fixed**: Voice mode WebSocket failures caused by Cloudflare bot detection on non-browser TLS fingerprints
- **Fixed**: 400 errors when using fine-grained tool streaming through API proxies, Bedrock, or Vertex
- **Fixed**: `/remote-control` appearing for gateway and third-party provider deployments where it cannot function
- **Fixed**: Managed settings not being applied at startup when `remote-settings.json` was cached from a prior session
- **Performance**: ~80MB memory reduction on startup for large repositories (tested on 250k-file repos)
- **Improved**: Responsiveness of `@` file autocomplete in large git repos; `/effort` now shows what auto currently resolves to
- **Improved**: `/permissions`: Tab and arrow keys now switch tabs from within a list; background tasks panel left arrow closes list view

### v2.1.79 (2026-03-19)

- **New**: `--console` flag to `claude auth login` for Anthropic Console (API billing) authentication
- **New**: "Show turn duration" toggle added to the `/config` menu
- **Fixed**: `claude -p` hanging when spawned as a subprocess without explicit stdin (e.g. Python `subprocess.run`)
- **Fixed**: Ctrl+C not working in `-p` (print) mode
- **Fixed**: `/btw` returning the main agent's output instead of answering the side question when triggered during streaming
- **Fixed**: Voice mode not activating correctly on startup when `voiceEnabled: true` is set
- **Fixed**: Enterprise users unable to retry on rate limit (429) errors
- **Fixed**: `SessionEnd` hooks not firing when using interactive `/resume` to switch sessions
- **Fixed**: Custom status line showing nothing when workspace trust is blocking it
- **Fixed**: `CLAUDE_CODE_DISABLE_TERMINAL_TITLE` not preventing terminal title from being set on startup
- **Performance**: Improved startup memory usage by ~18MB across all scenarios
- **Performance**: Non-streaming API fallback now has a 2-minute per-attempt timeout (prevents indefinite hangs)
- **VSCode**: Added `/remote-control` to bridge session to claude.ai/code for browser/phone continuation
- **VSCode**: Session tabs now get AI-generated titles based on first message
- **VSCode**: Fixed thinking pill showing "Thinking" instead of "Thought for Ns" after response completes

### v2.1.78 (2026-03-18)

- **New**: `StopFailure` hook event that fires when the turn ends due to an API error (rate limit, auth failure, etc.)
- **New**: `${CLAUDE_PLUGIN_DATA}` variable for plugin persistent state that survives plugin updates; `/plugin uninstall` now prompts before deleting plugin data
- **New**: `effort`, `maxTurns`, and `disallowedTools` frontmatter support for plugin-shipped agents
- **New**: `ANTHROPIC_CUSTOM_MODEL_OPTION` env var to add a custom entry to the `/model` picker (with optional `_NAME` and `_DESCRIPTION` suffixed vars)
- **New**: Terminal notifications (iTerm2/Kitty/Ghostty popups, progress bar) now reach the outer terminal when running inside tmux with `set -g allow-passthrough on`
- **New**: Response text now streams line-by-line as it's generated
- **Fixed**: ⚠️ **Security**: silent sandbox disable when `sandbox.enabled: true` is set but dependencies are missing; now shows a visible startup warning
- **Fixed**: ⚠️ **Security**: `deny: ["mcp__servername"]` permission rules were not removing MCP server tools before sending to the model, allowing it to see and attempt blocked tools
- **Fixed**: ⚠️ **Security**: `.git`, `.claude`, and other protected directories were writable without a prompt in `bypassPermissions` mode
- **Fixed**: Infinite loop when API errors triggered stop hooks that re-fed blocking errors to the model
- **Fixed**: `cc log` and `--resume` silently truncating conversation history on large sessions (>5 MB) that used subagents
- **Fixed**: `sandbox.filesystem.allowWrite` not working with absolute paths (previously required `//` prefix)
- **Fixed**: `--worktree` flag not loading skills and hooks from the worktree directory
- **Fixed**: `CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS` and `includeGitInstructions` setting not suppressing git status section in system prompt
- **Fixed**: Bash tool not finding Homebrew and other PATH-dependent binaries when VS Code is launched from Dock/Spotlight
- **Fixed**: Voice mode modifier-combo push-to-talk keybindings requiring a hold instead of activating immediately
- **Fixed**: Voice mode not working on WSL2 with WSLg (Windows 11)
- **Fixed**: `ANTHROPIC_BETAS` environment variable being silently ignored when using Haiku models
- **VSCode**: Fixed "API Error: Rate limit reached" when selecting Opus: model dropdown no longer offers 1M context variant to subscribers whose plan tier is unknown
- **Performance**: Improved memory usage and startup time when resuming large sessions

### v2.1.77 (2026-03-17)

- **New**: ⭐ Opus 4.6 default maximum output tokens raised to 64k; upper bound for Opus 4.6 and Sonnet 4.6 raised to 128k tokens
- **New**: `allowRead` sandbox filesystem setting to re-allow read access within `denyRead` regions
- **New**: `/copy N` to copy the Nth-latest assistant response directly
- **New**: `/branch` command (replaces `/fork`; `/fork` still works as an alias)
- **New**: `SendMessage` now auto-resumes stopped agents in the background instead of returning an error
- **Fixed**: ⚠️ **Security**: `PreToolUse` hooks returning `"allow"` could bypass `deny` permission rules including enterprise managed settings
- **Fixed**: Auto-updater accumulating tens of gigabytes of memory when slash-command overlay repeatedly opened/closed, triggering overlapping binary downloads
- **Fixed**: `--resume` silently truncating recent conversation history due to a race between memory-extraction writes and the main transcript
- **Fixed**: "Always Allow" on compound bash commands (e.g. `cd src && npm test`) saving a single rule for the full string instead of per-subcommand, leading to dead rules and repeated permission prompts
- **Fixed**: Write tool silently converting line endings when overwriting CRLF files or creating files in CRLF directories
- **Fixed**: Cost and token usage not tracked when API falls back to non-streaming mode
- **Fixed**: `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS` not stripping beta tool-schema fields, causing proxy gateways to reject requests
- **Fixed**: Bash tool reporting errors for successful commands when system temp directory path contains spaces
- **Fixed**: Paste being lost when typing immediately after pasting; Ctrl+D in `/feedback` deleting forward instead of exiting
- **Fixed**: Various rendering fixes: ordered list numbers, CJK bleeding, background colors in tmux, hyperlinks opening twice in VS Code
- **Fixed**: Teammate panes not closing when leader exits; iTerm2 session crash when selecting text inside tmux over SSH
- **Breaking**: `Agent` tool no longer accepts a `resume` parameter: use `SendMessage({to: agentId})` to continue a previously spawned agent
- **VSCode**: Fixed gitignore patterns with commas silently excluding filetypes from `@`-mention file picker; improved scroll wheel responsiveness; improved plan preview tab titles
- **Performance**: Faster startup on macOS (~60ms) by reading keychain credentials in parallel with module loading; faster `--resume` on fork-heavy sessions (up to 45% faster, 100-150MB less peak memory)

### v2.1.76 (2026-03-14)

- **New**: ⭐ MCP elicitation support: MCP servers can now request structured input mid-task via an interactive dialog (form fields or browser URL)
- **New**: `Elicitation` and `ElicitationResult` hooks to intercept and override MCP input responses before they're sent back to the server
- **New**: `PostCompact` hook that fires after compaction completes
- **New**: `-n` / `--name <name>` CLI flag to set a display name for the session at startup
- **New**: `worktree.sparsePaths` setting for `claude --worktree` in large monorepos: check out only needed directories via git sparse-checkout
- **New**: `/effort` slash command to set model effort level
- **Fixed**: Deferred tools (loaded via `ToolSearch`) losing their input schemas after conversation compaction: array and number parameters were being rejected with type errors
- **Fixed**: Auto-compaction retrying indefinitely after consecutive failures: circuit breaker now stops after 3 attempts
- **Fixed**: `Bash(cmd:*)` permission rules not matching when a quoted argument contains `#`
- **Fixed**: Slash commands showing "Unknown skill"
- **Fixed**: Plan mode asking for re-approval after the plan was already accepted
- **Fixed**: Voice mode swallowing keypresses while a permission dialog or plan editor was open
- **Fixed**: `/voice` not working on Windows when installed via npm
- **Fixed**: Bridge sessions failing to recover after extended WebSocket disconnects
- **Improved**: `--worktree` startup performance by reading git refs directly, skipping redundant `git fetch`
- **Improved**: Killing a background agent now preserves its partial results in the conversation context
- **Improved**: Model fallback notifications: now always visible with human-friendly model names
- **Improved**: Stale worktree cleanup: worktrees left behind after interrupted parallel runs are automatically cleaned up
- **Improved**: Blockquote readability on dark terminal themes: italic with left bar instead of dim
- **Updated**: `--plugin-dir` now accepts one path only; use repeated flags for multiple directories
- **VSCode**: Fixed gitignore patterns containing commas silently excluding entire filetypes from the `@`-mention file picker

### v2.1.75 (2026-03-13)

- **New**: ⭐ 1M context window for Opus 4.6 now enabled by default for Max, Team, and Enterprise plans (previously required extra usage)
- **New**: Session name display on the prompt bar when using `/rename`
- **New**: Last-modified timestamps on memory files: helps Claude reason about freshness of memories
- **New**: Hook source display (settings/plugin/skill) in permission prompts when a hook requires confirmation
- **New**: `/color` command available for all users to set a prompt-bar color
- **Fixed**: Token estimation over-counting for thinking and `tool_use` blocks (was causing premature context compaction)
- **Fixed**: Bash tool mangling `!` in piped commands (e.g. `jq 'select(.x != .y)'` now works correctly)
- **Fixed**: Voice mode not activating correctly on fresh installs without toggling `/voice` twice
- **Fixed**: Claude Code header not updating model name after switching with `/model` or Option+P
- **Fixed**: Session crash when attachment message computation returns undefined values
- **Fixed**: Managed-disabled plugins showing up in `/plugin` Installed tab
- **Fixed**: Corrupted marketplace config path handling
- **Fixed**: `/resume` losing session names after resuming a forked or continued session
- **Improved**: Startup performance on macOS non-MDM machines (skips unnecessary subprocess spawns)
- **Improved**: Async hook completion messages suppressed by default (visible with `--verbose` or transcript mode)

### v2.1.74 (2026-03-12)

- **New**: `/context` command shows actionable suggestions: identifies context-heavy tools, memory bloat, capacity warnings with optimization tips
- **New**: `autoMemoryDirectory` setting to configure custom directory for auto-memory storage
- **Fixed**: Memory leak in streaming API response buffers: unbounded RSS growth on Node.js/npm path resolved
- **Fixed**: Managed policy `ask` rules being bypassed by user `allow` rules or skill `allowed-tools`
- **Fixed**: MCP OAuth authentication hanging when callback port is already in use
- **Fixed**: MCP OAuth refresh (Slack) never prompting re-auth after refresh token expires
- **Fixed**: Voice mode on macOS native binary: binary now includes `audio-input` entitlement for microphone permission prompt
- **Fixed**: `SessionEnd` hooks killed after 1.5s regardless of `hook.timeout` (now configurable via `CLAUDE_CODE_SESSIONEND_HOOKS_TIMEOUT_MS`)
- **Changed**: `--plugin-dir` local dev copies now override installed marketplace plugins with same name
- **VSCode**: Fixed delete button not working for Untitled sessions

### v2.1.73 (2026-03-11)

- **New**: `modelOverrides` setting: map model picker entries to custom provider model IDs (Bedrock inference profile ARNs, etc.)
- **New**: Actionable guidance when OAuth login or connectivity checks fail due to SSL certificate errors (corporate proxies, `NODE_EXTRA_CA_CERTS`)
- **Fixed**: Freezes and 100% CPU loops triggered by permission prompts for complex bash commands
- **Fixed**: Deadlock when many skill files changed at once (e.g. `git pull` in repo with large `.claude/skills/` directory)
- **Fixed**: Bash tool output lost when running multiple Claude Code sessions in the same project directory
- **Fixed**: Subagents with `model: opus`/`sonnet`/`haiku` being silently downgraded on Bedrock, Vertex, Foundry
- **Fixed**: Background bash processes from subagents not cleaned up when agent exits
- **Fixed**: `SessionStart` hooks firing twice when resuming via `--resume` or `--continue`
- **Fixed**: JSON-output hooks injecting no-op system-reminder messages into the model's context on every turn
- **Fixed**: Linux sandbox failing with "ripgrep not found" on native builds
- **Fixed**: Linux native modules on Amazon Linux 2 (glibc 2.26 systems)
- **Changed**: Default Opus model on Bedrock, Vertex, Foundry → Opus 4.6 (was 4.1)
- **Changed**: Deprecated `/output-style`: use `/config` instead; output style fixed at session start for better prompt caching
- **VSCode**: Fixed HTTP 400 errors for users behind proxies or on Bedrock/Vertex with Claude 4.5 models

### v2.1.72 (2026-03-09)

- **New**: Restored `model` parameter on Agent tool: per-invocation model overrides are back
- **New**: `/plan` accepts optional description (e.g., `/plan fix the auth bug`) to enter plan mode and start immediately
- **New**: `ExitWorktree` tool to leave an `EnterWorktree` session
- **New**: `CLAUDE_CODE_DISABLE_CRON` env var to stop scheduled cron jobs mid-session
- **New**: `lsof`, `pgrep`, `tput`, `ss`, `fd`, `fdfind` added to bash auto-approval allowlist
- **New**: `/copy` `w` key writes selection directly to file, bypassing clipboard (useful over SSH)
- **Changed**: Simplified effort levels to low/medium/high (removed max), new symbols ○ ◐ ●; use `/effort auto` to reset
- **Changed**: CLAUDE.md HTML comments (`<!-- ... -->`) now hidden from Claude when auto-injected (visible via Read tool)
- **Changed**: `/config`: Escape cancels changes, Enter saves and closes, Space toggles settings
- **Fixed**: SDK `query()` prompt cache invalidation: up to 12x input token cost reduction
- **Fixed**: Tool search now activates with `ANTHROPIC_BASE_URL` when `ENABLE_TOOL_SEARCH` is set
- **Fixed**: Skill hooks firing twice per event when a hooks-enabled skill is invoked by the model
- **Fixed**: `/clear` killing background agent/bash tasks: only foreground tasks now cleared
- **Fixed**: Worktree isolation: Task tool resume not restoring cwd, background task notifications missing `worktreePath`/`worktreeBranch`
- **Fixed**: `--continue` not resuming from most recent point after `--compact`
- **Fixed**: Team agents now inherit the leader's model
- **Fixed**: Parallel tool calls: only Bash errors cascade to siblings (Read/WebFetch/Glob failures no longer cancel siblings)
- **Fixed**: Multiple hooks issues: `transcript_path` wrong for resumed/forked sessions, async hooks not receiving stdin, PostToolUse block reason displaying twice
- **Fixed**: Several sandbox permission, plugin installation (Windows/OneDrive), and voice mode issues
- **Perf**: Reduced bundle size by ~510 KB; improved CPU utilization in long sessions; faster bash init via native module

### v2.1.69 (2026-03-04)

- **Security**: Fixed nested skill discovery loading skills from gitignored directories like `node_modules`: critical security fix
- **Security**: Fixed symlink bypass allowing writes outside working directory in `acceptEdits` mode
- **Security**: Fixed trust dialog silently enabling all `.mcp.json` servers on first run (per-server approval now required)
- **Security**: Fixed sandbox not blocking non-allowed domains when `allowManagedDomainsOnly` is enabled
- **New**: `InstructionsLoaded` hook event fires when CLAUDE.md or `.claude/rules/*.md` files are loaded into context
- **New**: `agent_id`, `agent_type`, `worktree` fields added to all hook events (subagent tracking, worktree metadata)
- **New**: `${CLAUDE_SKILL_DIR}` variable for skills to reference their own installation directory in SKILL.md content
- **New**: `/reload-plugins` command to activate pending plugin changes without restarting Claude Code
- **New**: Voice STT expanded to 20 languages (+10: Russian, Polish, Turkish, Dutch, Ukrainian, Greek, Czech, Danish, Swedish, Norwegian)
- **New**: `sandbox.enableWeakerNetworkIsolation` setting (macOS) for Go tools (gh, gcloud, terraform) behind MITM proxy
- **New**: `includeGitInstructions` setting (and `CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS` env var) to remove built-in commit/PR instructions from system prompt
- **New**: `oauth.authServerMetadataUrl` config option for MCP servers with custom OAuth discovery
- **New**: `pluginTrustMessage` in managed settings for organization-specific plugin trust context
- **New**: Optional `--name` argument for `/remote-control` to set a custom session title visible in claude.ai/code
- **Changed**: Sonnet 4.5 users on Pro/Max/Team auto-migrated to Sonnet 4.6
- **Changed**: `/resume` picker now shows most recent prompt instead of first one
- **Fixed**: 15+ memory leaks: React Compiler memoCache, REPL render scopes (~35MB over 1000 turns), teammate history pinning, hook event accumulation
- **Fixed**: ~16MB baseline memory reduction (deferred Yoga WASM preloading)
- **Fixed**: MCP binary content (PDFs, Office docs, audio) now saved to disk with correct extension instead of raw base64 in context
- **Fixed**: Startup performance: skills/plugins loading, worktree git subprocess, macOS keychain, managed settings
- **Fixed**: Escape not interrupting running turn when input box has draft text
- **Fixed**: Duplicate CLAUDE.md, slash commands, agents, and rules when running from nested worktree
- **Fixed**: macOS keychain corruption with multiple OAuth MCP servers (stdin buffer overflow)

### v2.1.68 (2026-03-04)

- **Changed**: Opus 4.6 now defaults to medium effort for Max and Team subscribers (sweet spot between speed and thoroughness)
- **New**: Re-introduced `ultrathink` keyword to enable high effort for the next turn specifically
- **Breaking**: Opus 4 and Opus 4.1 removed from Claude Code on first-party API: users auto-migrated to Opus 4.6

### v2.1.66 (2026-03-04)

- **Fixed**: Reduced spurious error logging

### v2.1.63 (2026-02-27)

- **New**: HTTP hooks: hooks can now `POST` JSON to a URL and receive JSON back, instead of running a shell command. Useful for CI/CD integrations and stateless backend endpoints (v2.1.63+)
- **New**: Project configs & auto-memory now shared across all git worktrees of the same repository
- **New**: `/simplify` and `/batch` bundled slash commands
- **New**: `ENABLE_CLAUDEAI_MCP_SERVERS=false` env var to opt out of claude.ai MCP server exposure
- **Improved**: `/model` command shows currently active model in picker
- **Fixed**: Major wave of memory leaks: WebSocket listeners, MCP caches, git root detection cache, JSON parsing cache, bash prefix cache, subagent AppState after compaction, MCP server fetch caches on reconnect
- **Fixed**: VSCode remote sessions not appearing in conversation history
- **Fixed**: `/clear` not resetting cached skills (stale skill content persisted to new conversation)
- **Fixed**: Local slash command output (e.g. `/cost`) appearing as user messages in UI

### v2.1.62 (2026-02-27)

- **Fixed**: Prompt suggestion cache regression that reduced cache hit rates

### v2.1.61 (2026-02-27)

- **Fixed**: Concurrent writes corrupting config file on Windows

### v2.1.59 (2026-02-26)

- **New**: Auto-memory: Claude automatically saves useful context to memory; manage with `/memory`
- **New**: `/copy` command: interactive picker when code blocks are present, select individual blocks or full response
- **Improved**: Smarter "always allow" prefix suggestions for compound bash commands (per-subcommand prefixes instead of treating whole command as one)
- **Improved**: Memory usage in multi-agent sessions (releases completed subagent task state)
- **Improved**: Ordering of short task lists
- **Fixed**: MCP OAuth token refresh race condition when running multiple Claude Code instances simultaneously
- **Fixed**: Shell commands not showing clear error message when working directory has been deleted
- **Fixed**: Config file corruption that could wipe authentication when multiple Claude Code instances ran simultaneously

### v2.1.58 (2026-02-26)

- **Expanded**: Remote Control available to more users

### v2.1.56 (2026-02-25)

- **Fixed**: VSCode: Another cause of "command 'claude-vscode.editor.openLast' not found" crashes

### v2.1.55 (2026-02-25)

- **Fixed**: BashTool failing on Windows with EINVAL error

### v2.1.53 (2026-02-25)

- **Fixed**: UI flicker where user input briefly disappeared after submission before rendering
- **Fixed**: Bulk agent kill (ctrl+f) now sends single aggregate notification instead of one per agent, and properly clears command queue
- **Fixed**: Graceful shutdown sometimes leaving stale sessions when using Remote Control (parallelized teardown)
- **Fixed**: `--worktree` flag sometimes being ignored on first launch
- **Fixed**: Panic ("switch on corrupted value") on Windows
- **Fixed**: Crash when spawning many processes on Windows
- **Fixed**: Crash in WebAssembly interpreter on Linux x64 & Windows x64
- **Fixed**: Crash that sometimes occurred after 2 minutes on Windows ARM64

### v2.1.52 (2026-02-24)

- **Fixed**: VSCode extension crash on Windows ("command 'claude-vscode.editor.openLast' not found")

### v2.1.51 (2026-02-24)

- **New**: `claude remote-control` subcommand for external builds: enables local environment serving for all users
- **New**: Custom npm registries and specific version pinning when installing plugins from npm sources
- **New**: SDK: `CLAUDE_CODE_ACCOUNT_UUID`, `CLAUDE_CODE_USER_EMAIL`, `CLAUDE_CODE_ORGANIZATION_UUID` env vars to provide account info synchronously (eliminates race conditions in early telemetry)
- **Changed**: BashTool now skips login shell (`-l` flag) by default when shell snapshot is available: performance improvement (previously required `CLAUDE_BASH_NO_LOGIN=true`)
- **Changed**: Tool results larger than 50K characters now persisted to disk (previously 100K threshold)
- **Improved**: `/model` picker now shows human-readable labels (e.g., "Sonnet 4.5") instead of raw model IDs for pinned versions, with upgrade hint when newer version available
- **Fixed**: Security issue where `statusLine` and `fileSuggestion` hook commands could execute without workspace trust acceptance in interactive mode
- **Fixed**: Duplicate `control_response` messages from WebSocket reconnects causing API 400 errors
- **Fixed**: Slash command autocomplete crashing when a plugin's SKILL.md description is a YAML array or other non-string type

### v2.1.50 (2026-02-21)

- **New**: `WorktreeCreate` and `WorktreeRemove` hook events: custom VCS setup/teardown when agent worktree isolation creates or removes worktrees
- **New**: `isolation: worktree` in agent definitions for declarative worktree isolation (no longer requires setting in each call)
- **New**: `claude agents` CLI command to list all configured agents
- **New**: `startupTimeout` configuration for LSP servers
- **New**: `CLAUDE_CODE_DISABLE_1M_CONTEXT` env var to disable 1M context window support
- **New**: Pre-configured OAuth client credentials for MCP servers that don't support Dynamic Client Registration (Slack); use `--client-id` and `--client-secret` with `claude mcp add`
- **New**: VSCode `/extra-usage` command support
- **Changed**: Opus 4.6 (fast mode) now includes full 1M context window
- **Changed**: `CLAUDE_CODE_SIMPLE` mode now also disables MCP tools, attachments, hooks, and CLAUDE.md loading for fully minimal experience
- **Fixed**: Bug where resumed sessions could be invisible when working directory involved symlinks
- **Fixed**: `disableAllHooks` setting to respect managed settings hierarchy (non-managed settings can no longer disable managed hooks)
- **Fixed**: Linux: native modules not loading on systems with glibc older than 2.30 (RHEL 8)
- **Fixed**: Memory leak in agent teams where completed teammate tasks were never garbage collected
- **Fixed**: Memory leak where completed task state objects were never removed from AppState
- **Fixed**: Memory leak where LSP diagnostic data was never cleaned up after delivery
- **Fixed**: Unbounded memory growth in long sessions (file history snapshots capped; circular buffer fix; stream buffers released after use)
- **Fixed**: MCP tools not discovered when tool search is enabled and prompt passed as launch argument
- **Fixed**: Prompt suggestion cache regression that reduced cache hit rates
- **Improved**: Startup performance for headless mode (`-p`) by deferring Yoga WASM and UI component imports
- **Improved**: Memory usage during long sessions by clearing internal caches after compaction and clearing large tool results after processing

### v2.1.49 (2026-02-20)

- **New**: `--worktree` / `-w` CLI flag to start Claude in an isolated git worktree
- **New**: Subagents support `isolation: "worktree"` for working in a temporary git worktree
- **New**: `background: true` field in agent definitions to always run as a background task
- **New**: `ConfigChange` hook event: fires when configuration files change during a session (enterprise security auditing + blocking)
- **New**: Plugins can ship `settings.json` for default configuration
- **New**: `--from-pr` flag to resume sessions linked to a specific GitHub PR (+ sessions auto-linked when created via `gh pr create`)
- **New**: `PreToolUse` hooks can return `additionalContext` to the model
- **New**: `plansDirectory` setting to customize where plan files are stored
- **New**: `auto:N` syntax for configuring MCP tool search auto-enable threshold
- **New**: `Setup` hook event triggered via `--init`, `--init-only`, or `--maintenance` CLI flags
- **Changed**: Sonnet 4.5 1M context removed from Max plan: Sonnet 4.6 now has 1M context (switch in `/model`)
- **Changed**: Simple mode now includes file edit tool (not just Bash)
- **Fixed**: File-not-found errors now suggest corrected paths when model drops repo folder
- **Fixed**: Ctrl+C and ESC silently ignored when background agents running + main thread idle (double-press within 3s now kills all agents)
- **Fixed**: Plugin `enable`/`disable` auto-detects correct scope (no longer defaults to user scope)
- **Fixed**: Context window blocking limit calculated too aggressively (~65% instead of ~98%)
- **Fixed**: Memory issues causing crashes with parallel subagents
- **Fixed**: Memory leak in long sessions where stream resources not cleaned up
- **Fixed**: `@` symbol incorrectly triggering file autocomplete in bash mode
- **Fixed**: Background agent results returning raw transcript data instead of final answer
- **Fixed**: Slash command autocomplete selecting wrong command (e.g. `/context` vs `/compact`)
- **Improved**: `@` mention file suggestion speed (~3× faster in git repos)
- **Improved**: MCP connection: `list_changed` notification support for dynamic tool updates without reconnection
- **Improved**: Skills invoke progress display; skill suggestions prioritize recently/frequently used
- **Improved**: Incremental output for async agents; token count includes background agent tokens

### v2.1.47 (2026-02-19)

- **Improved**: VS Code plan preview auto-updates as Claude iterates; commenting enabled only when plan is ready for review; preview stays open when rejected for revision
- **New**: `ctrl+f` kills all background agents simultaneously (replaces double-ESC); ESC now cancels main thread only, background agents keep running
- **New**: `last_assistant_message` field added to Stop and SubagentStop hook inputs (access final response without parsing transcript files)
- **New**: `chat:newline` keybinding action; `added_dirs` in statusline JSON workspace section
- **Fixed**: Compaction failing when conversation contains many PDF documents (strips document blocks alongside images)
- **Fixed**: Edit tool corrupting Unicode curly quotes (`"` `"` `'` `'`) by replacing with straight quotes
- **Fixed**: Parallel file write/edit: single file failure no longer aborts sibling operations
- **Fixed**: OSC 8 hyperlinks only clickable on first line when link text wraps across multiple terminal lines
- **Fixed**: Bash permission classifier now validates match descriptions against actual input rules (prevents hallucinated permissions)
- **Fixed**: Config backups timestamped and rotated (5 most recent kept) instead of overwriting
- **Fixed**: Session name lost after context compaction; plan mode lost after compaction
- **Fixed**: Hooks (PreToolUse, PostToolUse) silently failing on Windows (now uses Git Bash)
- **Fixed**: Custom agents/skills not discovered in git worktrees (main repo `.claude/` now included)
- **Fixed**: 70+ additional rendering, session, permission, and platform fixes

### v2.1.46 (2026-02-19)

- **Fixed**: Orphaned Claude Code processes after terminal disconnect on macOS
- **New**: Support for using claude.ai MCP connectors in Claude Code

### v2.1.45 (2026-02-17)

- **New**: Claude Sonnet 4.6 model support
- **New**: `spinnerTipsOverride` setting: customize spinner tips via `tips` array, opt out of built-in tips with `excludeDefault: true`
- **New**: SDK `SDKRateLimitInfo` and `SDKRateLimitEvent` types for rate limit status tracking (utilization, reset times, overage)
- **Fixed**: Agent Teams teammates failing on Bedrock, Vertex, and Foundry (env vars now propagated to tmux-spawned processes)
- **Fixed**: Sandbox "operation not permitted" errors on macOS temp file writes
- **Fixed**: Task tool (backgrounded agents) crashing with `ReferenceError` on completion
- **Improved**: Memory usage for large shell command outputs (RSS no longer grows unboundedly)
- **Improved**: Startup performance (removed eager session history loading)
- **Improved**: Plugin-provided commands, agents, and hooks available immediately after install (no restart needed)

### v2.1.44 (2026-02-17)

- Fixed: Auth refresh errors

### v2.1.43 (2026-02-17)

- Fixed: AWS auth refresh hanging indefinitely (added 3-minute timeout)
- Fixed: Structured-outputs beta header being sent unconditionally on Vertex/Bedrock
- Fixed: Spurious warnings for non-agent markdown files in `.claude/agents/` directory

### v2.1.42 (2026-02-14)

- **Improved**: Startup performance via deferred Zod schema construction (faster on large projects)
- **Improved**: Prompt cache hit rate by moving date outside the system prompt (avoids daily cache invalidation)
- **New**: Opus 4.6 effort callout for eligible users (one-time onboarding)
- Fixed: `/resume` showing interrupt messages as session titles
- Fixed: Image dimension limit errors now suggest using `/compact` instead of opaque failure

### v2.1.41 (2026-02-13)

- **New**: Guard against launching Claude Code inside another Claude Code session
- **New**: `claude auth login`, `claude auth status`, `claude auth logout` CLI subcommands
- **New**: Windows ARM64 (win32-arm64) native binary support
- Added `speed` attribute to OTel events and trace spans for fast mode visibility
- **Improved**: `/rename` auto-generates session name from conversation context when called without arguments
- Improved narrow terminal layout for prompt footer
- Fixed: Agent Teams using wrong model identifier for Bedrock, Vertex, and Foundry customers
- Fixed: Crash when MCP tools return image content during streaming
- Fixed: `/resume` session previews showing raw XML tags instead of readable command names
- Fixed: Opus 4.6 launch announcement showing for Bedrock/Vertex/Foundry users
- Fixed: Hook blocking errors (exit code 2) not showing stderr to the user
- Fixed: Structured-outputs beta header sent unconditionally on Vertex/Bedrock
- Fixed: File resolution for @-mentions with anchor fragments (e.g., `@README.md#installation`)
- Fixed: FileReadTool blocking on FIFOs, `/dev/stdin`, and large files
- Fixed: Background task notifications not delivered in streaming Agent SDK mode
- Fixed: Auto-compact failure error notifications shown to users
- Fixed: Stale permission rules not clearing when settings change on disk
- Fixed: Permission wait time included in subagent elapsed time display
- Fixed: Proactive ticks firing while in plan mode
- Improved: Model error messages for Bedrock/Vertex/Foundry with fallback suggestions

### v2.1.39 (2026-02-10)

- Improved: Terminal rendering performance
- Fixed: Fatal errors being swallowed instead of displayed
- Fixed: Process hanging after session close
- Fixed: Character loss at terminal screen boundary
- Fixed: Blank lines in verbose transcript view

### v2.1.38 (2026-02-10)

- Fixed: VS Code terminal scroll-to-top regression introduced in 2.1.37
- Fixed: Tab key queueing slash commands instead of autocompleting
- Fixed: Bash permission matching for commands using environment variable wrappers
- Fixed: Text between tool uses disappearing when not using streaming
- **Security**: Improved heredoc delimiter parsing to prevent command smuggling
- **Security**: Blocked writes to `.claude/skills` directory in sandbox mode

### v2.1.37 (2026-02-08)

- Fixed `/fast` not immediately available after enabling `/extra-usage`

### v2.1.36 (2026-02-08) ⭐

- ⭐ **Fast mode now available for Opus 4.6**: Same model, faster output. Toggle with `/fast`. [Fast mode docs](https://code.claude.com/docs/en/fast-mode)

### v2.1.34 (2026-02-07)

- Fixed a crash when agent teams setting changed between renders
- **Security fix**: Commands excluded from sandboxing (via `sandbox.excludedCommands` or `dangerouslyDisableSandbox`) could bypass the Bash ask permission rule when `autoAllowBashIfSandboxed` was enabled

### v2.1.33 (2026-02-06)

**Highlights**:
- **Agent teams fixes**: Improved tmux session handling and availability warnings
- **New hook events**: `TeammateIdle` and `TaskCompleted` for multi-agent workflows
- **Agent frontmatter enhancements**:
  - `memory` field for user/project/local scope memory selection
  - `Task(agent_type)` syntax to restrict sub-agent spawning in agent definitions
- **Plugin identification**: Plugin name now shown in skill descriptions and `/skills` menu
- **VSCode improvements**: Remote sessions support, branch/message count in session picker
- Fixed: Thinking interruption, streaming abort, proxy settings, `/resume` XML markup
- Improved: API connection errors show specific cause instead of generic message
- Improved: Invalid managed settings errors now surfaced properly
- Multiple stability fixes across agent workflows and tool interactions

### v2.1.32 (2026-02-05) ⭐ MAJOR

**Highlights**:
- ⭐ **Claude Opus 4.6 is now available!**
- ⭐ **Agent teams research preview**: Multi-agent collaboration for complex tasks (token-intensive, requires `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`)
- ⭐ **Automatic memory recording and recall**: Claude now automatically records and recalls memories as it works
- **"Summarize from here"**: Message selector now allows partial conversation summarization
- Skills from `.claude/skills/` in `--add-dir` directories auto-load
- Fixed: `@` file completion showing incorrect relative paths from subdirectories
- Fixed: Bash tool no longer throws "Bad substitution" errors with JavaScript template literals (e.g., `${index + 1}`)
- Improved: Skill character budget now scales with context window (2% of context)
- Improved: `--resume` re-uses `--agent` value from previous conversation by default
- Fixed: Thai/Lao spacing vowels rendering issues
- [VSCode] Fixed slash commands incorrectly executing when pressing Enter with preceding text
- [VSCode] Added spinner when loading past conversations list

### v2.1.31 (2026-02-03)

- **Session resume hint**: Exit message now shows how to continue your conversation later
- **Full-width (zenkaku) space support**: Added Japanese IME checkbox selection support
- Fixed: PDF too large errors permanently locking sessions (now recoverable without starting new conversation)
- Fixed: Bash commands incorrectly reporting "Read-only file system" when sandbox enabled
- Fixed: Plan mode crash when project config missing default fields
- Fixed: `temperatureOverride` being silently ignored in streaming API path
- Fixed: LSP shutdown/exit compatibility with strict language servers
- Improved: System prompts now guide model toward Read/Edit/Glob/Grep tools instead of bash equivalents
- Improved: PDF and request size error messages show actual limits (100 pages, 20MB)
- Reduced: Layout jitter when spinner appears/disappears during streaming

### v2.1.30 (2026-02-02)

- **⭐ PDF page range support**: `pages` parameter in Read tool for PDFs (e.g., `pages: "1-5"`) with lightweight references for large PDFs (>10 pages)
- **⭐ Pre-configured OAuth for MCP servers**: Built-in client credentials for servers without Dynamic Client Registration (Slack support via `--client-id` and `--client-secret`)
- **⭐ New `/debug` command**: Claude can help troubleshoot current session issues
- **Additional git flags**: Support for `git log` and `git show` read-only flags (`--topo-order`, `--cherry-pick`, `--format`, `--raw`)
- **Task tool metrics**: Results now include token count, tool uses, and duration
- **Reduced motion mode**: New config option for accessibility
- Fixed: Phantom "(no content)" text blocks in API history (reduces token waste)
- Fixed: Prompt cache not invalidating when tool schemas changed
- Fixed: 400 errors after `/login` with thinking blocks
- Fixed: Session resume hang with corrupted `parentUuid` cycles
- Fixed: Rate limit showing wrong "/upgrade" for Max 20x users
- Fixed: Permission dialogs stealing focus while typing
- Fixed: Subagents unable to access SDK MCP tools
- Fixed: Windows users with `.bashrc` unable to run bash
- Improved: Memory usage for `--resume` (68% reduction for many sessions)
- Improved: TaskStop displays stopped command description instead of generic message
- Changed: `/model` executes immediately instead of queuing
- [VSCode] Added multiline input in "Other" text fields (Shift+Enter for new lines)
- [VSCode] Fixed duplicate sessions in session list

### v2.1.29 (2026-01-31)

- **Performance**: Fixed startup performance issues when resuming sessions with saved hook context
- Significantly improved session recovery speed for long-duration sessions

### v2.1.27 (2026-01-29)

- **New**: `--from-pr` flag to resume sessions linked to a specific GitHub PR number or URL
- **New**: Sessions automatically linked to PRs when created via `gh pr create`
- Added tool call failures and denials to debug logs
- Fixed context management validation error for Bedrock/Vertex gateway users
- Fixed `/context` command not displaying colored output
- Fixed status bar duplicating background task indicator when PR status was shown
- [Windows] Fixed bash command execution failing for users with `.bashrc` files
- [Windows] Fixed console windows flashing when spawning child processes
- [VSCode] Fixed OAuth token expiration causing 401 errors after extended sessions

### v2.1.25 (2026-01-30)

- Fixed beta header validation for Bedrock and Vertex gateway users: Ensures `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1` environment variable works correctly

### v2.1.23 (2026-01-29)

- **Customizable spinner verbs**: New `spinnerVerbs` setting allows personalization of spinner action words
- mTLS and corporate proxy connectivity fixes: Improved support for users behind corporate proxies with client certificates
- Per-user temp directory isolation: Prevents permission conflicts on shared systems
- Improved terminal rendering performance: Optimized screen data layout for faster updates
- Fixed: Prompt caching race condition causing 400 errors
- Fixed: Async hooks not canceling when headless streaming ends
- Fixed: Tab completion not updating input field
- Fixed: Ripgrep search timeouts returning empty results instead of errors
- Changed: Bash commands show timeout duration alongside elapsed time
- Changed: Merged PRs show purple status indicator in prompt footer
- [IDE] Fixed: Model options displaying incorrect region strings for Bedrock users in headless mode

### v2.1.22 (2026-01-28)

- Improved task UI performance with virtualization: Task list now uses virtual scrolling for better responsiveness with many tasks
- Vim selection and deletion fixes: Fixed visual mode selections and `dw` command behavior
- LSP improvements: Kotlin support, UTF-16 range handling, better error recovery
- Tasks now consistently use `task-N` IDs instead of internal UUIDs
- Fixed: `#` keyboard shortcut not working in task creation fields
- Fixed: Compact tool use rendering in chat history
- Fixed: Session URL escaping in git commit messages
- Fixed: Command output handling improvements

### v2.1.21 (2026-01-28)

- **Skills/commands can specify required/recommended Claude Code version**: Use `minClaudeCodeVersion` and `recommendedClaudeCodeVersion` in frontmatter
- **New TaskCreate fields**: `category` (testing, implementation, documentation, etc.), `checklist` (subtasks as markdown list), `parentId` (task hierarchy)
- **Automatic Claude Code update checking** at session start (respects auto-update settings)
- Tasks appear in `/context` output with 'Disable tasks' shortcut for quick toggling
- Improved task UI: Delete button added, better empty state messaging
- Fixed: Task deletion now properly removes all related task data
- Fixed: Shell environment variables expanded correctly in hook commands
- Fixed: Pasted URLs with parentheses properly formatted in markdown
- Fixed: Bash output capture for commands with large output

### v2.1.20 (2026-01-27)

- **New**: TaskUpdate tool can delete tasks via `status="deleted"`
- **New**: PR review status indicator in prompt footer: Shows PR state (approved, changes requested, pending, draft) as colored dot with clickable link
- Arrow key history navigation in vim normal mode when cursor cannot move further
- External editor shortcut (Ctrl+G) added to help menu
- Support for loading CLAUDE.md from `--add-dir` directories (requires `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1`)
- Fixed: Session compaction issues causing full history load instead of compact summary
- Fixed: Agents ignoring user messages while actively working
- Fixed: Wide character (emoji, CJK) rendering artifacts
- Improved: Task list dynamically adjusts to terminal height
- Changed: Background agents prompt for tool permissions before launching
- Changed: Config backups timestamped and rotated (keeps 5 most recent)

### v2.1.19 (2026-01-25)

- **New**: `CLAUDE_CODE_ENABLE_TASKS` environment variable: Set to `false` to temporarily revert to old task system
- **New**: Argument shorthand in custom commands: Use `$0`, `$1`, etc. instead of verbose syntax
- [VSCode] Session forking and rewind functionality enabled for all users
- Fixed: Crashes on processors without AVX instruction support
- Fixed: Dangling Claude Code processes when terminal closed (SIGKILL fallback)
- Fixed: `/rename` and `/tag` not updating correct session when resuming from different directory (git worktrees)
- Fixed: Resuming sessions by custom title from different directory
- Fixed: Pasted text lost when using prompt stash (Ctrl+S) and restore
- Fixed: Agent list displaying "Sonnet (default)" instead of "Inherit (default)" for agents without explicit model
- Fixed: Backgrounded hook commands blocking session instead of returning early
- Fixed: File write preview omitting empty lines
- Changed: Skills without additional permissions/hooks allowed without approval
- [SDK] Added replay of queued_command attachment messages when `replayUserMessages` enabled

**⚠️ Breaking**:
- Indexed argument syntax changed: `$ARGUMENTS.0` → `$ARGUMENTS[0]` (bracket syntax)

### v2.1.18 (2026-01-24) ⭐

- ⭐ **Customizable keyboard shortcuts**: Configure keybindings per context, create chord sequences, personalize workflow
- Run `/keybindings` to get started
- Learn more: [code.claude.com/docs/en/keybindings](https://code.claude.com/docs/en/keybindings)

### v2.1.17 (2026-01-23)

- Fix: Crashes on processors without AVX instruction support

### v2.1.16 (2026-01-22) ⭐

- ⭐ **New task management system** with dependency tracking
- [VSCode] Native plugin management support
- [VSCode] OAuth users can browse and resume remote sessions from Sessions dialog
- Fixed: Out-of-memory crashes when resuming sessions with heavy subagent usage
- Fixed: "Context remaining" warning not hidden after `/compact`
- [IDE] Fixed race condition on Windows where sidebar view container wouldn't appear

### v2.1.15 (2026-01-22)

- **⚠️ Deprecation notice for npm installations**: Run `claude install` or see [getting-started docs](https://code.claude.com/docs/en/getting-started)
- Improved UI rendering performance with React Compiler
- Fixed: MCP stdio server timeout not killing child process, which could cause UI freezes

### v2.1.14 (2026-01-21)

- **History-based autocomplete in bash mode**: Type `!` followed by a partial command and press Tab to complete from bash history
- Search functionality in installed plugins list
- Support for pinning plugins to specific git commit SHAs for exact version control
- Fixed: Context window blocking limit calculated too aggressively (~65% instead of ~98%)
- Fixed: Memory issues and leaks in long-running sessions with parallel subagents
- Fixed: `@` symbol incorrectly triggering file autocomplete in bash mode
- Fixed: Slash command autocomplete selecting wrong command for similar names
- Improved: Backspace deletes pasted text as single token

### v2.1.12 (2026-01-18)

- Bug fix: Message rendering

### v2.1.11 (2026-01-17)

- Fix: Excessive MCP connection requests for HTTP/SSE transports

### v2.1.10 (2026-01-17)

- New `Setup` hook event (--init, --init-only, --maintenance flags)
- Keyboard shortcut 'c' to copy OAuth URL
- File suggestions show as removable attachments
- [VSCode] Plugin install count + trust warnings

### v2.1.9 (2026-01-16)

- **`auto:N` syntax for MCP tool search threshold**: Configure when Tool Search activates: `ENABLE_TOOL_SEARCH=auto:5` (5% context), `auto:10` (default), `auto:20` (conservative). See [architecture.md](./architecture.md#mcp-tool-search-lazy-loading) for details.
- `plansDirectory` setting for custom plan file locations
- Session URL attribution to commits/PRs from web sessions
- PreToolUse hooks can return `additionalContext`
- `${CLAUDE_SESSION_ID}` string substitution for skills

### v2.1.7 (2026-01-15)

- `showTurnDuration` setting to hide turn duration messages
- **MCP Tool Search auto mode enabled by default**: Lazy loading for MCP tools when definitions exceed 10% of context. Based on Anthropic's [Advanced Tool Use](https://www.anthropic.com/engineering/advanced-tool-use) API feature. Result: **85% token reduction** on tool definitions, improved tool selection accuracy (Opus 4: 49%→74%, Opus 4.5: 79.5%→88.1%)
- Inline display of agent final response in task notifications

**⚠️ Breaking**:
- OAuth/API Console URLs changed: `console.anthropic.com` → `platform.claude.com`
- Security fix: Wildcard permission rules could match compound commands

### v2.1.6 (2026-01-14)

- Search functionality in `/config` command
- Date range filtering in `/stats` (press `r` to cycle)
- Auto-discovery of skills from nested `.claude/skills` directories
- Updates section in `/doctor` showing auto-update channel

**⚠️ Security Fix**: Permission bypass via shell line continuation

### v2.1.5 (2026-01-13)

- `CLAUDE_CODE_TMPDIR` environment variable for custom temp directory

### v2.1.4 (2026-01-12)

- `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS` environment variable

### v2.1.3 (2026-01-11)

- Merged slash commands and skills (simplified mental model)
- Release channel toggle (stable/latest) in `/config`
- `/doctor` warnings for unreachable permission rules

### v2.1.2 (2026-01-10)

- Windows Package Manager (winget) support
- Clickable hyperlinks for file paths (OSC 8 terminals)
- Shift+Tab shortcut in plan mode for auto-accept edits
- Large bash outputs saved to disk instead of truncated

**⚠️ Breaking**:
- Security fix: Command injection in bash command processing
- Deprecated: `C:\ProgramData\ClaudeCode` managed settings path

### v2.1.0 (2026-01-08) ⭐ MAJOR

**Highlights**:
- ⭐ **Automatic skill hot-reload**: Skills modified in `~/.claude/skills` or `.claude/skills` immediately available
- ⭐ **Shift+Enter works OOTB** in iTerm2, WezTerm, Ghostty, Kitty
- ⭐ **New Vim motions**: `;` `,` `y` `yy` `Y` `p` `P` text objects (`iw` `aw` `i"` etc.) `>>` `<<` `J`
- **Unified Ctrl+B** for backgrounding all running tasks
- `/plan` command shortcut to enable plan mode
- Slash command autocomplete anywhere in input
- `language` setting for response language (e.g., `language: "japanese"`)
- Skills `context: fork` support for forked sub-agent context
- Hooks support in agent/skill/command frontmatter
- MCP `list_changed` notifications support
- `/teleport` and `/remote-env` commands for web sessions
- Disable specific agents with `Task(AgentName)` syntax
- `--tools` flag in interactive mode
- YAML-style lists in frontmatter `allowed-tools`

**⚠️ Breaking**:
- OAuth URLs: `console.anthropic.com` → `platform.claude.com`
- Removed permission prompt for entering plan mode
- [SDK] Minimum zod peer dependency: `^4.0.0`

---

## 2.0.x series (november 2025 - January 2026)

### v2.0.76 (2026-01-05)

- Fix: macOS code-sign warning with Claude in Chrome

### v2.0.74 (2026-01-04) ⭐

- ⭐ **LSP (Language Server Protocol) tool** for code intelligence (go-to-definition, find references, hover)
- `/terminal-setup` for Kitty, Alacritty, Zed, Warp
- Ctrl+T in `/theme` to toggle syntax highlighting
- Grouped skills/agents by source in `/context`

### v2.0.72 (2026-01-02) ⭐

- ⭐ **Claude in Chrome (Beta)**: Control browser directly from Claude Code
- Reduced terminal flickering
- QR code for mobile app download
- Thinking toggle changed: Tab → Alt+T

### v2.0.70 (2025-12-30)

- Enter key accepts/submits prompt suggestions immediately
- Wildcard syntax `mcp__server__*` for MCP tool permissions
- Auto-update toggle for plugin marketplaces
- 3x memory usage improvement for large conversations

**⚠️ Breaking**: Removed `#` shortcut for quick memory entry

### v2.0.67 (2025-12-26) ⭐

- ⭐ **Thinking mode enabled by default for Opus 4.5**
- Thinking config moved to `/config`
- Search in `/permissions` with `/` shortcut

### v2.0.64 (2025-12-22) ⭐

- ⭐ **Instant auto-compacting**
- ⭐ **Async agents and bash commands** with wake-up messages
- `/stats` with usage graphs, streaks, favorite model
- Named sessions: `/rename`, `/resume <name>`
- Support for `.claude/rules/` directory
- Image dimension metadata for coordinate mappings

### v2.0.60 (2025-12-18) ⭐

- ⭐ **Background agents**: Agents run while you work
- `--disable-slash-commands` CLI flag
- Model name in Co-Authored-By commits
- `/mcp enable|disable [server-name]`

### v2.0.51 (2025-12-10) ⭐ MAJOR

- ⭐ **Opus 4.5 released**
- ⭐ **Claude Code for Desktop**
- Updated usage limits for Opus 4.5
- Plan Mode builds more precise plans

### v2.0.45 (2025-12-05) ⭐

- ⭐ **Microsoft Foundry support**
- `PermissionRequest` hook for auto-approve/deny
- `&` prefix for background tasks to web

### v2.0.28 (2025-11-18) ⭐

- ⭐ **Plan mode: introduced Plan subagent**
- Subagents: resume capability
- Subagents: dynamic model selection
- `--max-budget-usd` flag (SDK)
- Git-based plugins branch/tag support (`#branch`)

### v2.0.24 (2025-11-10)

- Claude Code Web: Web → CLI teleport
- Sandbox mode for BashTool (Linux & Mac)
- Bedrock: `awsAuthRefresh` output display

---

## Breaking changes summary

### URLs

| Version | Change |
|---------|--------|
| v2.1.0, v2.1.7 | OAuth/API Console: `console.anthropic.com` → `platform.claude.com` |

### Windows

| Version | Change |
|---------|--------|
| v2.0.58 | Managed settings prefer `C:\Program Files\ClaudeCode` |
| v2.1.2 | Deprecated `C:\ProgramData\ClaudeCode` path |

### SDK / agent tool

| Version | Change |
|---------|--------|
| v2.0.25 | Removed legacy SDK entrypoint → `@anthropic-ai/claude-agent-sdk` |
| v2.1.0 | Minimum zod peer dependency: `^4.0.0` |
| v2.1.77 | `Agent` tool no longer accepts `resume` parameter (use `SendMessage({to: agentId})` instead) |
| v2.1.212 | Task tool's `mode` parameter deprecated (now ignored); subagents inherit the parent session's permission mode |
| v2.1.217 | Subagent nesting disabled by default, and concurrent subagents capped at 20 (`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`) |
| v2.1.219 | Subagent nesting restored to depth 3 by default; set `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=1` to disable |
| v2.1.224 | Removed the 200-subagent-per-session spawn cap; concurrency and depth limits still apply |
| v2.1.232 | Subagent forking on by default: `subagent_type: "fork"` inherits the full conversation and prompt cache, and non-teammate agent spawns run in the background |
| v2.1.349 | Default limit on concurrently running subagents raised from 20 to 64 (32 with 4 GB of memory or less); `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` still sets another |

### Models and behavior

| Version | Change |
|---------|--------|
| v2.1.354 | Saved Opus 5.5 and Sonnet 5.5 picks move to Opus 5.6 and Sonnet 5.6, whose effort starts at medium. The default Opus requires data retention without confirmed zero data retention. `sonnet` and `opusplan` become Sonnet 5.6 on most Bedrock regions and Claude Platform on AWS, which turns the to-do list off. Sonnet 5.6 refuses `CLAUDE_CODE_EXTRA_BODY` thinking set to `disabled` or `between_tools`. |
| v2.1.353 | `x-api-key` with `ANTHROPIC_AUTH_TOKEN` and a custom base URL comes only from `ANTHROPIC_API_KEY`, `apiKeyHelper` or a custom header. User-level `disableAllHooks`, `disableSkillShellExecution` and `"skipWebFetchPreflight": false` win over a project's `.claude/settings.json`. `mcp_tool` hooks can block when their server connection is lost. |
| v2.1.352 | Auto mode blocks a flagged recursive delete even under an ask rule. Commands over a minute old move to the background when a subagent has a message on cloud providers or with telemetry off. Sessions with custom certificate or TLS settings send some requests under `/v1/messages/` (all paid subscriptions behind a proxy from January 5, 2027). |
| v2.1.349 | Sandbox network prompt fails an unallowed site at once and asks after the turn. Sandboxed shell startup files run in an empty folder, so project-only aliases don't load. Claude's `git status`, `diff` and `log` ask first outside auto mode when you trust only a folder inside the repository. |
| v2.1.348 | `MEMORY.md` is no longer presented as strict instructions (put strict rules in `CLAUDE.md`). VS Code and `claude -p` stop before a Claude plan's chat continues on a Console API key. `!` shell lines with piped arguments beyond one plain word are left for Claude to run in `claude -p`. |
| v2.1.347 | When `CLAUDE_CONFIG_DIR` is set, `~/.claude` instructions stop loading. TLS refuses certificates not marked as a certificate authority. `Bash(rm *)`-style allow rules no longer cover commands run through `xargs`. `$N` in skills and commands is one digit. |
| v2.1.346 | `claude -p` exits 1 when a skill or custom command can't build its prompt. Background MCP tool results over 50,000 characters go to a file. The sandbox keeps Claude Code's own program read-only. Failed turns carry the OpenTelemetry error status. |
| v2.1.345 | Auto mode ignores approvals from hooks of skills, commands and agents, and `sandbox.autoAllowBashIfSandboxed` no longer approves sandboxed Bash commands. Actions planned after a question no longer run. Invalid managed `sandbox` values are no longer ignored. |
| v2.1.341 | Sandboxed commands no longer read saved SSH and cloud logins by default (`sandbox.filesystem.allowRead` or `sandbox.credentials.preset: "none"`). `claude -p` stops before continuing another account's session (rolling out). Dialog key hints are lower case. |
| v2.1.340 | Accept edits mode asks before every `mv` (unattended runs need `Bash(mv *)`). Project and plugin skills, commands and agents with frontmatter over 64 KB no longer load. Windows Bash commands treat backslashes as Git Bash does. |
| v2.1.339 | Ahead-of-time binaries ignore `BUN_INSPECT` and most `BUN_OPTIONS` and need a 540 KB stack limit. Remote Control asks before turning on by default. Numeric env vars read `64k` as 64000 and ignore durations such as `60s`. |
| v2.1.337 | `claude -p` and SDK runs exit 1 with `is_error: true` when auto mode could not check an action (`CLAUDE_CODE_DISABLE_UNCHECKED_ACTIONS_ERROR=1` opts out). |
| v2.1.336 | Status line `used_percentage` and `remaining_percentage` count against the auto-compact window, like `/context`. |
| v2.1.335 | Enterprise Admin Console organizations stop local MCP servers when "Allow local MCP servers" is off. `ssh.bitbucket.org` is treated as Bitbucket Cloud. |
| v2.1.334 | Auto-compact's per-model auto setting moves to near 400K on most current 1M models, `-p` and SDK runs included (rolling out). |
| v2.1.333 | Compaction no longer re-attaches uploaded files, downloads or saved tool results. `--allowedTools` and `--tools` stop the launch on some multi-value lists. |
| v2.1.332 | `sonnet` resolves to Sonnet 5.5 on Agent Platform and Foundry, Sonnet 5 on Bedrock Mantle and stays Sonnet 4.5 on Amazon Bedrock. Foundry defaults to Sonnet 5.5. Desktop Code tab OpenTelemetry `service.name` is `claude-code-desktop`. |
| v2.1.331 | A `PermissionDenied` hook's `retry: true` tells Claude to retry only if you asked for the call. Auto-update of managed marketplaces by default is announced for a future release. |
| v2.1.330 | More `rm` commands aimed at the root, home, a top-level folder or the working folder ask or are refused. `deniedMcpServers` name entries hide only the named claude.ai connector; deny the exact URL to block every connector there. |
| v2.1.329 | In Code Mode, a `PreToolUse` hook that errors no longer refuses a script's tool call (`"onFailure": "block"` restores refusal). Most scheduled tasks saved by earlier versions need scheduling again in new signed-in sessions. |
| v2.1.328 | Managed `PostToolUse` hooks skip calls refused before they ran, Code Mode skips `UserPromptSubmit` hooks on script output, and a `PermissionRequest` rewrite to a sandbox-excluded command runs outside the sandbox. |
| v2.1.327 | `permissions.blockReadsOutsideWorkingDirectories` asks about or refuses more Bash commands, some symbolic links are refused, and auto mode ignores more run-any-package allow rules such as `Bash(pnpm dlx *)`. |
| v2.1.326 | Remote Control requires proxies to accept CONNECT. More shell calls can require approval or be denied, and hooks returning `decision: block` apply in more cases. |
| v2.1.323 | Unrecognized model IDs default to 1M (`CLAUDE_CODE_DISABLE_1M_CONTEXT=1` keeps 200K). The v1 MCP client is removed and `MCP_SDK_GENERATION=v1` selects v2 compatibility mode. |
| v2.1.319 | Auto mode with telemetry or feature flags off, including behind LLM gateways, no longer falls back to the built-in classifier; calls the server can't check are asked about or denied (`CLAUDE_CODE_AUTO_MODE_SERVER=0` keeps it). Self-paced `/loop` ends without a fallback wakeup (`CLAUDE_CODE_LOOP_KEEPALIVE=1` keeps it). |
| v2.1.318 | Claude Code no longer installs or updates the IDE extension when started in an IDE terminal. |
| v2.1.317 | The Read tool's "file unchanged" stub is removed: reading an unchanged file again returns its content. |
| v2.1.316 | Fast mode for Opus 4.8 is deprecated as of October 30, 2026 and scheduled for removal on November 30, 2026; after removal, fast mode requests on Opus 4.8 return an error with no fallback to standard Opus 4.8. Server-managed settings for Team and Enterprise logins apply without an approval prompt. |
| v2.1.312 | The `claude_code.safety_event` OpenTelemetry event is no longer sent. Unrecognized model names on Bedrock, Vertex, Foundry and Mantle get the shorter system prompt (`CLAUDE_CODE_SIMPLE_SYSTEM_PROMPT=0` keeps the full one). Prompt and agent hooks run at most 24 at a time per session. |
| v2.1.311 | Bedrock, Mantle, Vertex and Foundry load a signed model catalog from downloads.claude.ai (`CLAUDE_CODE_MODEL_CATALOG=off` turns it off). JSON output escapes DEL, C1 control and Unicode format characters as `\uXXXX`. `DISABLE_COMPACT` in settings or a mod can only turn compaction off. |
| v2.1.287 | Opus 4.7+ and Fable use a 1M context window by default on Bedrock, Vertex, Foundry and the Claude apps gateway, with no `[1m]` suffix; `CLAUDE_CODE_DISABLE_1M_CONTEXT=1` keeps 200K. |
| v2.1.287 | MCP servers on the 2025-11-25 protocol can send URL prompts; if a server no longer connects, add `"bareElicitationCapability": true` to its MCP config entry. MCP `alwaysLoad: false` now defers all of that server's tools behind tool search. |
| v2.1.287 | The OpenTelemetry `user_prompt` event carries `prompt_text`, a copy of `prompt`; drop or mask it wherever `prompt` is dropped or masked. Replies from `claude agents` arrive as queued messages. |
| v2.1.286 | `--bare` connects only the MCP servers named on the command line, sends no system reminders and starts no background tasks; a shell command reaching its timeout under `--bare` stops instead of moving to the background. |
| v2.1.286 | Plugin installs refuse npm sources that are git repositories or folders and install plugin dependencies only from registry packages; failed API requests share one retry limit per model call (at most 14 requests by default). |
| v2.1.286 | VS Code: Stop and Escape end only the current turn; background agents keep running and are stopped one by one from the agent map. |
| v2.1.285 | Background Bash and PowerShell commands stop after their `timeout` with `run_in_background` (default 30 min, max 2 h); Claude is notified when one is stopped. |
| v2.1.285 | Sessions behind a custom `ANTHROPIC_BASE_URL` use the 1M context window of models that have one (Opus 4.7+, Sonnet 5+, Fable); run `/autocompact 200k` if the gateway stops at 200K. |
| v2.1.285 | `claude -p` and Python Agent SDK sessions on third-party providers or with telemetry off start in auto mode when no permission mode is configured; `--permission-mode` still overrides it. |
| v2.1.284 | Interactive terminal and VS Code sessions start in auto mode when no permission mode is configured, on every plan and provider; `permissions.defaultMode` still overrides it. |
| v2.1.284 | Ultracode is a separate `/effort` toggle (Tab, or `/effort ultracode [on\|off]`) and no longer forces xhigh effort. |
| v2.1.284 | Under managed `allowManagedPermissionRulesOnly`, only plugins from an official Anthropic source or a source managed settings vouch for keep `allowed-tools` pre-approval; marketplace, claude.ai and npm plugins lose it. |
| v2.1.283 | Interactive sessions on third-party providers or with telemetry off start in auto mode when no permission mode is configured; `permissions.defaultMode` still overrides it. |
| v2.1.283 | `Skill(anthropic-skills:<name>)` deny rules also block that skill when Claude Desktop delivers it as a plugin; `claude plugin eval` refuses git versions older than 2.31. |
| v2.1.282 | Project and local settings ignore OpenTelemetry variables that turn on export, set its endpoint or capture content, such as `CLAUDE_CODE_ENABLE_TELEMETRY` and `OTEL_LOG_*`. |
| v2.1.282 | Auto mode uses the server-side classifier by default on a direct Anthropic API connection when telemetry is off; `CLAUDE_CODE_AUTO_MODE_SERVER=0` opts out. |
| v2.1.282 | `sandbox.excludedCommands` ignores project and local entries when managed settings or `--settings` set `allowUnsandboxedCommands: false`, or managed `allowManagedDomainsOnly: true`. |
| v2.1.282 | Skill folders, command files and workflow commands in the `anthropic-skills` namespace no longer load, and MCP servers named `anthropic-skills` list no skills or prompts; the same `claude-ai` reservation was reverted in 2.1.283. |
| v2.1.281 | Older CLI versions skip settings files containing `"attribution": false`; keep the object form in files shared across versions. |
| v2.1.281 | Server-side auto mode review now also gates read-only and sandboxed shell commands; `CLAUDE_CODE_AUTO_MODE_SERVER=0` also opts out on direct Anthropic API connections, where the local classifier counts toward usage. |
| v2.1.281 | Dangerous-rm prompts in auto and bypass modes deny after two unanswered minutes; `CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT=1` disables the timeout. |
| v2.1.281 | Self-hosted runner wrappers and command hooks that append system prompts must use `--system-prompt-file` or `--append-system-prompt-file`. |
| v2.1.280 | Pro and Team Standard default to Opus instead of Sonnet; newly released models no longer inherit effort levels saved before effort became per-model. |
| v2.1.280 | `PermissionRequest` no longer runs agent-type hooks; use command or HTTP hooks. |
| v2.1.280 | Marketplaces with names imitating reserved marketplace names are refused and existing ones stop loading. |
| v2.1.280 | Dialog confirmation uses Enter/Esc instead of stray y/n keys; explicit confirm:yes/confirm:no bindings restore y/n. Fullscreen ctrl+l/cmd+k redraws instead of clearing the transcript. |
| v2.1.278 | Auto mode defaults to the server-side classifier on the Claude API, Enterprise, Bedrock, Vertex, Foundry and gateways; `CLAUDE_CODE_AUTO_MODE_SERVER=0` opts out on the cloud providers and gateways. |
| v2.1.277 | TaskOutput tool removed; background task output is read with Read, and `taskOutputMaxChars` and `TASK_MAX_OUTPUT_LENGTH` no longer have any effect. |
| v2.1.277 | A project with no `CLAUDE.md` loads `AGENTS.md` as its project instructions; change it under "Project instructions" in `/config`. |
| v2.1.274 | `"type": "sdk"` MCP entries outside an SDK host application are skipped with a warning. |
| v2.1.274 | Bedrock, Vertex, Foundry and telemetry-disabled installs default to the v2 MCP client and MCP 2026-07-28 negotiation; opt out with `MCP_SDK_GENERATION=v1` or `MCP_PROTOCOL_NEGOTIATION=legacy`. |
| v2.1.274 | `/code-review` uses inline review prompts instead of many review subagents for models without tuned settings; plugin and marketplace clones leave Git LFS files as pointers. |
| v2.1.273 | Auto mode on Bedrock, Vertex and Foundry uses the local classifier by default; `CLAUDE_CODE_AUTO_MODE_SERVER=1` restores the server-side classifier. |
| v2.1.273 | Unanalyzable Bash lines (`eval`, `env -C`) prompt again instead of being denied by Read/Edit deny rules, reverting v2.1.268. |
| v2.1.271 | Monitor watches always have a deadline (30 minutes maximum, 10 in single-prompt `-p` runs); the no-timeout `persistent` option is removed. |
| v2.1.271 | In auto mode, inline `!` shell commands in skills and slash commands follow default-mode permission rules instead of the classifier. |
| v2.1.271 | Dynamic workflows default to the small size on Pro plans, and the medium size guideline drops from 15 to 10 agents. |
| v2.1.268 | Plain `WebFetch` deny/ask rules no longer gate Artifact reads or updates; use `Artifact` or `WebFetch(domain:claude.ai)`. |
| v2.1.265 | Managed `forceLoginGatewayUrl` now selects gateway authentication at startup; leftover claude.ai credentials or API keys are not used. |
| v2.1.68 | Opus 4 and Opus 4.1 removed from the Claude Code first-party API, auto-migrated to Opus 4.6 |
| v2.1.218 | Skills with `context: fork` run in the background by default; opt out with `background: false` |
| v2.1.218 | Agent markdown files reject agent names containing `:`, reserved for plugin namespacing |
| v2.1.218 | `/deep-research` starts only when invoked manually; Claude no longer launches it on its own |
| v2.1.219 | Opus 4.7 removed from fast mode; `/fast` applies to Opus 5 and Opus 4.8 only |
| v2.1.219 | Dynamic workflows default to a medium size guideline (fewer than 15 agents); change with Dynamic workflow size in `/config` |
| v2.1.224 | `/feedback` transcript share also uploads the last request's system prompt (including `CLAUDE.md`), tool definitions, and model parameters, with consent; secrets stay redacted |
| v2.1.228 | Write tool lets newer models overwrite a file they have not read this session, matching Edit; older models still require the read |
| v2.1.229 | `/commit-push-pr` no longer auto-approves git/gh commands carrying `--force`, `--amend`, `--no-verify` |
| v2.1.229 | Self-hosted runner on Windows requires an explicit `--base-dir`; no default checkout directory |
| v2.1.232 | `sandbox.ripgrep` honored only from user, managed, and `--settings` settings; project settings can no longer override it |

### API ecosystem

| Date | Feature |
|------|---------|
| 2026-01-29 | **Structured Outputs GA**: `output_config.format` replaces `output_format`. [Structured Outputs docs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) |
| 2026-04-30 | **1M context beta retired**: `context-1m-2025-08-07` header no longer accepted for Sonnet 4.5/4: requests >200k tokens error. Migrate to Sonnet 4.6 or Opus 4.6. |

### Shortcuts

| Version | Change |
|---------|--------|
| v2.0.70 | Removed `#` shortcut for quick memory entry |
| v2.1.153 | `modelPicker:setAsDefault` keybinding renamed to `modelPicker:thisSessionOnly` in `keybindings.json` |

### Security fixes

| Version | Issue |
|---------|-------|
| v2.1.326 | Managed `PreToolUse` denials now appear in OpenTelemetry and `permission_denials`. |
| v2.1.325 | Fixed a security issue when decoding zstd responses. |
| v2.1.321 | MCP OAuth requests no longer send secrets such as refresh tokens to another host on a redirect, read-only Bash commands no longer run outside the sandbox without a prompt, Bash permission checks judge writes from the right folder, and deny rules cover the file a `cp` or `mv` into a directory writes |
| v2.1.319 | Monitor's WebSocket watch follows every Bash rule, and an exact Bash or PowerShell ask rule is refused when a broader deny rule covers the command |
| v2.1.317 | A web or shell tool call that would send the account email address to the network asks first |
| v2.1.316 | `--restricted` sessions no longer upload files from outside the working directories under a Read allow rule, PowerShell hooks that start with a type cast, `param`, `using` or an attribute block on exit code 2, and the Claude apps gateway checks every model a request names |
| v2.1.314 | Sandbox protections apply to worktrees entered by `claude -p --resume` or `--continue`, Bash-matching hooks run on Monitor tool commands, `--setting-sources` exclusions hold for auto mode rules and permission consents, and remote-only `forceRemoteSettingsRefresh` no longer lapses when the stored copy expires |
| v2.1.300 | A login refused by `forceLoginOrgUUID` no longer leaves the refused organization's token stored, hook `updatedInput` is validated like Claude's own input (unknown keys dropped, rejected input denies the call) |
| v2.1.299 | Sandboxed commands can no longer write into a `--plugin-dir` folder, reach macOS denied paths through a symlink or keep glob grants after a symlink swap; plan mode no longer runs writes a hook allowed; third-party gateway API keys stay out of Anthropic requests; MCP servers wait for policy checks; Windows guard hooks fail closed without Git for Windows |
| v2.1.296 | Bash commands that assign and use `BASH_ARGV0` prompt instead of auto-approving, managed `PreToolUse` deny hooks with `"continue": false` end the turn, cloud sessions run auto mode checks on Claude in Chrome actions, Git Bash `rm -rf /c/Users/<name>` asks in bypass mode on Windows |
| v2.1.295 | `--tools` and `--restricted` cover built-in tools registered after launch, Claude in Chrome `host:80` deny rules apply to `http://` pages, mod guard hooks no longer see truncated tool input or miss calls made during a mod reload |
| v2.1.294 | Instruction-style `prompt` and `agent` hooks ("Block commands that...") block what they describe instead of allowing it |
| v2.1.287 | Dangerous `rm` keeps its always-ask safeguard when combined with a redirect to a `~` or wildcard path, per-tool permission ceilings enforced for an MCP tool named `__proto__`, shell writes through repo-committed symlinks to sensitive files wait for a person |
| v2.1.286 | Credential values hidden in MCP error messages, percent-encoded Bearer tokens, secrets with invisible characters in key names and URL passwords with punctuation fully redacted, plugin installs limited to registry npm packages |
| v2.1.285 | PowerShell deny and ask rules no longer skipped when the command parser fails to start, `Artifact` allow rules no longer cover files outside the working directories, URL passwords with `@` fully redacted |
| v2.1.284 | Plugin `allowed-tools` pre-approval limited to trusted sources under `allowManagedPermissionRulesOnly`, externally symlinked rules and `.claude` directories require approval, unvalidated `ANTHROPIC_FOUNDRY_RESOURCE` values refused |
| v2.1.283 | Windows PowerShell `cmd /c` deletions of drive roots and the home folder blocked, invalid managed `sandbox` values fail closed |
| v2.1.282 | Repository and user skill `allowed-tools` pre-approval blocked under `allowManagedPermissionRulesOnly`, mistyped managed lock keys enforced, project-level OpenTelemetry export ignored |
| v2.1.281 | Background-session workspace trust, inherited setting-source restrictions, NUL permission rules and command-substitution-only recursive removal checks |
| v2.1.280 | Symlinked writes checked at the destination, reserved marketplace impersonation rejected and artifact republish access rules preserved |
| v2.1.277 | `sandbox.excludedCommands` glob exempting a whole compound Bash command when one part matched; subagent results now framed as subagent output |
| v2.1.275 | Passwords and tokens shown in plugin and marketplace URLs; `SubagentStop` `matcher` firing for empty agent types; sandboxed Bash blocked from project folders named `hooks/` or `config/` |
| v2.1.274 | MCP-config secrets shown in connection errors; Bash special-variable permission checks; nested shell expansions in worktree-isolated sessions |
| v2.1.273 | Unanalyzable Bash commands skipping the prompt under `blockReadsOutsideWorkingDirectories`; subshell-hidden `rm` in bypass mode; managed MCP restrictions ignored alongside server-managed settings |
| v2.1.271 | Per-command `allowed_domains` scope host access to the reviewed command in auto mode with sandboxing; four Bash permission-check gaps closed |
| v2.1.269 | Plugin archive access, Bash `tee` destination checks and negated permission-rule scope |
| v2.1.268 | Symlinked-path deny/ask rules, untrusted teammate definitions and MCP/plugin secret redaction |
| v2.1.267 | Unreadable managed hook/channel allowlists fail closed; marketplace backslash containment bypass closed |
| v2.1.265 | Plugin backslash containment bypass and nested-repository git clean filters in status/diff probes |
| v2.1.2 | Command injection in bash command processing |
| v2.1.6 | Shell line continuation permission bypass |
| v2.1.7 | Wildcard permission rules compound commands |
| v2.1.38 | Heredoc delimiter command smuggling prevention |

### Syntax

| Version | Change |
|---------|--------|
| v2.1.19 | Indexed argument syntax changed: `$ARGUMENTS.0` → `$ARGUMENTS[0]` (bracket syntax) |
| v2.1.210 | `Write(path)`, `NotebookEdit(path)`, and `Glob(path)` permission rules now warn at startup. Use `Edit(path)` or `Read(path)` instead |
| v2.1.214 | Single-segment `dir/**` hook `if:` conditions match only `<cwd>/dir`. Write `**/dir/**` for any-depth matching (`deny`/`ask` permission rules keep any-depth) |
| v2.1.214 | `file -m`/`--magic-file`/`-f`/`--files-from` and `docker` daemon-redirect flags (`--url`, `--connection`, `--identity`) now require permission |

---

## Milestone features

| Version | Key Features |
|---------|--------------|
| **v2.1.354** | Claude Opus 5.6 and Sonnet 5.6 become the default Opus and Sonnet models with 1M context ($4/$20 and $2/$10 per Mtok), and connectors can send and receive local files |
| **v2.1.353** | Skills from MCP servers become generally available, and auto mode is shown the block rules from your settings |
| **v2.1.352** | `/code-review --stack` reviews stacked branches in one run, and permission rules can target one MCP tool parameter |
| **v2.1.347** | `/eval-builder` tests `/code-review` on past pull requests, a prompt allows actions auto mode blocked, and `rm` refuses home, disk and top-level system folders |
| **v2.1.339** | Prompt before a conversation continues on another account or organization (`CLAUDE_CODE_DISABLE_ACCOUNT_DIALOG=1` turns it off), Haiku 5.5 on Bedrock, Vertex and Foundry, ahead-of-time compiled binaries |
| **v2.1.335** | `claude mcp add --web` for claude.ai connectors, the `Interrupt` hook event and click-to-view files in fullscreen |
| **v2.1.332** | Skills from MCP servers (beta) and the `PreSkillShellCommand` hook event |
| **v2.1.330** | Sign-in to Enterprise Admin Console organizations, the built-in easel chart mod, and scheduled tasks and `/loop` running up to 30 days |
| **v2.1.323** | Experimental opt-in Code Mode calls tools from JavaScript, and plugins can require a Claude Code version range. |
| **v2.1.321** | Claude Fable 5.2 becomes the default Fable model with 1M context ($8/$40 per Mtok); MCP OAuth secret-redirect and sandbox-bypass security fixes |
| **v2.1.299** | Idle compaction before the one-hour prompt cache expires; sandbox `--plugin-dir` and symlink escape fixes; MCP allow rules scoped to the named server |
| **v2.1.293** | Claude Haiku 5.5 becomes the default Haiku model on the Anthropic API with 1M context ($0.10/$0.50 per Mtok) |
| **v2.1.287** | Claude Mods let plugins modify deeper Claude Code behavior, with the built-in "You should know" side-agent mod; Opus 4.7+ and Fable default to 1M context on Bedrock, Vertex, Foundry and the Claude apps gateway |
| **v2.1.284** | Sonnet 5.5 becomes the default Sonnet model on the Anthropic API with 1M context; interactive terminal and VS Code sessions start in auto mode when no permission mode is configured; Ultracode becomes a separate `/effort` toggle |
| **v2.1.280** | Opus 5.5 becomes the default Opus model with 1M context; Pro and Team Standard default to Opus; VS Code adds status, sandbox, Chrome, export and skills dialogs |
| **v2.1.277** | `AGENTS.md` read as project instructions when no `CLAUDE.md` is present, subagent results framed as subagent output, TaskOutput tool removed, egress-boundary and static-header options for Claude apps gateways |
| **v2.1.275** | claude.ai skills and plugins sync into terminal sessions, send-now key for queued messages, `/plugin install --marketplace` |
| **v2.1.271** | Per-command `allowed_domains` for Bash, PowerShell and Monitor in auto mode with sandboxing, `omitClaudeMd` agent frontmatter, `--accept-command` for plugin install and update, Monitor `persistent` watches replaced by bounded deadlines |
| **v2.1.269** | `claude plugin eval` produces scored JSON/HTML reports; `/output-style` supports remote and headless sessions; VS Code gains an agent map and hook/permission dialogs |
| **v2.1.232** | Subagent forking on by default (fork inherits conversation + prompt cache), `@`-mention another session by name, GitLab plugin marketplaces and token redaction |
| **v2.1.224** | Self-hosted environments (`claude self-hosted-runner`) for Team and Enterprise, cross-session `SendMessage` across your machines, `archive` plugin source over HTTPS |
| **v2.1.219** | Claude Opus 5 becomes the default Opus model (1M context, fast mode $10/$50 per Mtok), `DirectoryAdded` hook, `sandbox.network.strictAllowlist`, subagent nesting restored to depth 3 |
| **v2.1.218** | `/code-review` runs as a background subagent, agent frontmatter hooks require workspace trust, `context: fork` skills background by default |
| **v2.1.217** | Concurrent subagent cap (default 20), `--max-budget-usd` halts background subagents, MCP truncated-output memory leak fixed |
| **v2.1.214** | Eight Bash permission-check security fixes, EndConversation tool, heartbeat for long-running tool calls, OTel message-level correlation attributes |
| **v2.1.212** | `/fork` copies the conversation into a new background session (in-session subagent renamed `/subtask`), WebSearch + subagent-spawn session caps, MCP calls auto-background after 2 min |
| **v2.1.208** | Screen reader mode (opt-in plain-text rendering), `vimInsertModeRemaps`, `CLAUDE_CODE_PROCESS_WRAPPER` corporate launcher support |
| **v2.1.198** | Subagents run in the background by default, Claude in Chrome generally available |
| **v2.1.197** | Claude Sonnet 5 becomes the default model, native 1M-token context, promotional pricing $2/$10 per Mtok through August 31 |
| **v2.1.69** | InstructionsLoaded hook, 4 security fixes, 15+ memory fixes, Voice STT 20 languages |
| **v2.1.68** | ultrathink re-introduced, Opus 4.6 medium effort default, Opus 4/4.1 removed |
| **v2.1.63** | HTTP hooks, worktree config sharing, /simplify + /batch bundled commands |
| **v2.1.32** | Opus 4.6, Agent teams preview, Automatic memory |
| **v2.1.18** | Customizable keyboard shortcuts with /keybindings |
| **v2.1.16** | New task management system with dependency tracking |
| **v2.1.0** | Skill hot-reload, Shift+Enter OOTB, Vim motions, /plan command |
| **v2.0.74** | LSP tool for code intelligence |
| **v2.0.72** | Claude in Chrome (browser control) |
| **v2.0.67** | Thinking mode default for Opus 4.5 |
| **v2.0.64** | Instant auto-compact, async agents, named sessions |
| **v2.0.60** | Background agents |
| **v2.0.51** | Opus 4.5, Claude Code for Desktop |
| **v2.0.45** | Microsoft Foundry, PermissionRequest hook |
| **v2.0.28** | Plan subagent, subagent resume/model selection |
| **v2.0.24** | Web teleport, Sandbox mode |

---

## Updating this document

1. **Watch**: [github.com/anthropics/claude-code/releases](https://github.com/anthropics/claude-code/releases)
2. **Update**: `machine-readable/claude-code-releases.yaml` (source of truth)
3. **Regenerate**: Update this markdown accordingly
4. **Sync landing**: Run `./scripts/check-landing-sync.sh`

---

*Last updated: 2026-09-12 | [Back to main guide](../ultimate-guide.md)*
