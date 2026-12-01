# A Visual Guide to Agent Harnesses: Maarten Grootendorst

Reviewed December 1, 2026. Score: **3/5**, a useful illustrated secondary source whose mechanism claims need a code check before reuse. Selective integration. Technical review of this score is not recorded.

## Source boundary

Maarten Grootendorst, [A Visual Guide to Agent Harnesses](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-agent-harnesses), dated November 30, 2026. It describes the anatomy of Pi, OpenCode, Hermes and OpenClaw and links pinned snapshots of their repositories. It publishes no performance measurements or benchmarks. Its size and configuration figures were not checked and are not reused. Its comparison of the influence of harness and model is not reused.

Two mechanisms were checked by reading selected files at the [OpenClaw snapshot](https://github.com/openclaw/openclaw/tree/a05ccb5b279d513b3248955fb79265d2dbd55c70) and the [Hermes snapshot](https://github.com/NousResearch/hermes-agent/tree/0e427d788d253630d38a3a51cd76849e73cd6925). Nothing was installed or run. The Pi and OpenCode descriptions, and all other Hermes and OpenClaw descriptions, remain unverified.

## Claim 1: OpenClaw writes memory to disk before compaction

**Supported, with conditions.** The [guide section](../../guide/core/agent-harness.md#memory-flush-before-compaction) carries the permalinks for trigger, defaults, isolation and failure handling.

- With the bundled Memory Core file plan, the default early threshold is 4,000 tokens below the compaction threshold, with a 2 MiB transcript-size trigger and at most one successful flush per compaction cycle. Configuration, context window size and the memory provider's plan can change these values. The [project documentation](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/docs/reference/session-management-compaction/housekeeping.md) states the caps for small windows; the function that applies the reserve cap was not read.
- It is enabled unless `agents.defaults.compaction.memoryFlush.enabled` is `false`.
- The [flush entry point](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/auto-reply/reply/agent-runner-memory.ts#L652-L704) skips incognito sessions, heartbeats, CLI-backend and native-compaction sessions, a missing flush plan, and a file plan without a writable workspace. The [preparation step](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/auto-reply/reply/memory-flush-prepare.ts#L105-L116) also skips a source turn that has no memory audience.
- Post-reply maintenance has [further skip conditions](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/auto-reply/reply/agent-runner-maintenance.ts#L20-L40), including a turn that already auto-compacted and disabled compaction. A [one-shot CLI run](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/agents/session-maintenance/run.ts#L142-L145) skips it too.
- The call sites found are the preflight compaction path in the [reply runner](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/auto-reply/reply/agent-runner-execute.ts#L189-L218), the [command path](https://github.com/openclaw/openclaw/blob/a05ccb5b279d513b3248955fb79265d2dbd55c70/src/agents/command/maintenance.ts#L192-L200), and post-reply maintenance. The search was not exhaustive at the pinned commit. Manual and mid-run compaction paths were not traced, so "right before compaction" is not established for every compaction.

## Claim 2: Hermes reviews a session for skills after more than 10 tool calls

**The mechanism exists. The stated trigger does not match the code.** The article says the review agent triggers at the end of a session, after the session has called more than 10 tools. The [guide section](../../guide/core/agent-harness.md#post-turn-skill-review) carries the permalinks.

| Point | Pinned code |
|---|---|
| Timing | End of a turn, after a final response and without interruption |
| Threshold | Greater than or equal to `skills.creation_nudge_interval`, default 10 |
| Unit | Loop iterations in the default chat loop; the [Codex app-server path](https://github.com/NousResearch/hermes-agent/blob/0e427d788d253630d38a3a51cd76849e73cd6925/agent/codex_runtime.py#L703-L711) adds its reported tool iterations, and the [provider projection path](https://github.com/NousResearch/hermes-agent/blob/0e427d788d253630d38a3a51cd76849e73cd6925/agent/provider_projection.py#L40-L45) adds the tool iterations an agent-as-provider reports |
| Scope | Accumulates across turns of an agent object; reset by a `skill_manage` call or a triggered skill review |
| Automatic review switch | `auxiliary.background_review.enabled`, enabled by default |
| Human approval | `skills.write_approval`, off by default; stages writes when on |
| Content scan | `skills.guard_agent_created`, off by default |

A [comment beside the trigger](https://github.com/NousResearch/hermes-agent/blob/0e427d788d253630d38a3a51cd76849e73cd6925/agent/turn_finalizer.py#L761-L766) says the count covers the current turn. The [per-turn reset list](https://github.com/NousResearch/hermes-agent/blob/0e427d788d253630d38a3a51cd76849e73cd6925/agent/turn_context.py#L600-L601) deliberately excludes the counter. This record follows the executable path. Whether every host keeps the same agent object between messages was not checked. A review bound for a managed local model can also be [deferred until idle](https://github.com/NousResearch/hermes-agent/blob/0e427d788d253630d38a3a51cd76849e73cd6925/agent/review_idle_queue.py#L1-L11).

With default settings, no human approval or content scan stands between the reviewer and a skill write. Tool allowlisting, read-before-write and background-deletion guards exist. No instruction about untrusted or injected content was found by a text search of `background_review.py` and `skill_manager_tool.py` for "untrusted" and "injection"; this does not exclude a control elsewhere. Persisting a wrong or injected instruction is an inferred risk. No injection was attempted and no efficiency gain was measured.

## Decisions

| Case | Placement | Boundary |
|---|---|---|
| Anatomy of four harnesses | [Agent harness landscape](../../guide/ecosystem/agent-harness-landscape.md#illustrated-anatomy-of-pi-opencode-hermes-and-openclaw) | Secondary source, no evidence-state change |
| Memory flush before compaction | [Context management](../../guide/core/agent-harness.md#memory-flush-before-compaction) | Claude Code `PreCompact` limits taken from the [hooks reference](https://code.claude.com/docs/en/hooks#precompact); not tested |
| Post-turn skill review | [Native tools and loadable skills](../../guide/core/agent-harness.md#post-turn-skill-review) | Described from Hermes code, with the default write risk |

The score reflects two patterns worth documenting and a clear visual overview, limited by the absence of performance evidence and by the trigger mismatch found in one of the two checked claims.
