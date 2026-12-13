---
title: "Glossary"
description: "Definitions for Claude Code terminology"
---

# Glossary

Definitions for terms used throughout this guide. For model-level concepts (tokens, temperature, RAG), see the [Anthropic platform glossary](https://platform.claude.com/docs/en/about-claude/glossary).

For practical comparisons, read [AI Concept Boundaries](./ai-concept-boundaries.md): context versus memory, model versus harness, workflow versus agent, tools versus MCP, instructions versus execution controls, evaluation versus production evidence, and model architecture, size class, modality, and task labels. It includes seven scenarios with corrections, selectively adapted from Lexigraph with attribution.

---

## A

### Agent

A system in which a model chooses actions through a loop of instructions, tool calls, observations, and stopping conditions. In Claude Code, a custom subagent definition configures a specialized assistant for delegated work. See [Agent reference](https://code.claude.com/docs/en/how-claude-code-works). Compare [AI Concept Boundaries](./ai-concept-boundaries.md).

### Agent SDK

Libraries for building applications on Claude Code’s agent technology, with an agent loop, tools, session handling, and configuration. Distinct from directly calling the Messages API and implementing your own loop. See [Agent SDK reference](https://platform.claude.com/docs/en/agent-sdk/overview).

### Agent teams

Multiple independent Claude Code sessions coordinated by a team lead, with a shared task list and peer-to-peer messaging. Unlike subagents, which run within a single session, teammates each have their own context window and you can interact with any of them directly. This is an experimental feature; it requires `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` to enable. See [§4 Agents](../ultimate-guide.md#4-agents).

### Agent-computer interface

The commands, observations, feedback format, and interaction rules through which a model acts on a computer. A better interface can improve an agent without changing the model. [SWE-agent](https://arxiv.org/abs/2405.15793) uses this term for its repository-oriented command and feedback design. The interface is one component of a runtime harness, not only its visual UI.

### Agentic loop

The cycle Claude works through for every task: gather context, take action, verify results, repeat until done. Each tool use returns information that informs the next step. Most extension points (hooks, skills, MCP) plug into specific phases of this loop. See [Architecture: the master loop](./architecture.md#1-the-master-loop).

### AGENTS.md

A Markdown convention for repository instructions used by coding agents. Claude Code can load it according to the Project instructions setting and applicable `CLAUDE.md` or `CLAUDE.local.md` files. Support varies by session type. See [AGENTS.md reference](https://code.claude.com/docs/en/memory).

### Auto memory

Notes Claude writes for itself based on your corrections and preferences, stored per git repository under `~/.claude/projects/`. The first 200 lines or 25 KB of `MEMORY.md` loads at session start. All worktrees of the same repository share one auto memory directory. See [§3 Memory](../ultimate-guide.md#3-memory--settings).

### Auto mode

A permission mode that sends eligible actions to a classifier to decide whether they align with the user’s request, reducing routine approval prompts. Its coverage and configuration have exceptions, and it does not guarantee protection from prompt injection. See [§1.4 Permission Modes](../ultimate-guide.md#14-permission-modes). See [permission-mode coverage](https://code.claude.com/docs/en/permission-modes).

---

## B

### Bare mode

The `--bare` minimal-startup option that skips documented automatic discovery, including project instructions, auto memory, and extension content. Explicit inputs and settings still matter; for example, skills under an `--add-dir` directory can load. See [§9 Headless Mode](../ultimate-guide.md#headless-mode).

### Bundled skills

Prompt-based playbooks included with Claude Code, such as `/batch`, `/code-review`, `/debug`, and `/loop`. Unlike built-in commands (which execute fixed logic), bundled skills give Claude a detailed prompt and let it orchestrate the work. They can spawn agents, read files, and adapt to your codebase. See [§5 Skills](../ultimate-guide.md#5-skills).

---

## C

### `.claude` directory

Project or user configuration directories for instructions, rules, settings, skills, hooks, and subagent definitions. Main-session auto memory is stored separately under `~/.claude/projects/`. See [§3 Configuration](../ultimate-guide.md#3-memory--settings).

### Channel

An MCP server that pushes events into your running session so Claude can react to things that happen while you're away from the terminal. Channels can be two-way: Claude reads an inbound event and replies back through the same channel. Telegram, Discord, and iMessage are included in the research preview. See [§8 MCP](../ultimate-guide.md#8-mcp-servers).

### Checkpoint

A restore point created at each prompt you send. Claude Code snapshots files before every edit, so you can revert code, conversation, or both to an earlier state. Press `Esc` twice or run `/rewind` to restore. Checkpoints are local to the session, separate from git, and do not track changes made through the Bash tool. See [§2.4 Rewind](../ultimate-guide.md#24-rewind).

### Claude Managed Agents

Anthropic’s managed agent harness and execution infrastructure for long-running asynchronous tasks. A separate API product with documented beta status, platform support, and data-handling conditions. See [Claude Managed Agents reference](https://platform.claude.com/docs/en/managed-agents/overview).

### CLAUDE.md

A markdown file of persistent instructions you write for Claude, loaded at the start of every session as a user message after the system prompt. Put project conventions, architecture notes, and behavioral rules here. `CLAUDE.md` survives compaction and is re-read fresh from disk afterward. See [§3.1 Memory Files](../ultimate-guide.md#31-memory-files-claudemd).

### Code Mode

An experimental Claude Code interface in which the model writes JavaScript that invokes several tools in one step and selects which results return to context. It has its own permission, hook, and session-resumption behavior. See [Code Mode reference](https://code.claude.com/docs/en/code-mode).

### Compaction

Automatic summarization of your conversation when the context window approaches its limit. Older tool outputs clear first, then the conversation is summarized. `CLAUDE.md` and auto memory survive compaction and reload from disk; instructions given only in conversation may be lost. Run `/compact` to trigger manually. See [§2 Context Window](../ultimate-guide.md#2-core-concepts).

### Context

The information supplied to the model for its current work, including selected instructions, conversation, files, tool results, and memory. Distinct from the capacity of the context window. See [Context reference](https://cc.bruniaux.com/guide/ai-concept-boundaries/#context-context-window-and-memory). Compare [AI Concept Boundaries](./ai-concept-boundaries.md).

### Contract-first development

A workflow that versions an interface contract, generates repeatable artifacts, and tests named scenarios against it. Simulated checks do not establish authentication, authorization, or compatibility with a real provider. See [OpenAPI mock generation](https://orval.dev/docs/guides/msw/).

---

## D

### Dispatch

A phone-initiated task router that spawns a Claude Code session in the Desktop app when you send a coding task from the Claude mobile app. Your prompt routes to the right tool automatically. Available on Pro, Max, and Ultra plans (not Team or Enterprise). See [Desktop app](../ultimate-guide.md#desktop-app-claude-code-without-the-terminal).

### Dynamic workflows

JavaScript scripts that Claude writes to orchestrate subagents, with control flow and intermediate results held by the workflow runtime. Scripts can be inspected and rerun, with documented resume and budget limits. See [Dynamic workflows reference](https://code.claude.com/docs/en/workflows).

---

## E

### Effort level

A setting that steers supported adaptive reasoning. Available levels and defaults depend on the model and policy. It influences reasoning allocation, rather than guaranteeing a particular thinking-token count or quality. See [§2.5 Model Selection](../ultimate-guide.md#25-model-selection--thinking-guide).

### Evaluation

Measurement of a specified system on selected cases under defined conditions, using explicit criteria and judges. Evaluate the path as well as the final output, and keep production observations separate. See [Evaluation reference](https://cc.bruniaux.com/guide/ai-concept-boundaries/#evaluation-and-production-evidence). Continue with [Agent Evaluation](../roles/agent-evaluation.md).

### Evaluation case

A selected input or task, its starting conditions, and the behavior or outcome an evaluation checks. Repeated attempts on one case do not create new independent tasks. See [Evaluation case reference](https://cc.bruniaux.com/guide/agent-evaluation/). Continue with [Agent Evaluation](../roles/agent-evaluation.md).

### Evaluation judge

A deterministic check, human, model, or combination applying evaluation criteria. Record the evidence and judge configuration, and test disagreements rather than accepting a fluent explanation as proof. See [Evaluation judge reference](https://cc.bruniaux.com/guide/agent-evaluation/). Continue with [Agent Evaluation](../roles/agent-evaluation.md).

### Evaluation rubric

The criteria and decision rules used to judge an evaluation case. Define them before comparing treatments, including what counts as success, failure, abstention, or a required human decision. See [Evaluation rubric reference](https://cc.bruniaux.com/guide/agent-evaluation/). Continue with [Agent Evaluation](../roles/agent-evaluation.md).

### Extended thinking

Model reasoning before or between actions. Current models use adaptive reasoning and supported effort levels; manual `MAX_THINKING_TOKENS` budgets apply only where the selected model and client support them. See [§2.5 Model Selection](../ultimate-guide.md#25-model-selection--thinking-guide).

---

## F

### Fail-closed

Refusing a protected action when a required check cannot establish permission, including defined error and timeout cases. A hook needs the documented failure policy and tests to provide this behavior. See [Fail-closed reference](https://code.claude.com/docs/en/hooks).

---

## G

### Graph engineering

The design of an agent workflow as an explicit executable graph with versioned state, nodes, edges, routing conditions, joins, checkpoints, and recovery behavior. A graph can contain loops, but the two terms are not synonyms: a loop describes repeated feedback, while a graph describes the topology that routes work and state. The label is emerging rather than standardized. See [Loop & Graph Engineering](./loop-graph-engineering.md).

### Guardrail

A specified control limiting an operation or outcome. Name its enforcement boundary: a behavioral instruction, a permission rule, a sandbox, and an external approval do not stop the same actions. See [Guardrail reference](https://cc.bruniaux.com/guide/ai-concept-boundaries/#instructions-permissions-and-sandbox). Compare [AI Concept Boundaries](./ai-concept-boundaries.md).

---

## H

### Agent harness

The runtime around a model that executes an agent loop: it assembles context, exposes tools, applies permissions, preserves or restores state, and feeds tool results back to the model. Claude Code is a runtime harness; Claude is the model it runs. Do not confuse it with the repository harness, which is the project-specific layer of instructions, setup, state, and verification gates. See [Agent Harness Engineering](./agent-harness.md), the [Agent Harness Landscape](../ecosystem/agent-harness-landscape.md), and [§9.25 Repository Harness Engineering](../ultimate-guide.md#925-harness-engineering).

### Evaluation harness

A repeatable setup that runs an agent or model against defined tasks and records outcomes, costs, traces, or scores. An evaluation harness measures a system; it does not need to own the system's interactive tool loop or act on a repository. SWE-bench tooling is an evaluation harness, while SWE-agent is a coding runtime that can be evaluated with one. See [Agent Evaluation](../roles/agent-evaluation.md).

### Harness optimizer

An outer-loop system that proposes changes to a target harness, evaluates candidate versions, and retains or rejects those changes against defined metrics. Its search target may include prompts, context rules, tools, control flow, verification, or memory policy. A harness optimizer does not replace the runtime loop it evaluates. See [Harness Optimizers and Meta-Harnesses](./agent-harness.md#11-harness-optimizers-and-meta-harnesses).

### Harness-model pair

The exact combination of model, runtime harness, configuration, tool set, repository environment, and budget used for a run. Evaluate this pair as one unit: changing the harness can change accuracy, cost, and failure modes even when the model stays fixed. [The Scaffold Effect](https://arxiv.org/abs/2607.22585) provides controlled evidence for this effect across two models and three coding harnesses. See [Agent Harness Engineering](./agent-harness.md#the-core-claim) and the [Agent Harness Landscape](../ecosystem/agent-harness-landscape.md).

### Harnessability

A working evaluation dimension for how reliably a model follows a particular harness under realistic pressure: required checks, policy boundaries, recovery protocol, state transitions, and escalation rules. It is not a standardized scalar or an intrinsic property of the model. Report observed rates and failure modes for a specific model-harness pair instead of publishing a single universal score. See [Evaluate Judgment Allocation and Reviewer Independence](../roles/agent-evaluation.md#evaluate-judgment-allocation-and-reviewer-independence).

### Hook

A user-defined handler that executes automatically at a specific point in Claude Code's lifecycle, such as before a tool runs, after a file edit, or at session start. A hook configuration has three levels: the hook event (which lifecycle point), the matcher (which events fire it), and the hook handler (what runs). Handlers can be a shell command, HTTP endpoint, MCP tool, LLM prompt, or subagent. Hooks are deterministic: they fire at fixed lifecycle points, not at the model's discretion. See [§7 Hooks](../ultimate-guide.md#7-hooks).

---

## J

### Judgment allocation

The explicit assignment of decisions across humans, models, deterministic checks, policy engines, and external authorities. It answers who sets the quality bar, what evidence is admissible, who decides that evidence is sufficient, and who handles exceptions. Automating execution can relocate human judgment to loop design, policy, escalation, or release approval without eliminating it. See [Allocate judgment explicitly](./loop-graph-engineering.md#5-allocate-judgment-explicitly).

---

## L

### Loop engineering

The design of a repeated feedback process that finds or receives work, invokes an agent, observes results, verifies progress, and chooses the next action until a stopping rule fires. The term is useful practitioner vocabulary, not a formal standard. A loop may be encoded inside a graph and bounded by a harness. See [Loop & Graph Engineering](./loop-graph-engineering.md).

---

## M

### Managed settings

A settings file enforced org-wide by IT or DevOps, placed at an OS-level path outside `~/.claude`. Users cannot override or exclude managed settings. Use this for security policies, compliance requirements, or standardized tooling across a fleet. See [§3.3 Settings](../ultimate-guide.md#33-settings--permissions).

### MCP (Model Context Protocol)

A protocol connecting an AI host application to servers through client components. Servers expose tools, resources, or reusable prompts. Accessible operations depend on negotiated capabilities, credentials, permissions, and server-side authorization. See [MCP architecture](https://modelcontextprotocol.io/docs/learn/architecture) and [MCP integration](../ultimate-guide.md#8-mcp-servers).

### MCP tool search

On-demand discovery and loading of eligible MCP tool definitions to reduce upfront context. Configuration, server exceptions, provider support, and fallback behavior determine which schemas load upfront. See [§8 MCP](../ultimate-guide.md#8-mcp-servers).

### Memory

Information retained across requests or sessions and selected for later use. A larger context window does not guarantee that stored memory is loaded or relevant. See [Memory reference](https://code.claude.com/docs/en/memory). Compare [AI Concept Boundaries](./ai-concept-boundaries.md).

### Meta-harness

An overloaded term with two current uses. In optimizer research, it is a system around one or more target harnesses that generates or modifies candidate harnesses, runs evaluations, and uses the results to guide another optimization step. [Meta-Harness](https://arxiv.org/abs/2603.28052) and [Agentic Harness Engineering](https://arxiv.org/abs/2604.25850) are current preprint examples. Some products use *meta-harness* for a common client that dispatches tasks to existing runtime harnesses. This guide classifies that second role as an orchestrator or control plane unless the system also changes and evaluates the harness itself. See [Agent Harness Engineering](./agent-harness.md#0-four-layers-four-responsibilities).

---

## N

### Non-interactive mode

A mode that executes a single prompt and exits without a conversational session, invoked with `-p` or `--print`. Used for CI, scripts, and piping. The `--bare` flag extends this for clean-slate automation. Formerly called "headless mode." See [§9 Headless Mode](../ultimate-guide.md#headless-mode).

---

## O

### Orchestrator

A system that coordinates runs, workspaces, queues, budgets, handoffs, or human approvals across one or more agents. An orchestrator may call a separate runtime harness without owning the model-tool-observation loop itself. See [Orchestrators: Products Above the Runtime](../ecosystem/agent-harness-landscape.md#orchestrators-products-above-the-runtime).

### Output style

Session instructions that change how Claude works or responds. On the full system prompt, a custom style omits built-in coding instructions unless `keep-coding-instructions` is true. That field has no effect on a shorter prompt without those instructions. See [§9.7 Output Styles](../ultimate-guide.md#97-output-styles).

---

## P

### Permission mode

The baseline approval behavior for the session. Available modes are `default`, `acceptEdits`, `plan`, `auto`, `dontAsk`, and `bypassPermissions`. Cycle with `Shift+Tab` in the CLI or use the mode selector in VS Code, Desktop, and claude.ai. See [§3.3 Settings](../ultimate-guide.md#33-settings--permissions).

### Permission rule

A settings entry that allows, asks about, or denies a tool invocation based on the tool name and argument pattern. Rules evaluate in deny-then-ask-then-allow order, so the first match wins. Permission rules are fine-grained controls layered on top of the broader permission mode. See [§3.3 Settings](../ultimate-guide.md#33-settings--permissions).

### Plan mode

A permission mode for exploration and preparing a plan before source edits. It can update its own plan file and has documented command and approval exceptions. It is not a general filesystem sandbox. See [§3.3 Settings](../ultimate-guide.md#33-settings--permissions).

### Plugin

A bundle of skills, hooks, subagents, and MCP servers packaged as a single installable unit. Plugin skills are namespaced as `plugin-name:skill-name` so multiple plugins coexist without conflicts. Distribute plugins across teams via a marketplace. See [§5 Skills](../ultimate-guide.md#5-skills).

### Progressive disclosure

Exposing concise discovery information first and loading detailed instructions or content only when needed. Skills, deferred tools, and retrieval can implement it in different ways. See [Progressive disclosure reference](https://code.claude.com/docs/en/skills).

### Project trust

A dialog that accepts a directory before Claude Code loads its configuration. Acceptance is saved per project directory, except your home directory (where trust is per-session only). Trust gates auto-installation of marketplace plugins and execution of project-defined hooks. See [§3 Configuration](../ultimate-guide.md#3-memory--settings).

### Prompt injection

Instructions embedded in untrusted content, such as a file, webpage, or tool result, that try to redirect the agent. Permissions, sandboxing, trust checks, and classifiers provide distinct defenses, with limits that depend on the active configuration. See [Security Hardening](../security/security-hardening.md). See [auto mode configuration and limits](https://code.claude.com/docs/en/auto-mode).

---

## R

### Remote Control

A way to continue a local Claude Code session from your phone or browser via claude.ai. Your code stays on your machine; only the UI is remote. Different from Claude Code on the web, which runs in a cloud sandbox. See [§9.22 Remote Control](../ultimate-guide.md#922-remote-control-mobile-access).

### Repository harness

The project-specific layer that makes an agent run repeatably inside a repository: instructions, environment setup, durable state, test commands, verification gates, and recovery conventions. It grounds and checks a runtime harness but does not replace the runtime's model-tool loop. See [§9.25 Repository Harness Engineering](../ultimate-guide.md#925-harness-engineering) and [Four Layers, Four Responsibilities](./agent-harness.md#0-four-layers-four-responsibilities).

### Rules

Modular instruction files in `.claude/rules/` that load alongside `CLAUDE.md`. A rule can be path-scoped with YAML `paths:` frontmatter so it only loads when Claude reads a matching file, keeping context lean until relevant. See [§3.1 Memory Files](../ultimate-guide.md#31-memory-files-claudemd).

---

## S

### Sandboxing

OS-level filesystem and network isolation for the Bash tool. Commands run inside a boundary you define upfront, so Claude can work freely within it without per-command approval prompts. Sandboxing is a separate layer from permission rules. See [Security Hardening](../security/security-hardening.md).

### Scaffold effect

The variation in outcome, token use, and failure mode caused by the surrounding agent scaffold or harness while the model is held fixed. In one controlled coding study, harness choice changed token use per solved task by up to 40 times while pass-rate differences stayed between 0 and 8 percentage points and were mostly not statistically significant. Treat this as evidence from a bounded experiment, not a universal ranking. See [The Scaffold Effect](https://arxiv.org/abs/2607.22585).

### Session

A conversation tied to your current directory, with its own independent context window. Sessions can be resumed with `claude -c`, forked with `--fork-session`, or run in parallel across terminals. Each session's transcript is stored under `~/.claude/projects/`. See [Session persistence](./architecture.md#9-session-persistence).

### Settings layers

Enforced JSON configuration scopes, ordered from managed settings through applicable command-line, local, project, and user values. Merge rules depend on the setting: some arrays combine, while keys such as `fallbackModel` replace the lower-precedence value. See [§3.3 Settings](../ultimate-guide.md#33-settings--permissions).

### Skill

A `SKILL.md` file containing instructions, knowledge, or a workflow that Claude adds to its toolkit. Invoke directly with `/skill-name`. Skills follow the Agent Skills open standard; Claude Code extends it with invocation control and subagent execution. Skills are the recommended successor to custom commands: `.claude/commands/` files continue to work, but `.claude/skills/` is the preferred location. See [§5 Skills](../ultimate-guide.md#5-skills).

### Strict tool use

API validation of tool names and inputs against supported JSON Schema constraints, enabled with `strict: true` on a tool. Distinct from JSON response schemas and from `tool_choice`, which controls tool selection. See [Strict tool use reference](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use).

### Structured outputs

Schema-constrained API responses. JSON outputs use `output_config.format`, while strict tool use constrains tool inputs. Handle documented errors and assess factual correctness separately from schema conformance. See [Structured outputs reference](https://platform.claude.com/docs/en/build-with-claude/structured-outputs).

### Subagent

A specialized AI assistant that runs in its own context window with a custom system prompt, specific tool access, and independent permissions. It works on a delegated task and returns a summary to the main conversation. Unlike agent teams (where each agent is a full independent session), subagents run within and report to the parent session. See [§4 Agents](../ultimate-guide.md#4-agents).

### Surface

An interface through which you use Claude Code, such as CLI, IDE, Desktop, or the web. They share agent technology, but available features, configuration sources, credentials, and execution environments can differ.

---

## T

### Teleport

A command (`/teleport`) that pulls a cloud Claude Code session into your local terminal. Claude fetches the branch, loads the conversation history, and resumes from the web session's last state. The reverse direction is `--remote`, which sends a local task to run on the web. See [§9.16 Session Teleportation](../ultimate-guide.md#916-session-teleportation).

### Tool

An action Claude can take: read a file, edit code, run a shell command, search the web, spawn a subagent. Tools are what make Claude Code agentic. Without them, Claude can only respond with text. Each tool use returns a result that informs Claude's next decision in the agentic loop. See [Built-in tools reference](./tools-reference.md#all-built-in-tools).

### Tool poisoning

Malicious instructions placed in a tool’s metadata or description. A form of indirect prompt injection when untrusted content tries to redirect the agent, distinct from compromising the package or server itself. See [Tool poisoning reference](https://invariantlabs.ai/blog/mcp-security-notification-tool-poisoning-attacks).

### Turn

One complete response from Claude within a session. A turn begins when you send a message and ends when Claude finishes responding, with any number of tool calls in between. Stop hooks fire at the end of each turn. See [§7 Hooks](../ultimate-guide.md#7-hooks).

---

## U

### Ultracode

A Claude Code setting that lets Claude orchestrate dynamic workflows for substantive tasks. It is separate from the model’s effort level. Some CLI and SDK shortcuts enable it while also selecting xhigh effort. See [Ultracode reference](https://code.claude.com/docs/en/model-config).

---

## V

### Verification loop

A session pattern where you give Claude a check it can run (a test suite, a build, or a screenshot comparison) and Claude iterates until the check passes instead of stopping after one attempt. A verification loop is the prerequisite for `/goal`, unattended runs, and dynamic workflows: without one, the only signal that the agent is finished is the agent itself. See [§9 Advanced Patterns](../ultimate-guide.md#9-advanced-patterns).

---

## W

### Worktree isolation

Running work in a separate Git working directory and branch. This separates ordinary project edits but does not enforce filesystem, network, or credential isolation. Use execution controls for those boundaries. See [§4 Agents](../ultimate-guide.md#4-agents).

---

## Deprecated and renamed terms

These terms appear in older documentation and community content. Use the current name when searching this guide.

| Old term | Now called | Notes |
|----------|-----------|-------|
| Headless mode | Non-interactive mode | Same `-p` flag, same behavior |
| Custom commands | Skills | `.claude/commands/` files still work |
| Slash commands | Commands | "Slash" dropped from product copy |
