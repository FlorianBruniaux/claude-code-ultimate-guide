# Liu and Han: What Does a Harness Buy?

**Reviewed**: 2026-12-01. **Score**: 3/5 for selective integration into an existing page.

## Source and evidence

[What Does a Harness Buy? Tokens, Mostly.](https://arxiv.org/html/2610.04433v2), Yangze Liu and Zhongyi Han, arXiv preprint, v2 dated 2026-11-18. Cite v2: the [v1 abstract](https://arxiv.org/abs/2610.04433v1) reports five models and does not mention Opus 5.5.

| Item | Reported in v2 |
|---|---|
| Opus 5.5 row, 391 tasks completed by all three harnesses | Claude Code 95.1%, mini-SWE-agent 93.1%, OpenCode 93.4% |
| Setup | SWE-bench Verified, effort high, Claude Code 2.1.280, mini-SWE-agent 2.4.6, OpenCode 1.18.30 to 1.18.31 |
| Repetitions on this row | One run per harness |
| Statistics | Claude Code's lead is not significant after Holm correction |
| Authors' overall conclusion | "No harness leads consistently across models." |

## Limits

The 391 tasks are a subset of the 447 tasks outside the hard subset. Claude Code completed more of them than the common subset shows. Step caps, compaction points and network access were aligned, and the paper records other differences between harnesses, so "as shipped" is not absolute. No experiment compares `CLAUDE.md` files or user skills. The paper has not been peer reviewed as far as this review established. The study was not reproduced for the guide.

## Decision

Add one paragraph to [Evaluate the model-harness pair](../../guide/roles/agent-evaluation.md#evaluate-the-model-harness-pair), next to the existing harness comparison. Do not use the Opus 5.5 row to rank harnesses or to decide whether to remove personal configuration.

## Verification

A separate reading agent checked the figures, version history and limits against the v2 HTML. No separate challenge of the score was run.
