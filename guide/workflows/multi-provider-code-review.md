---
title: "Multi-Provider Code Review: Non-Redundant Automated PR Review"
description: "Run Claude Code Action alongside CodeRabbit and Greptile without triplicate findings: role separation, an explicit acceptance policy, batching for large PRs, and cross-tool deduplication"
tags: [workflow, ci-cd, code-review, github-actions, coderabbit, greptile]
---

# Multi-Provider code review: Non-Redundant automated PR review

> **Evidence boundary**: this is a design pattern informed by project configuration, not a validated end-to-end deployment contract. Inspect effective provider execution, permissions, output handling and branch policy in your repository. Severity thresholds, domain names and file-count cutoffs are illustrative starting points; the advisory workflow and control simulation have distinct limits documented below.

Overlapping reviewers can duplicate findings and increase triage work. Compare one reviewer against the additional role on reserved tasks, including false positives and harmful corrections. Write down each retained role and its authority after that comparison.

This page separates semantic review, executable checks and cross-file investigation. Claude Code Action, CodeRabbit and Greptile can contribute to these roles, but a provider name does not establish deterministic behavior or merge authority. Assign required checks through repository policy. The [GitHub Actions Workflows](./github-actions.md) and [templates](../../examples/github-actions/) provide implementation examples with limits described below. [Loop & Graph Engineering](../core/loop-graph-engineering.md#5-allocate-judgment-explicitly) explains acceptance authority and reviewer independence.

---

## Table of contents

1. [When Another Reviewer Earns Its Place](#when-another-reviewer-earns-its-place)
2. [Role Separation](#role-separation)
3. [The Non-Duplication Rule](#the-non-duplication-rule)
4. [Blocking Merge: the CI Gate](#blocking-merge-the-ci-gate)
5. [Scaling to Large PRs: Batching](#scaling-to-large-prs-batching)
6. [Cutting Redundant Reviews: Delta-Review](#cutting-redundant-reviews-delta-review)
7. [Cross-Tool Deduplication](#cross-tool-deduplication)
8. [Known Friction: Rule Drift Across Configs](#known-friction-rule-drift-across-configs)
9. [Interactive Companions vs. CI](#interactive-companions-vs-ci)
10. [Setup Checklist](#setup-checklist)
11. [See Also](#see-also)

---

## When another reviewer earns its place

A different tool can expose a blind spot, but additional coverage must be measured. Repository search can help investigate callers outside the diff. Executable lint rules and tests provide repeatable checks for specified properties; they can still miss cases outside their model, scope or implementation. An AI reviewer emitting PASS/FAIL is not thereby deterministic. In particular, do not assume that CodeRabbit custom checks have the same guarantees as a compiler or a tested lint rule.

Stacking overlapping tools can increase duplicate findings without enough additional validated defects to justify the cost. Measure unique confirmed findings, false alerts and adjudication effort before expanding the fleet.

---

## Role separation

| Provider | Job | Can it block merge? | Why this job fits this tool |
|----------|-----|---------------------|------------------------------|
| **Claude Code Action** | Deep semantic review: logic errors, security (IDOR, auth, injection), architecture violations, data integrity | Only through verified execution and an explicit repository acceptance policy | Can inspect the repository context made available by the workflow |
| **CodeRabbit** (or equivalent) | PR summaries and configured review checks | Only through an explicit required-check policy with verified execution and output handling | Evaluate each check's actual mechanism and error behavior; binary output is not a reliability guarantee |
| **Executable lint rules and tests** | Specified syntax, type and behavior constraints | Yes, where repository policy requires them | Repeatable within their inputs and environment; coverage and test quality limit detection |
| **Greptile** (or equivalent) | Cross-file invariants: dependency chains, "does every caller of X respect rule Y," patterns that repeat across distant files | Only through verified execution and an explicit repository acceptance policy | Can investigate indexed callers outside the diff; inspect index coverage and freshness |
| **GitLab Code Review Flow** | Agentic merge request review inside GitLab: a pre-scan gathers related files, then the review posts inline comments; follow-up reviews reuse its own earlier threads | Its approval does not count toward required approvals. With the beta setting "GitLab Duo can approve and request changes" (GitLab 19.5, behind a feature flag disabled by default), its request for changes blocks the merge request like a user's | Native to the merge request; runs as a CI/CD job on a runner tagged `gitlab--duo`; reads `mr-review-instructions.yaml` but not `AGENTS.md` or `SKILL.md`; the review stage cannot fetch context beyond the pre-scan, capped at about 1 MiB |

GitLab Code Review Flow facts come from the [GitLab documentation](https://docs.gitlab.com/user/duo_agent_platform/flows/foundational_flows/code_review/), read on November 8, 2026: generally available in GitLab 18.8, available on the Free tier on GitLab.com with GitLab Credits in 18.10, and offered on GitLab.com, Self-Managed and Dedicated. This guide has not run it.

Adjust the "job" column to your stack, not the principle. If your deterministic-check tool is something else (a custom lint rule, a separate CI job, Semgrep), the role still belongs in that column, not duplicated into the LLM reviewer's prompt.

---

### Practitioner example: uReview

[Uber's uReview talk, 07:03](https://www.youtube.com/watch?v=EL123UNokkI&t=423s), describes team customization and separate single-file and multi-file reviewers under time constraints. The talk does not establish an optimal reviewer count. Test whether each role contributes unique confirmed findings; [track uptake separately from correctness](../roles/agent-evaluation.md#separate-review-uptake-from-correctness).

### Separate discovery from verification evidence

In [Using LLMs to Secure Source Code, at 12:19](https://www.youtube.com/watch?v=imFedndyXYQ&t=739s), Eugene Yan describes a verifier that does not receive the discovery agent's reasoning trace and tries to refute candidate vulnerabilities. Applied to review, this means giving the verifier the claim, relevant source and reproducible evidence while avoiding a persuasive author narrative as its only input.

This is a practitioner method, not proof that a second model makes a finding correct. Preserve the verifier's attempts, counterexamples and unresolved questions, and adjudicate against the requirement. Different provider names alone do not establish independent evidence.

---

## The non-duplication rule

Write the boundary into every config file, not just into a wiki page nobody reads mid-review-setup. Concretely:

- `.github/prompts/code-review.md` (Claude): a one-line header noting it supplies semantic review evidence to the acceptance policy, not style nits already caught by a linter.
- `.coderabbit.yaml` (or equivalent): a comment at the top stating it should not duplicate the LLM reviewer or the RAG tool. See the [template in this repo](../../examples/github-actions/.coderabbit.yaml).
- `.greptile/rules.md` (or equivalent): same non-duplication note, explicit about which invariants live here because they require cross-file search, not because they were easiest to write down. See the [template](../../examples/github-actions/.greptile/rules.md).

Assign an owner to each rule and distinguish intentional defense in depth from duplicate comments. SQL injection may need both executable analysis and contextual review. Tenant scoping may need repository search plus tests across callers. Deduplicate the reported finding after independent checks; do not remove a useful control merely because another tool examines the same risk.

---

## Blocking merge: the CI gate

An automated comment does not establish merge authority. A required check or required approving review must be part of the effective repository policy. Parsing a severity count is one input to a check; it is not a sufficient acceptance contract.

**Template boundary:** [`claude-code-review.yml`](../../examples/github-actions/claude-code-review.yml) is advisory. Its former severity-parser gate selected an unbound latest review, interpreted a missing heading as zero and skipped after producer failure; that gate has been removed. Do not use a successful advisory job as an acceptance verdict. The local exercise below is a separate controller simulation, not a replacement GitHub receipt adapter. The workflow's live provider execution and configured tool availability still need qualification in the target repository.

An acceptance gate needs:

1. A versioned output schema tied to the expected provider, repository, run, current revision and covered scope. Missing, malformed, stale, partial or failed evidence must not become a clear outcome. Test those cases explicitly.
2. Severity calibration based on consequences, including data access and external effects. An internal admin tool can still be critical. Record the owner, permitted deferrals and recovery requirements.
3. Effective required checks, expected check publishers, approving identities and bypass rules. Verify the policy, not just the workflow file. See [GitHub protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).

Record the base, merge base, tested integration revision and exact PR revisions combined. A new base or merge group invalidates the previous integration result. [Merge queues](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue) need checks that run on the group, not only the individual PR. Two low-risk changes can interact in a high-impact way.

Human deep review can be selective under a documented policy, with sensitive paths assigned to an owner. Before relying on recoverability, exercise detection, containment and restoration after an incorrectly accepted change. Resuming the reviewer process does not restore application data or compensate external effects.

---

### Exercise the consumer and the recovery path

Run the [local control exercise](../../examples/workflows/review-control-demo.py) from the repository root with `python3 examples/workflows/review-control-demo.py`. It tests a permitted result, explicit refusal, `not approved`, missing or stale evidence, unknown producer, changed revision, durable budget and response loss. The effect service is simulated; this is not a live GitHub integration test.

Treat verification capacity as an admission condition, using the [worksheet](../../examples/workflows/review-admission.md). A deferred task needs a responsible owner and a route back into review. The decision dossier keeps the current revision, evidence, disagreement and unresolved questions visible.

## Scaling to large PRs: Batching

A single review pass over a 150-file PR either times out or spreads the model's attention so thin that findings get shallow. The [batched workflow template](../../examples/github-actions/claude-code-review-batched.yml) in this repo handles this: a `check-size` job counts changed files, and above a threshold (75 in the shipped example, tune to your PR size distribution), a matrix job splits the diff by domain (migrations, backend services, API routes, frontend, tests) and runs each slice as an independent, parallel review. A final synthesis job merges the per-domain findings into one deduplicated severity table.

This keeps the same prompt file (`code-review.md`) as the source of truth for review criteria, only the scope changes per matrix job, via `append_system_prompt` restricting each batch to its domain's file globs. No duplicated review logic to maintain between the small-PR and large-PR paths.

### Shared prefixes for parallel reviewers

When several reviewers use the same material, price a shared prefix against targeted diffs. In [Roblox's December 2026 preprint, §7.3](https://arxiv.org/html/2612.17494v1#S7.SS3), a custom harness put the byte-identical full PR diff before each rule's instructions and enforced file scope outside the prompts. A small request wrote the common prefix before the harness launched the reviewers. Roblox reports that cache reads rose from 76% to 90% of the specialist agents' input tokens and that cost per input token fell by roughly 40%. The reported reduction of more than 86% in average cost per review also includes changes to the runtime and Git checkout.

[Cloudflare's October 2026 account](https://blog.cloudflare.com/obsessive-inference-optimization/) describes a related schedule. The first reviewer made a normal request, and the next two waited up to 20 seconds for its response to start. Cloudflare estimates a saving of about $0.09 per reviewer from sharing the prefix. Across its broader rollout, a higher cache-read share initially coincided with higher cost per review as token volume and the model mix changed.

Replay the same base and head revisions with scoped diffs and with a shared diff. Hold reviewer rules, model and effort constant within each comparison. Test a cold diff and a repeat within the cache lifetime. Count the warmup request, cache writes and reads, uncached input, output, retries and later turns. Compare total billed cost and p95 latency per PR alongside known serious defects found and false alarms on clean changes. Repeated reads of a large diff can outweigh the saving when each reviewer needs only a small slice. Cache reuse depends on request compatibility within a model and provider scope. Keep reviewer judgments separate when the job calls for an independent pass. See [Claude Code workflow fan-out](./dynamic-workflows.md#prompt-caching-in-a-fan-out) for the documented product behavior.

In an offline Codex pilot on 12 fixed merge requests, adding unchanged local dependencies moved both the full diff and the targeted hunks from 0/9 to 1/9 known defects detected. An unchanged file supplied the missing dependency between a request URL and the active workspace. A more precise prompt reached 2/9 once on the enriched full diff. Three new paired passes never reached 2/9 again. When a finding depends on behavior outside the diff, include the relevant dependency and grade the resulting review. Repeat prompt comparisons on frozen inputs before changing a default.

The local follow-up crossed original and revised instructions with existing and supplemented context on 12 fixed merge requests. Qwen found the same one of nine reference defects in all four conditions. In a separate comparison on those same revisions and identical prompts, Qwen and Devstral both scored 0/9 after a blind code recheck. Two automated judges had disagreed on 13 of 18 findings. The recheck relied on one of the tested models, so the extra findings remain model-assisted assessments. Track reference recall and other findings separately, and check disputed judgments against the frozen code before choosing a default. See the [anonymized pilot, per-pass scores and judging limits](../../docs/resource-evaluations/parallel-review-prompt-caching.md#private-repository-review-pilot).

---

## Cutting redundant reviews: Delta-Review

Re-reviewing the entire diff on every push to a long-lived PR burns tokens re-checking code Claude already approved on the previous push. A delta-review step compares the SHA embedded in the previous review (post it as an HTML comment, `<!-- reviewed-sha: abc123 -->`, inside the review body) against the current push's SHA, and scopes the new review to only the files touched since.

This repo does not ship a ready-made delta-review template, because the right implementation depends on how a given project already tracks review state (a marker comment, a label, a separate check run keyed by commit SHA). The mechanics are the same regardless: read the last marker, run `git diff <last-sha>..HEAD --name-only`, and pass that file list into the prompt the same way the batched workflow scopes a matrix job by domain.

A marker is only a locator, not authenticated evidence. Validate its publisher and run, and invalidate affected review when requirements, dependencies, base, provider configuration or combined changes differ. Include impacted callers and consumers even when their files did not change. An unchanged filename list does not establish unchanged risk.

---

## Cross-tool deduplication

Preserve independent observations before combining findings. The optional synthesis job reads prior reviews after they have been produced; that is different from conditioning a reviewer on another review before its initial verdict. If the latter is used, declare it as a treatment and do not call the resulting observations independent.

Keep disagreements and the evidence behind unique findings. Count corrections that introduce regressions, together with false positives, rescued defects and triage effort. Another provider earns its place only when a comparison against the baseline supports its marginal value under the declared budget.

---

## Known friction: Rule drift across configs

There is no single generator that pushes one source of truth into all three provider configs. Canonical conventions live in whatever internal docs a project already maintains, and each provider config is a manual, condensed transcription of the relevant subset, kept short on purpose since the reviewing tool should not have to load and parse an entire internal wiki on every PR.

The practical cost: a file-exclusion list (lockfiles, generated code, migrations) ends up duplicated across the workflow's `paths-ignore`, CodeRabbit's `path_filters`, and Greptile's `ignorePatterns`. Nothing catches drift automatically when one list gets updated and the other two don't. Periodically audit the three configs against each other and against the canonical docs; treat a mismatch as a signal the review setup itself needs maintenance, not just the code it reviews.

---

## Interactive companions vs. CI

The workflow templates target CI; the local simulation and admission worksheet serve different purposes. A separate, complementary layer is a handful of local Claude Code skills a developer runs by hand during active work: a quick check of the current PR's CI/review/preview status, a pull of everything posted since the last push across every bot and human reviewer, and a periodic retrospective audit across the last N PRs to spot findings bots keep flagging that no rule file covers yet. These are developer-convenience tools, not part of the CI pipeline, worth building as project-local skills once the CI-side architecture above is stable, not before.

### Local review surfaces for agent-written changes

A second local layer helps a reviewer read what an agent wrote before or during review. The six tools below were read from their source or README on November 8, 2026, not run; see the [evaluation](../../docs/resource-evaluations/agent-review-surfaces.md) for SHAs and limits.

| Tool | Where the explanation comes from | Anchor | Feedback to the agent | Forge |
|---|---|---|---|---|
| [diffo](https://github.com/DiffoHQ/diffo) | The agent posts ordered layers and comments through its CLI | Hunk id from a content hash, then line, file, whole change | `diffo poll` returns threads typed Change or Question | GitHub through `gh` |
| [glassbox](https://github.com/brianwestphal/glassbox) | The agent records notes (rationale, proof, risk) with `glassbox note add`, stored as SARIF in the repository | Line, re-anchored by matching the stored snippet | A review file the agent reads | None found in its source |
| [hunk](https://github.com/modem-dev/hunk) | The agent comments in a live terminal session or a JSON sidecar | Old and new line ranges, resolved to the current hunk | The agent reads human notes and replies | Reads GitHub diffs |
| [drift](https://github.com/tothalex/drift) | None: shows forge discussions only | GitLab `position` from `diff_refs`; outdated threads kept | Sends a selected range and an instruction to an agent pane | GitHub (`gh`) and GitLab (`glab`) |
| [ai-pr-review](https://github.com/houshuang/ai-pr-review) | A model writes a walkthrough after the fact, from the diff | Ranges and `path:line` citations checked against the diff and tree | None | GitHub through `gh` |
| [guidedreview](https://github.com/nshntarora/guidedreview) | An LLM groups hunks into review units with short commentary | Comments on the real diff lines | Copies a prompt built from the notes | GitHub (extension); local CLI |

What the table shows, without a measurement behind it:

- None of the five read in code places the agent's explanation in a column beside the diff; glassbox and hunk insert it under the anchored line, and guidedreview's README does not say. The custom pull request view with the diff, the agent's commentary and a reviewer column, described in [Resisting Cognitive Surrender](../roles/learning-with-ai.md#reviewing-machine-output-is-a-third-mode), is a personal build.
- Only diffo types the reviewer's feedback, so the agent can tell a question from a requested change.
- At the versions read, only drift was found to read and write GitLab merge request discussions. A third-party hunk extension for GitLab merge requests appeared later and was not read.

> **Security**: at the version read, ai-pr-review verified its review tips by running Codex in a throwaway worktree with write and network access on the pull request's code and no approval prompt, so untrusted code could run on the reviewer's machine. Do not run it on untrusted pull requests. diffo sends anonymous telemetry by default.

[Three places an agent change gets explained](../diagrams/06-development-workflows.md#three-places-an-agent-change-gets-explained) draws how these surfaces sit between the agent and the CI bots.

---

## Setup checklist

1. Copy `claude-code-review.yml` + `prompts/code-review.md` (see [GitHub Actions Workflows](./github-actions.md) for the base setup)
2. Fill in the prompt's stack context and a severity calibration table matched to your product's actual risk profile, not a generic OWASP list
3. Implement and qualify a separate receipt adapter and acceptance check; exercise stale/missing/malformed/failed results before configuring the required-check policy
4. If your PRs regularly exceed ~50-75 files, add `claude-code-review-batched.yml` and tune the domain globs
5. Assign repeatable invariants to executable lint rules or tests; evaluate AI review checks separately and document which results can block
6. Compare a cross-file reviewer against the baseline on reserved cases; add it only if its confirmed contribution justifies errors, triage and cost
7. Schedule a periodic pass comparing all provider configs against each other for rule drift

---

## See also

- [AI Design Patterns: Scatter-Gather](../core/ai-design-patterns.md#scatter-gather): fan out to several reviewers, then merge their results
- [GitHub Actions Workflows](./github-actions.md): the base patterns this architecture extends
- [Ready-to-use templates](../../examples/github-actions/): `claude-code-review.yml`, `claude-code-review-batched.yml`, `.coderabbit.yaml`, `.greptile/`
- [Code Review (managed feature)](./code-review.md): Anthropic's own multi-agent PR review service, an alternative to self-hosting this architecture on Teams/Enterprise plans
- [`examples/agents/code-reviewer.md`](../../examples/agents/code-reviewer.md): anti-hallucination protocol referenced by the prompt template above
- [Operating a multi-reviewer system safely](https://www.florian.bruniaux.com/guides/multi-reviewer-code-review-system/): the author's guide to trust boundaries, least privilege, budgets and degraded states when several reviewers run
- [Designing a bounded review loop](https://www.florian.bruniaux.com/guides/bounded-code-review-loop/): the author's guide to frozen inputs, retry limits, evidence handoffs and human escalation in a review loop
