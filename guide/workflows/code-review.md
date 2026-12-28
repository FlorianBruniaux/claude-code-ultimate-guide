---
title: "Code Review (Claude Code feature)"
description: "Managed multi-agent PR review for Team and Enterprise: setup, review levels, triggers, comment commands, REVIEW.md configuration, and cost management"
tags: [feature, teams, enterprise, github, code-review]
---

# Code review

> **Availability**: Generally available since October 15, 2026 (research preview from March 9, 2026). Team and Enterprise plans only, on GitHub repositories (including GitHub Enterprise Server and GitHub Enterprise Cloud with data residency). Not available with Zero Data Retention, the HIPAA configuration, or customer-managed encryption keys (CMEK). Facts on this page were checked against the [official Code Review documentation](https://code.claude.com/docs/en/code-review) on October 27, 2026.

Claude Code's Code Review feature runs a multi-agent review on GitHub pull requests. Several agents examine the diff in the context of the surrounding code, each looking for a different class of issue (logic errors, security vulnerabilities, broken edge cases), followed by a verification pass that filters false positives.

Findings are posted as inline PR comments on the lines concerned, tagged by severity, with a summary in the review body and a check run named **Claude Code Review**. Reviews never approve or block a PR, and the check run never concludes as a failure, so existing review workflows stay intact.

Code Review is the managed option. On any plan you can also run [`/code-review`](https://code.claude.com/docs/en/code-review-local) locally, start an ultrareview from Claude Code, or run Claude in your own CI.

---

## How it works

1. **Find**: several agents examine the diff and the surrounding code in parallel on Anthropic infrastructure
2. **Verify**: a verification step checks candidate findings against the code and removes false positives
3. **Rank**: remaining findings are deduplicated and ranked by severity
4. **Post**: inline comments, a summary, and the **Claude Code Review** check run appear on the PR

A review reads the diff and surrounding code without building or running it, and its access to the repository is read-only: it does not push commits. Anthropic reported at GA that most reviews finish in 6 to 10 minutes, about three times faster than the roughly 20 minutes of the preview ([GA announcement](https://claude.com/resources/articles/code-review-is-now-generally-available)). Treat this as a vendor figure, not a guarantee.

### Review levels

An Owner sets one default level for the organization and can override it per repository:

| Level | Trade-off |
|-------|-----------|
| **Quick** | A lighter pass. Fastest, lowest cost |
| **Standard** | Balanced depth, speed, and cost. The default |
| **Deep** | The most thorough pass. Slowest, highest cost |

Code Review chooses the models itself; the admin settings offer no model choice. The level is the thoroughness control.

### Severity levels

| Marker | Severity | Meaning |
|:-------|:---------|:--------|
| 🔴 | Important | A bug that should be fixed before merging |
| 🟡 | Nit | Minor issue, worth fixing but not blocking |
| 🟣 | Pre-existing | A bug in the codebase not introduced by this PR |

When the review recorded its reasoning, the finding has a collapsed **Why this was flagged** section explaining why Claude flagged it and how it verified the problem.

---

## Setup

A Claude organization **Owner** or **Claude Ship admin** turns on Code Review in [**Organization settings > Claude Ship**](https://claude.ai/admin-settings/claude-ship#code-review). Reviews run on Anthropic infrastructure, so no workflow files are added to repositories.

Required access:

- Claude organization Owner role or Claude Ship Admin permission to enable Code Review and manage its settings
- Owner of the GitHub organization, to install the Claude GitHub App and link it to the Claude organization
- Write access to each repository you add, from the GitHub account connected to Claude

Steps:

1. Turn on the switch under **Review**, then click **Turn on** in the dialog. If your organization already has the Claude GitHub App linked or repositories added, no other dialog follows: add repositories, then go to step 6
2. If a **Connect GitHub** dialog opens, connect your account (select your GitHub Enterprise Server instance first if applicable)
3. If your repositories aren't listed, install the Claude GitHub App on the GitHub organization. The app's permission set is broader than a review uses because it is shared with other Claude features such as [GitHub Actions](./github-actions.md)
4. Choose repositories and click the button that adds them
5. In **Choose what Claude does on these repositories**, keep **Code review** selected, clear **Steward** unless you also want PR Steward, then click **Turn on**. Closing the dialog another way turns nothing on
6. Open a non-draft test PR and check that a **Claude Code Review** check run appears. In **Manual** mode, comment `@claude review` first

These steps follow the [official setup page](https://code.claude.com/docs/en/code-review-setup). The settings link and required Claude roles were checked on December 28, 2026.

### Set when reviews run

Each repository has its own **Review runs** setting:

| Option | When it runs | Cost profile |
|--------|-------------|--------------|
| **Once after PR creation** | When a PR is opened, reopened, or marked ready for review | Lowest automatic option |
| **After every push** | On each push to the PR branch, auto-resolving threads when flagged issues are fixed | Highest (multiplied by push count) |
| **Manual (@claude review)** | Only on a comment command | Controlled |

A repository added from the **Add a repository** dialog **starts at After every push**, the most expensive option. Change it right after setup if you want fewer reviews. Automatic reviews skip draft PRs and PRs from forks whatever the setting.

An Owner can also cover a whole github.com organization from its row in the **Repositories** table, which requires a monthly spend limit and applies the chosen option to every repository there, including ones added later.

---

## Comment commands

Post the command as a new top-level PR comment, on one line at the start of the comment. You need write, maintain, or admin permission on the repository; bot comments do not start reviews.

| Command | Effect |
|---------|--------|
| `@claude review` or `@claude review once` | Starts one review of the whole PR, **without** subscribing it to future pushes |
| `@claude review always` | Starts a review and subscribes the PR to push-triggered reviews |
| `@claude review stop` (also `off`, `pause`) | Ends the subscription without starting or canceling a review |

Before a July 2026 update, `@claude review` subscribed the PR to push-triggered reviews. Use `@claude review always` for that behavior now. In a repository set to **After every push**, a comment cannot stop reviews; convert the PR to a draft instead.

A comment command works on drafts and on PRs from forks, which automatic reviews skip. For a fork, the write access required is to the base repository. If a review is already running on the latest commit, a new request does not start a second one.

If the repository also runs the [Claude Code GitHub Action](./github-actions.md) with its default `@claude` trigger phrase, `@claude review` starts the Action too. Set the Action's `trigger_phrase` input to another phrase to keep them apart.

### Re-reviews and kept results

A review that starts after a push focuses on what changed since the last review and posts fewer nits and pre-existing findings; the review body states how many it left out. Comment `@claude review` for a full re-review.

After a push that leaves the added and removed lines unchanged (an empty commit, a clean merge of the base branch, or a clean rebase), Code Review can keep the earlier result instead of starting a review. The check run title then starts with **Code review skipped** (no Important finding still open) or **Code review not repeated** (earlier Important findings still open).

### Gate a merge from your own CI

The check run concludes as neutral, never as a failure. To gate a merge, read the severity counts that the check run's Details text ends with, an HTML comment such as `<!-- bughunter-severity: {"nit":1,"normal":2,"pre_existing":0} -->`, where `normal` counts Important findings. A missing line means no verdict, not zero findings. The [official procedure](https://code.claude.com/docs/en/code-review-pull-requests#read-the-result-from-a-script) gives the `gh api` and `jq` commands and the title checks to run first.

---

## Configure reviews

Two files control what Claude flags. Both are additive on top of the default correctness checks.

### CLAUDE.md

Claude reads all `CLAUDE.md` files in your directory hierarchy. Newly-introduced violations are flagged as nit-level findings. Bidirectional: if a PR makes a `CLAUDE.md` statement outdated, Claude flags that the docs need updating too.

Use `CLAUDE.md` for guidance that also applies to interactive Claude Code sessions.

### REVIEW.md

Add `REVIEW.md` to your **repository root** for review-only rules. Auto-discovered, no configuration needed. Code Review reads it from the base or default branch, never from the PR's own changes, so a PR cannot loosen its own review rules.

```markdown
# Code Review Guidelines

## Always check
- New API endpoints have corresponding integration tests
- Database migrations are backward-compatible
- Error messages don't leak internal details to users

## Style
- Prefer early returns over nested conditionals
- Use structured logging, not f-string interpolation in log calls

## Skip
- Generated files under `src/gen/`
- Formatting-only changes in `*.lock` files
- Migration files in `db/migrations/`
```

Use `REVIEW.md` for rules that would clutter `CLAUDE.md` for general sessions (linter conventions, skip lists, team-specific patterns).

**Local `/code-review`**: the [v2.1.333 changelog](https://code.claude.com/docs/en/changelog) adds `REVIEW.md` support: local reviews follow the root `REVIEW.md` on the repository's default branch. On December 1, 2026, the [local review](https://code.claude.com/docs/en/code-review-local) and [customization](https://code.claude.com/docs/en/code-review-customize) pages still said the local command doesn't read it, so verify on your version.

---

## Claude Ship, `/ship`, and `/steward`

[Claude Ship](https://code.claude.com/docs/en/claude-ship) groups three agents for GitHub pull requests on Team and Enterprise plans: Code Review, [PR Steward](https://code.claude.com/docs/en/pr-steward) (works on failing checks, conflicts, and review comments; public beta), and [Claude Approvals](https://code.claude.com/docs/en/approvals) (a check that applies your `.claude/approvals.yml` policy and reports who still has to approve; public beta). Each is billed through usage credits. They aren't available with Zero Data Retention, the HIPAA configuration, or customer-managed encryption keys, and Approvals has [more limits](https://code.claude.com/docs/en/approvals#availability).

- With Approvals required in GitHub, its [guidance on GitHub rules](https://code.claude.com/docs/en/approvals-github-rules#required-reviews-and-codeowners) is to require no more than one approval in GitHub and ask for more people in `seats`. GitHub can count Claude's approving review as one approval. The same page lists `seats: 0`, and `seats: 1` that the author can fill, among the cases to check for merges without another person.
- PR Steward is designed not to approve or merge. Your settings and GitHub branch rules decide what merges.
- Claude Approvals can post approving reviews where the policy allows it. With auto-merge or a merge queue and a policy that doesn't require a person, [a change can merge with nobody acting](https://code.claude.com/docs/en/approvals-github-rules#merges-without-human-review). The check blocks a merge only if you make it required.
- A policy file on the default branch changes which pull requests Code Review reviews automatically, even in observe mode, which is billed. See [advisory rules](https://code.claude.com/docs/en/approvals-policy#advisory).

### PR Steward: what to know before turning it on

While [PR Steward](https://code.claude.com/docs/en/pr-steward) watches a pull request, **it pushes commits and replies to comments without asking first**. The pull request then carries the `claude-pr-steward-watching` label.

- **Start**: where an Owner sets a repository to **On**, it starts when a pull request is opened, reopened or marked ready, and at the next push to an open one it hasn't started on. By default it skips drafts, forks, bot-opened pull requests and authors without write access. An Owner can change the [start setting](https://code.claude.com/docs/en/pr-steward-setup#choose-when-pr-steward-starts-in-each-repository).
- **Work**: failing checks caused by code the pull request touches, merge conflicts, small review requests, [Code Review](https://code.claude.com/docs/en/code-review) findings marked **Important**, lint and bug findings from other bots, and Approvals check items a commit can fix. After its push, Approvals [can ask for approvals again](https://code.claude.com/docs/en/approvals-policy#earlier-approvals-after-a-new-push).
- **Stop**: remove the label or comment `@claude stop`. Settings for pull requests you open later are in **Settings > Code** on claude.ai.
- **Compare**: [auto-fix](https://code.claude.com/docs/en/claude-code-on-the-web#auto-fix-pull-requests) and `/steward` run in your own sessions, act as you and use your usage. PR Steward acts as the Claude GitHub App and bills the organization. Auto-fix fails on a pull request that PR Steward is watching.
- **Cost**: billed by tokens to usage credits, with **no spend limit of its own until an Owner [sets one](https://code.claude.com/docs/en/pr-steward-setup#set-pr-steward%E2%80%99s-spend-limits)**.

It is in public beta for Team and Enterprise plans, on github.com or a connected GitHub Enterprise Server instance on port 443 (page read on December 1, 2026).

### `/ship` and `/steward` in your session

The [`/ship` and `/steward` commands](https://code.claude.com/docs/en/ship-command) run in your own CLI session (v2.1.330+) and count against your usage. `/ship` can commit all uncommitted changes, push, and open the pull request with no confirmation prompt, then runs `/code-review` and watches the pull request. It looks for secrets by file name only, so check your files first. `/steward` skips the review. Run a watch only where you trust everyone who can merge to the base branch or push to your branch: they can run programs on your computer with your credentials. `CLAUDE_CODE_DISABLE_SHIP=1` turns both off (v2.1.331+). On hosts other than GitHub, such as GitLab, Bitbucket or Azure DevOps, a watch can follow your branch, but the commands do not commit, push or open anything when they start (before v2.1.331, no watch starts there). Third-party providers and Claude apps gateway sessions need v2.1.331+, cloud sessions do not have the commands, and in a public repository `/ship` does not commit your uncommitted changes.

Where the built-in `/ship` is available, Claude Code does not load a custom skill with that name. This includes the [`ship` example skill](../../examples/skills/ship/SKILL.md) in this repository, a pre-deploy checklist: rename it, or turn the built-in commands off.

---

## Pricing

Code Review is billed on token usage through usage credits, **separately from your plan's included usage**, and billed to the organization rather than to the developer who opened or requested the review. Costs appear on the Anthropic bill even when the organization uses Amazon Bedrock, Google Cloud's Agent Platform, or Microsoft Foundry for other Claude Code features ([costs and usage](https://code.claude.com/docs/en/code-review-costs)).

- No flat per-review price: cost scales with the review level, change size, surrounding-code complexity, and the number of candidate issues to verify
- Treat **$15-25 per review** as dated. The [March 9, 2026 preview announcement](https://claude.com/resources/articles/code-review) gave that average, with reviews of about 20 minutes, and the [support article](https://support.claude.com/en/articles/14233555-set-up-code-review-for-claude-code) (dated October 20, 2026) still repeats both. The [October 15 general availability announcement](https://claude.com/resources/articles/code-review-is-now-generally-available) says most reviews now take 6 to 10 minutes and gives no new price. Measure your own cost with a spend limit in place
- "After every push" multiplies cost by push count, and it is the starting setting for new repositories
- Monthly spend limit: **Organization settings > Usage**, for the Claude Code Review service
- Average cost per review per repository: in [**Organization settings > Claude Ship**](https://claude.ai/admin-settings/claude-ship#code-review), click **Edit** on a repository row and read **Cost**; analytics figures are estimated at list price and can differ from the invoice
- Enterprise promotion at GA: eligible Claude Enterprise organizations can claim at least $10,000 in Code Review credits by January 15, 2027; credits expire 30 days after claiming ([terms in the GA announcement](https://claude.com/resources/articles/code-review-is-now-generally-available))

---

### Which budget each route uses

| Route | Billed to |
|-------|-----------|
| Code Review, PR Steward, Claude Approvals | The organization's usage credits, separate from plan usage |
| Local `/code-review` | The session: your plan's usage or API billing |
| `/ship` and `/steward` | Your own session usage |
| `/code-review ultra` | Free runs where your plan includes them, then usage credits, which your account or organization must have turned on ([pricing and free runs](https://code.claude.com/docs/en/ultrareview#pricing-and-free-runs)) |
| [Claude Code GitHub Actions](https://code.claude.com/docs/en/github-actions) | An API key, or your subscription through an OAuth token, plus GitHub Actions minutes. Cloud provider setups are billed by the provider |

> [!WARNING]
> Turning off usage credits does not stop the Claude Ship agents: an agent that is on keeps running and billing the organization. [Turn them off](https://code.claude.com/docs/en/claude-ship#turn-off-claude-ship) in this order: Approvals, PR Steward, then Code Review. Approvals comes before Code Review because a policy can start billed reviews even where Code Review is off.

---

## Cross-reference

For manual code review workflows (CLI, no Team/Enterprise required):
- [Multi-agent code review workflow](#split-role-sub-agents): DIY agent teams via CLI
- [GitHub Actions integration](./github-actions.md): custom CI/CD automation (self-hosted alternative to this managed service)
- [Multi-provider code review](./multi-provider-code-review.md): running Claude alongside CodeRabbit/Greptile without redundant findings, self-hosted
- GitLab CI/CD: self-hosted Claude integration for GitLab pipelines
- Code Review plugin: on-demand local reviews before pushing (available in the plugin marketplace)
- [From code to merge](https://www.florian.bruniaux.com/guides/from-code-to-merge/): the author's talk guide on organizing agent workflows as a team, from local checks and AI reviews to results tied to the right commit

---

## Using Claude to review outside GitHub

The managed service and the Claude Ship agents work on GitHub only. On GitLab, these routes exist:

| Route | What it does | Limits |
|-------|--------------|--------|
| [`/code-review --comment`](https://code.claude.com/docs/en/code-review-local#post-findings-to-a-gitlab-merge-request) (v2.1.257+) | Posts the findings on a merge request as a single note, through the `glab` CLI | Runs in a developer's session. On a self-managed instance, pass the URL or the `!123` form. Without `glab`, findings stay in the terminal |
| [Claude Code in GitLab CI/CD](https://code.claude.com/docs/en/gitlab-ci-cd) | Runs Claude Code in your own pipeline | Beta, maintained by GitLab. You manage credentials, tool permissions, timeouts and cost |
| [`/steward` or `/ship` watch](https://code.claude.com/docs/en/ship-command) (v2.1.331+) | Watches your branch for up to seven days | Doesn't commit, push or open anything when it starts. Over HTTPS, it can read the GitLab API with the sign-in git keeps for the remote, without asking first |

GitLab sells its own review features, which this page doesn't assess.

---

## What published quality figures cover

| Figure | Who measured it | What it doesn't tell you |
|--------|-----------------|--------------------------|
| Under 1% of findings marked incorrect; substantive review comments on 54% of PRs, up from 16% ([announcement](https://claude.com/resources/articles/code-review), March 9, 2026) | Anthropic, on its own pull requests, during the preview | No sample size. It is the vendor measuring its product |
| A tool listed as "Claude": F1 51.9, recall 46.0, fifth in the top-five table, March 21 to April 20, 2026 ([CodeReviewBench preprint](https://arxiv.org/html/2611.26942), v1) | Authors mostly at Martian, which funded the work and maintains the benchmark; two others are at Greptile and Augment, whose tools are evaluated | The paper doesn't say which Claude product or version it measured. The window predates general availability, and the data is open-source pull requests only |

We found no independent measurement identified as the generally available service. This search was not exhaustive. Before relying on any figure, compare reviewers on the same sample of your own pull requests and record useful findings, false findings, missed defects and cost.

---

## A review informs the acceptance policy

A posted review is evidence to qualify, not permission to merge. Confirm the reviewed revision, actual execution and covered scope, then apply the repository's required checks and authorized decision process. Preserve unresolved findings and disagreements when summarizing. The [multi-provider workflow](./multi-provider-code-review.md#blocking-merge-the-ci-gate) covers these boundaries and a local control exercise; it does not establish the managed service's runtime behavior.

## Known limitations

- Team and Enterprise only, no Free/Pro access
- Not available with Zero Data Retention, the HIPAA configuration (not covered by Anthropic's BAA), or customer-managed encryption keys
- GitHub only for the managed service (see [reviewing outside GitHub](#using-claude-to-review-outside-github))
- The **Claude Code Review** check run doesn't conclude as a failure, so by itself it doesn't block a merge
- Instructions that depend on `REVIEW.md` apply fully only when it is read from a [protected default branch](https://code.claude.com/docs/en/code-review-customize#which-branch-review-md-is-read-from)
- Reviews do not run in self-hosted environments and do not build or execute your code
- Automatic reviews skip drafts and PRs from forks; request those with a comment command
- Anthropic internal stats from the preview: ~7.5 issues found per PR >1000 lines, <1% false positive rate (self-reported, not independently verified)
