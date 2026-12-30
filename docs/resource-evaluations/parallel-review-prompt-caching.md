# Prompt caching in parallel code review

**Reviewed** December 27, 2026. **Initial and final score** 4/5 for a targeted addition to the existing review and workflow pages.

| Source | Contribution | Evidence limit |
|---|---|---|
| [Mehta et al., Roblox preprint, §§2, 4, 6 and 7](https://arxiv.org/html/2612.17494v1) | Route rules by changed files, share an identical diff before specialist instructions, warm the prefix before dispatch | First-party production report. The 76% to 90% result is a share of specialist input tokens. Roughly 40% is the saving per input token. The greater than 86% saving per review combines cache reuse with runtime and checkout changes. The authors report stable review quality for the caching change but give no comparison protocol in §7.3. |
| [Cloudflare's October 2026 engineering report](https://blog.cloudflare.com/obsessive-inference-optimization/) | Two reviewers wait for the first one's response so they can read its cached prefix. Cache hit rate alone did not track total cost. | First-party observations. The estimated prefix saving is about $0.09 per reviewer. The aggregate saving also includes model and effort changes. The blinded sample grades reported findings. |
| [Claude Code workflow caching](https://code.claude.com/docs/en/workflows#prompt-caching-in-a-fan-out) and [session cache docs](https://code.claude.com/docs/en/prompt-caching#subagents-and-the-cache) | Documents the tools-and-system prefix, stagger, and reuse in documented fork paths | The documentation leaves task-message diff reuse unverified. The [CLI reference](https://code.claude.com/docs/en/cli-reference) specifies the new session ID for `--fork-session`. |

## Decision

Use the reports as practitioner cases in [multi-provider code review](../../guide/workflows/multi-provider-code-review.md#shared-prefixes-for-parallel-reviewers) and document the product behavior in [dynamic workflows](../../guide/workflows/dynamic-workflows.md#prompt-caching-in-a-fan-out). Compare whole-review billed cost and latency at matched quality before making the shared full diff a default. Benchmark repeat turns as well as fan-out, since the useful fraction of the diff and the count of later reads affect cost.

Keep quality and autonomy out of the cost claim. Roblox's 73% finding uptake and 91% clean-signoff alignment measure observed behavior. Its 15,000+ opt-in autonomous merges count usage. Recall on known defects and post-merge incident rates would require different denominators. Use the existing [review evaluation guidance](../../guide/roles/agent-evaluation.md#separate-review-uptake-from-correctness) for comparisons.

## Verification scope

The primary sources above were re-read on December 27, 2026. The operator reports describe production results. The offline pilot below measures review findings on a separate corpus.

## Probe request compatibility

Use a synthetic diff with an arm-specific nonce before the diff and the instruction to return a short fixed response. Keep that nonce identical within an arm. Compare agents with different early markers, a shared diff with different task suffixes, and identical complete tasks with different agent labels. Add a sequential version of the varied-suffix arm to distinguish scheduling from request compatibility. Keep agent options, model, effort and working directory fixed. From [OpenTelemetry API-request events](https://code.claude.com/docs/en/monitoring-usage), compare `cache_read_tokens` and `cache_creation_tokens` by agent. Record the expected request count so retries remain visible. Inspect billed cost separately from token reuse.

## Private-repository review pilot

An offline replay on 12 historical merge requests from one private frontend repository used nine reference defects across six changes and six controls with no known defect in the available records. The review inputs excluded the reference labels. Findings were adjudicated against the fixed revisions with the review variant masked. The pilot had no role in merge decisions.

| Comparison | Full diff | Targeted hunks |
|---|---:|---:|
| Codex, diff only | 0/9 | 0/9 |
| Same model, effort and instructions with selected unchanged dependencies | 1/9 | 1/9 |
| Same enriched inputs with more precise instructions, first pass | 2/9 | 1/9 |

Adding unchanged dependencies exposed the other half of a defect. The patch showed a fixed query cache key. An unchanged helper showed that the request URL depended on the active workspace. Codex connected the two and flagged the possibility of serving stale data when the workspace changed. Both review scopes recovered the same reference defect. The extra files were selected from local imports at the pinned revision and shared across both scopes. The diff-only comparison used one prior run per condition.

The longer prompt asked reviewers to trace behavior, walk boundary cases and test assertions, and check nearby guards before reporting a finding. Three new paired passes with the same enriched full diff, GPT-6.1 Sol and low effort gave the following results.

| Pass | Original instructions | More precise instructions |
|---|---:|---:|
| 1 | 1/9 | 1/9 |
| 2 | 1/9 | 0/9 |
| 3 | 1/9 | 1/9 |

The query-cache defect was the only reference defect recovered in the 72 repeat reviews. The HTML formatting defect that raised the first precise-prompt score to 2/9 never reappeared. The original instructions produced two false alerts and the precise instructions produced zero across the repeats. Verified findings outside the reference set were counted separately. The repeated scores describe stability on nine distinct defects. This sample leaves the effect on new changes unmeasured.

## Protocol for a larger comparison

Freeze base and head commits, label defects in advance, and include clean PRs. Keep pilot cases out of the held-out sample. Pair selected hunks, full diff without deliberate warmup, full diff with one explicit warmup when the harness supports it, short-context delegation, and reviewers that read patches from disk. Use identical prompt intent and findings schemas where possible. Record the cache condition, successful reuse and model for each run. Include the warmup and orchestration requests, retries, tool traffic, and follow-up turns in the per-PR totals. Report actual billed cost with provider billing records when available.

Grade findings independently and blind to the variant. Compare serious-defect recall, false alarms on clean PRs, cost per PR and p50/p95 latency with uncertainty intervals. Set a maximum acceptable loss in recall and a false-positive budget before the runs. Require the candidate to meet those quality bounds before choosing it for a cost or latency advantage.
