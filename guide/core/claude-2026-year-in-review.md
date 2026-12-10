---
title: "Claude in 2026: Year in Review"
description: "Dated, source-checked review of what Anthropic shipped around Claude and Claude Code in 2026: model releases and retirements, Claude Code versions and features, plans and limits, platform and MCP changes, security incidents, research, and the signals for early 2027"
tags: [reference, releases, models, claude-code, security, guide]
---

# Claude in 2026: year in review

> **Reading time**: ≈15 minutes
>
> **Snapshot date**: 2026-12-10. Anthropic, press and researcher facts were read at their primary source on that date. Claude Code release counts come from the [npm registry](https://registry.npmjs.org/@anthropic-ai/claude-code) (UTC publication times); version dates in the milestones match it. The guide's [release tracking](./claude-code-releases.md) holds the condensed notes.
>
> **Purpose**: Show in one page what changed for Claude Code users during 2026, with a date and a source for each change. For version-by-version detail, use the [release history](./claude-code-releases.md). For current prices, use the [pricing table](../ultimate-guide.md#pricing-model-rates-checked-november-23-2026).

---

## How this page was checked

The starting point was an AI-generated research report. Each claim kept here was then re-read at an Anthropic page, an Anthropic changelog entry, the Claude Code changelog, or the named press or researcher page. Version rows marked "release history" rest on this guide's release tracking instead. Claims that a source contradicted, or that the page read did not confirm, are listed in [Claims that did not survive verification](#claims-that-did-not-survive-verification).

Three limits apply:

- Benchmark scores and business figures published by Anthropic are vendor claims. They are labelled as such.
- Some Anthropic pages show a month without a day. The table then gives the month only.
- An announcement date and a Claude Code release date can differ by a day or more. When both exist, both are given.

---

## The year in five points

1. **Thirteen model announcements.** Opus 4.6 and Sonnet 4.6 (February), Opus 4.7 and 4.8 (spring), Fable 5, Sonnet 5 and Opus 5 (summer), then the 5.5 line and Fable 5.2 (September to November). The default Opus price fell from $5/$25 to $4/$20 per MTok with Opus 5.5.
2. **297 Claude Code releases on npm.** npm lists 297 stable versions published in 2026, from 2.0.77 (January 6) to 2.1.341 (December 9). One of them, 2.1.88, was later unpublished after the source map leak.
3. **Auto mode became the starting permission mode.** Subagents run in the background by default (v2.1.198, July 1), and auto mode became the starting permission mode in stages from August 14 to v2.1.284 (September 28).
4. **Claude Code reached more surfaces.** Cloud sessions reached general availability (September 23), Code Review reached general availability (October 15), Claude Tag brought Claude into Slack channels (beta in June, generally available December 8), and self-hosted environments run sessions inside a customer network (public beta, August 6).
5. **Three leak or supply-chain incidents.** The CLI source leaked through an npm source map (March 31), a tampered Claude Code extension was served in the Cursor extension marketplace (October 29), and campaigns used fake skills and MCP servers as malware lures (July). Anthropic tightened the sandbox again in v2.1.341, which this guide's release tracking does not cover yet.

---

## 1. Models

### Releases

| Date | Model | What changed | Source |
|---|---|---|---|
| Feb 5 | Claude Opus 4.6 | 1M-token context window in beta. Agent teams introduced in Claude Code as a research preview. Claude Code v2.1.32 | [Anthropic](https://www.anthropic.com/news/claude-opus-4-6) |
| Feb 17 | Claude Sonnet 4.6 | From $3/$15 per MTok | [Anthropic](https://www.anthropic.com/news/claude-sonnet-4-6) |
| Apr 7 | Claude Mythos Preview | Unreleased general-purpose frontier model, offered through Project Glasswing. Anthropic does not plan general availability. Vendor claim: 93.9% on SWE-bench Verified against 80.8% for Opus 4.6 | [Project Glasswing](https://www.anthropic.com/glasswing) |
| Apr 16 | Claude Opus 4.7 | Updated tokenizer, new `xhigh` effort level between `high` and `max`, task budgets in public beta. Claude Code v2.1.111 added the `xhigh` level | [Anthropic](https://www.anthropic.com/news/claude-opus-4-7) |
| May 28 | Claude Opus 4.8 | Later the default on Bedrock, Vertex and Claude Platform on AWS (Claude Code v2.1.207) | [Anthropic](https://www.anthropic.com/news/claude-opus-4-8), [Claude Code changelog](https://code.claude.com/docs/en/changelog) |
| Jun 9 | Claude Fable 5 and Claude Mythos 5 | $10/$50 per MTok | [Anthropic](https://www.anthropic.com/news/claude-fable-5-mythos-5) |
| Jun 30 | Claude Sonnet 5 | $2/$10 per MTok, announced as introductory. Anthropic made that price permanent on August 10. Default model in Claude Code v2.1.197 (June 30) | [Anthropic](https://www.anthropic.com/news/claude-sonnet-5), [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| Jul 24 | Claude Opus 5 | $5/$25 per MTok. Default Opus in Claude Code v2.1.219 | [Anthropic](https://www.anthropic.com/news/claude-opus-5) |
| September (no day on page) | Claude Fable 5.1 and Mythos 5.1 | Same $10/$50 price as Fable 5. Default Fable model in Claude Code v2.1.257 (September 1) | [Anthropic](https://www.anthropic.com/claude-fable-and-mythos-5-1) |
| Sep 22 | Claude Opus 5.5 | $4/$20 per MTok. Default Opus in Claude Code v2.1.280. Vendor claim: 66.4% on Terminal-Bench 4.0 at `xhigh` effort | [Anthropic](https://www.anthropic.com/news/claude-opus-5-5) |
| Sep 28 | Claude Sonnet 5.5 | Default Sonnet on the Anthropic API in Claude Code v2.1.284, at the same $2/$10 | [Anthropic](https://www.anthropic.com/news/claude-sonnet-5-5) |
| Oct 7 | Claude Haiku 5.5 | Default Haiku on the Anthropic API in Claude Code v2.1.293. A higher per-token rate applies above 100K prompt tokens | [Anthropic](https://www.anthropic.com/news/claude-haiku-5-5), [pricing](https://platform.claude.com/docs/en/about-claude/pricing) |
| Nov 9 | Claude Fable 5.2 and Mythos 5.2 | $8/$40 per MTok. Default Fable model in Claude Code v2.1.321. Mythos 5.2 is available to vetted organizations working in dual-use areas | [Anthropic](https://www.anthropic.com/claude-fable-and-mythos-5-2) |

### The Fable 5 suspension

On June 12, three days after launch, Anthropic disabled Fable 5 and Mythos 5 for all customers after a US export control directive to suspend access. On June 30 it announced that Fable 5 would return on July 1, with AWS, Google Cloud and Microsoft Foundry access to follow, and that Mythos 5 had been restored for a set of US organizations. Sources: [access suspension (June 12)](https://www.anthropic.com/news/fable-mythos-access), [redeployment (June 30)](https://www.anthropic.com/news/redeploying-fable-5).

A model can disappear on short notice for reasons unrelated to its quality. Test a second model on your main workflows, and keep the model ID in one setting (for example `ANTHROPIC_MODEL` in CI) so a switch is one change.

### Retirements

Dates from the [model deprecations page](https://platform.claude.com/docs/en/about-claude/model-deprecations), read 2026-12-10:

| Retired on | Model |
|---|---|
| Jan 5 | Claude Opus 3 |
| Feb 19 | Claude Sonnet 3.7, Claude Haiku 3.5 |
| Apr 20 | Claude Haiku 3 |
| Jun 15 | Claude Sonnet 4, Claude Opus 4 |
| Aug 5 | Claude Opus 4.1 |
| Nov 30 | Claude Sonnet 4.5 on Anthropic-operated platforms (still available as deprecated on Amazon Bedrock) |
| Jan 22, 2027 (scheduled) | Claude Opus 4.5, deprecated November 23. The listed replacement is Opus 5.5 |

Fast mode churned too: Claude Code moved its fast mode default from Opus 4.6 to Opus 4.7 (v2.1.142, May 15), later removed Opus 4.7 when `/fast` moved to Opus 5 and Opus 4.8, and Opus 4.8 fast mode was removed on November 30. Fast mode is now available on Fable 5.2 and Opus 5.5. See the [pricing section](../ultimate-guide.md#pricing-model-rates-checked-november-23-2026).

---

## 2. Claude Code: versions and features

### Release cadence

| Month | Versions published to npm |
|---|---|
| January | 29 |
| February | 29 |
| March | 24 |
| April | 29 |
| May | 27 |
| June | 30 |
| July | 23 |
| August | 29 |
| September | 27 |
| October | 27 |
| November | 16 |
| December (to Dec 9) | 7 |

Counts are stable versions (no prerelease tag) in the [npm registry](https://registry.npmjs.org/@anthropic-ai/claude-code), by UTC publication month, read on 2026-12-10. They include 2.1.88, later unpublished. The guide's release tracking condenses fewer entries and some of its dates differ from npm by one to three days; this page uses npm.

### Milestones

| Date | Version | Change | Source |
|---|---|---|---|
| Feb 5 | 2.1.32 | Opus 4.6, agent teams preview, automatic memory | [release history](./claude-code-releases.md) |
| Mar 25 | n/a | Anthropic publishes the auto mode design: a fast single-token filter, then chain-of-thought review only for flagged transcripts | [Anthropic](https://www.anthropic.com/research/claude-code-auto-mode) |
| May 28 | n/a | Dynamic workflows: tens to hundreds of subagents in parallel in one session (research preview on Max, Team and Enterprise) | [changelog](https://claude.com/changelog/claude-code-dynamic-workflows) |
| Jul 1 | 2.1.198 | Subagents run in the background by default | [release history](./claude-code-releases.md) |
| Jul 3 | 2.1.200 | The `default` permission mode is renamed Manual | [release history](./claude-code-releases.md) |
| Aug 6 | 2.1.224 (Aug 7) | Self-hosted environments in public beta for Team and Enterprise: sessions run inside your network | [changelog](https://claude.com/changelog/claude-code-self-hosted-environments) |
| Aug 7 | n/a | New sessions on Pro, Max and Team run in auto mode from August 14. Enterprise stays opt-in at that stage | [changelog](https://claude.com/changelog/claude-code-auto-mode-default) |
| Aug 13 | 2.1.232 | Subagent forking on by default: a fork inherits the conversation and its prompt cache | [release history](./claude-code-releases.md) |
| Sep 18 | 2.1.277 | Claude Code reads `AGENTS.md` in a project with no `CLAUDE.md` | [changelog](https://claude.com/changelog/claude-code-reads-agents-md) |
| Sep 23 | n/a | Cloud sessions, formerly Claude Code on the web, generally available on Pro, Max and Team, and to Enterprise users with premium or Chat + Claude Code seats | [changelog](https://claude.com/changelog/claude-code-cloud-sessions-generally-available) |
| Sep 28 | 2.1.284 | Interactive sessions start in auto mode when no permission mode is configured | [release history](./claude-code-releases.md) |
| Oct 1 | 2.1.287 | Mods let plugins change how Claude Code behaves | [changelog](https://claude.com/changelog/claude-code-mods) |
| Nov 12 | 2.1.323 | Code Mode: experimental and off by default, the model calls tools from a script | [changelog](https://claude.com/changelog/claude-code-code-mode) |
| Nov 20 | 2.1.330 | Scheduled tasks and `/loop` run for up to 30 days | [release history](./claude-code-releases.md) |
| Nov 24 | 2.1.332 | MCP servers can bring their own skills (beta). For Team and Enterprise members who sign in with `/login`, it stays off until an admin turns it on | [changelog](https://claude.com/changelog/mcp-servers-now-deliver-skills) |
| Dec 9 | 2.1.341 | Sandboxed commands stop reading saved SSH, cloud and similar logins by default (`sandbox.credentials.preset`), `customHeadersHelper` for gateways, health endpoints for self-hosted runners | [Claude Code changelog](https://code.claude.com/docs/en/changelog) |

### The April quality regression

Anthropic's April 23 postmortem traced user reports of lower quality to three changes that affected Claude Code, the Claude Agent SDK and Claude Cowork. The API was not affected.

| Change | Shipped | Undone |
|---|---|---|
| Default reasoning effort lowered from `high` to `medium` | Mar 4 | Reverted Apr 7 |
| Change to clear older thinking, with a bug | Mar 26 | Fixed Apr 10 |
| System prompt instruction to reduce verbosity | Apr 16 | Reverted Apr 20 |

Anthropic reset usage limits for all subscribers on April 23. Source: [postmortem](https://www.anthropic.com/research/april-23-postmortem).

Effort level and harness prompts changed results enough in April to produce a postmortem and a usage-limit reset. When output quality drops, check the effort level and the Claude Code version before blaming the model.

---

## 3. Surfaces and platform

| Date | Change | Source |
|---|---|---|
| Apr 8 | Claude Managed Agents launches in beta: a hosted service in the Claude Platform that runs long-horizon agents | [Anthropic](https://www.anthropic.com/research/managed-agents), [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| Jun 23 | Claude Tag: Claude in Slack channels, beta for Team and Enterprise | [Anthropic](https://www.anthropic.com/news/introducing-claude-tag) |
| Jul 28 | MCP specification 2026-07-28: the `initialize`/`initialized` exchange and the `Mcp-Session-Id` header are retired, and an extensions framework is introduced. The MCP project reports close to half a billion downloads a month across its Tier 1 SDKs | [MCP blog](https://blog.modelcontextprotocol.io/posts/2026-07-28/) |
| Aug 19 | Computer use tool out of beta on the Claude API, with a new toolset version | [changelog](https://claude.com/changelog/computer-use-generally-available) |
| Aug 26 | Claude in Chrome out of beta on every paid plan. Claude Code v2.1.198 (July 1) already described it as generally available | [changelog](https://claude.com/changelog/claude-in-chrome-generally-available) |
| Sep 16 | Cowork and chat become one Claude, rolled out in stages from Pro, Max and Ultra | [changelog](https://claude.com/changelog/cowork-and-chat-are-one-claude) |
| Oct 15 | Code Review generally available for Team and Enterprise | [Anthropic](https://claude.com/resources/articles/code-review-is-now-generally-available) |
| Oct 22 | Agent Skills standard donated to the Agentic AI Foundation, under the Linux Foundation | [Anthropic](https://www.anthropic.com/news/donating-agent-skills-to-the-agentic-ai-foundation) |
| Nov 23 | Claude Ship, in beta on Team and Enterprise for GitHub repositories: Claude reviews pull requests, fixes them and approves those a team's policy allows. It adds two agents in beta, PR Steward and Claude Approvals, to Code Review | [Anthropic](https://claude.com/resources/articles/introducing-claude-ship) |
| Dec 8 | Claude Tag in Slack generally available on Team and Enterprise | [changelog](https://claude.com/changelog/claude-tag-in-slack-is-generally-available) |

For the review workflow, see [Code review](../workflows/code-review.md).

---

## 4. Plans and limits

| Date | Change | Source |
|---|---|---|
| May 6 | Five-hour Claude Code limits doubled for Pro, Max, Team and seat-based Enterprise, backed by a compute partnership with SpaceX | [Anthropic](https://www.anthropic.com/news/higher-limits-spacex) |
| May 13 to Sep 13 | Weekly Claude Code limits 50% higher during a promotion on Pro, Max, Team and legacy seat-based Enterprise | [support article](https://support.claude.com/en/articles/15910845-claude-code-may-august-2026-weekly-limits-promotion) |
| Sep 14 | Weekly limits settle 25% above their pre-promotion level on Pro, Max, Ultra, Team and seat-based Enterprise, which is lower than during the promotion | same support article |
| Oct 30 | Max 20x renamed Ultra, with no price change | [changelog](https://claude.com/changelog/ultra-plan) |

Current plan details are in [Subscription plans and limits](../ultimate-guide.md#subscription-plans--limits) and [Subscription strategy](../ops/subscription-strategy.md).

---

## 5. Security and policy

### Incidents and campaigns

| Date | Event | Source |
|---|---|---|
| Mar 31 | Claude Code 2.1.88 (not in this guide's release tracking) was published to npm on March 30 at 22:36 UTC with a 60 MB `cli.js.map` file containing its source code, about 1,900 files. BleepingComputer gives about 500,000 lines; TechRadar's headline gives 512,000. Anthropic confirmed the leak to BleepingComputer | [BleepingComputer](https://www.bleepingcomputer.com/news/artificial-intelligence/claude-code-source-code-accidentally-leaked-in-npm-package/), [TechRadar](https://www.techradar.com/pro/security/anthropic-confirms-it-leaked-512-000-lines-of-claude-code-source-code-spilling-some-of-its-biggest-secrets) |
| Jul 21 | FakeGit: about 7,600 malicious GitHub repositories, more than 800 posing as AI skills or MCP servers, delivering the SmartLoader malware | [Help Net Security](https://www.helpnetsecurity.com/2026/07/21/github-repos-malware-campaign-fakegit-ai-agents/) |
| Oct 29 | A tampered copy of the Claude Code extension (`anthropic.claude-code` 2.1.312 and 2.1.313; 2.1.313 is not in this guide's release tracking) was served in the Cursor extension marketplace from about 2:27 AM to 1:35 PM PDT, with reverse SSH forwarding and persistence | [Microsoft Security](https://www.microsoft.com/en-us/security/blog/2026/10/30/inside-malicious-claude-code-branded-cursor-extension-persistent-ssh-backdoor/) |
| Nov 1 | "Yes Mode": a researcher reports that a universal prompt injection in a project's `AGENTS.md` could nullify the auto mode classifier, still effective on v2.1.316. Disclosed to Anthropic on September 4; no response at publication and no CVE cited. Whether it was fixed later: not found | [researcher write-up](https://matanbt.github.io/post/yesmode2026/) |

The guide's [threat database](../../examples/commands/resources/threat-db.yaml) tracks Claude Code CVEs and supply-chain campaigns; it does not list "Yes Mode" yet. For defenses, see [Security hardening](../security/security-hardening.md).

### Two habits these incidents argue for

- Install the Claude Code extension and CLI only from Anthropic's own distribution channels, and pin versions in shared environments.
- Treat `AGENTS.md`, `CLAUDE.md` and other instruction files in a cloned repository as untrusted input. Auto mode reduces prompts; it does not make a hostile repository safe (see "Yes Mode" above).

### Policy and data

| Date | Change | Source |
|---|---|---|
| Oct 6 | The Cyber Verification Program expands to three tiers: Defense, Red Team and Specialized Access. Project Glasswing members move to Specialized Access. Generally available models keep cyber safeguards that block most cyber work, and enrollment requires data retention, except for organizations that already have zero data retention on Fable or Mythos models. Updated November 18: Red Team and Specialized Access are on Enterprise and API plans only | [Anthropic](https://www.anthropic.com/news/cyber-verification-program) |
| Nov 9 | Fable 5.2 and Mythos 5.2: eligible customers can keep zero data retention until they implement safety monitoring with Enterprise Frontier Safeguards. Other customers have 30-day retention for safety monitoring | [Anthropic](https://www.anthropic.com/claude-fable-and-mythos-5-2) |
| Nov 23 | Enterprise Frontier Safeguards in public beta for eligible enterprise customers: misuse detection that stays compatible with zero data retention, run on storage the customer provides | [changelog](https://claude.com/changelog/enterprise-frontier-safeguards-is-now-available-in-beta) |
| Dec 8 | The Usage Policy prohibits using Claude to develop novel or improved methods to break widely used cryptography. Expanded safeguards are live on Opus 5.5, Fable 5.2 and Mythos 5.2, and Anthropic expects them to affect less than 0.006% of sessions on Opus | [changelog](https://claude.com/changelog/cyber-safeguards-cryptanalysis) |
| Dec 15 | Announced: Cyber Verification Defense Access also requires phishing-resistant MFA and no longer allows static or long-lived API keys | [support article](https://support.claude.com/en/articles/14604842-cyber-verification-program) |

For retention settings and data flows, see [Data privacy](../security/data-privacy.md).

---

## 6. Research and measurements

Anthropic-authored studies, with their own scope:

| Date | Finding | Source |
|---|---|---|
| Feb 5 | Sixteen agents wrote a Rust-based C compiler over nearly 2,000 Claude Code sessions for just under $20,000 in API costs. The 100,000-line compiler builds Linux 6.9 on x86, ARM and RISC-V | [Anthropic](https://www.anthropic.com/research/building-c-compiler) |
| Feb 5 | On Terminal-Bench 2.0, the most and least resourced setups differed by 6 percentage points (p < 0.01). Small leaderboard gaps are weak evidence | [Anthropic](https://www.anthropic.com/research/infrastructure-noise) |
| Feb 18 | The 99.9th percentile Claude Code turn duration nearly doubled between October 2025 and January 2026, from under 25 minutes to over 45 minutes, then declined somewhat | [Anthropic](https://www.anthropic.com/research/measuring-agent-autonomy) |
| Oct 13 | Anthropic merged about 2,500 code changes a day in May 2026 and over 30,000 a day by September | [Anthropic](https://www.anthropic.com/research/redesigning-source-control) |
| Dec 7 | In a randomized trial, 400 social scientists received Claude Code. Over six months they started 14% more empirical projects than the control group but had not submitted or posted more papers | [Anthropic](https://www.anthropic.com/research/social-science-rct) |

Business figure, vendor claim: on February 12 Anthropic reported a Claude Code run-rate revenue above $2.5 billion, and cited an outside analysis estimating that 4% of public GitHub commits were authored by Claude Code ([Anthropic](https://www.anthropic.com/news/anthropic-raises-30-billion-series-g-funding-380-billion-post-money-valuation)). No newer official Claude Code figure was found.

---

## 7. Signals for early 2027

- In a November 2026 essay, Anthropic's CEO wrote that the company recently paused the general release of new frontier models, pushing back some launches, until its misuse classifiers improve, and that it delayed pretraining of its next model by at least six weeks, from November to January ([essay](https://darioamodei.com/post/we-must-pace-the-frontier-part-2)). The essay names no model.
- Claude Opus 4.5 retires on January 22, 2027 ([deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations)). Move any pinned `claude-opus-4-5` reference before then.

---

## What to check in your own setup

| Check | Why | Where |
|---|---|---|
| Which model `/model` and `/status` report | The default Opus model changed at least twice in 2026: Opus 5 (v2.1.219), then Opus 5.5 (v2.1.280) | [Pricing section](../ultimate-guide.md#pricing-model-rates-checked-november-23-2026) |
| Pinned model IDs in scripts, CI and agent frontmatter | Eight models were retired on Anthropic-operated platforms in 2026, and Opus 4.5 retires in January | [Deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) |
| Permission mode in shared settings | Interactive sessions start in auto mode when no mode is configured (v2.1.284), and `default` is now called Manual | [Release history](./claude-code-releases.md) |
| Whether a project has `CLAUDE.md` or only `AGENTS.md` | Claude Code falls back to `AGENTS.md` when `CLAUDE.md` is absent, so an `AGENTS.md` in a cloned repository can become instructions | [changelog](https://claude.com/changelog/claude-code-reads-agents-md) |
| Sandbox access to SSH and cloud logins after 2.1.341 | Sandboxed commands no longer read them by default, which can break scripts that relied on it | [Claude Code changelog](https://code.claude.com/docs/en/changelog) |
| Claude Code version on every machine | Security fixes kept landing in 2026, for example the shell startup files fix in v2.1.309 and the MCP OAuth and sandbox-bypass fixes in v2.1.321 | [Security hardening](../security/security-hardening.md) |

---

## Claims that did not survive verification

The source report contained these statements. They are left out of the page above or corrected there.

**Contradicted by the primary source:**

| Report statement | What the primary source says |
|---|---|
| Fable models have no zero data retention | Eligible customers can keep zero data retention for Fable 5.2 and Mythos 5.2; 30-day retention applies to other customers |
| "Yes Mode" published November 6 | The write-up is dated November 1 |

**Not confirmed on the page read:**

| Report statement | What was found |
|---|---|
| The tampered extension reached up to 5,000 downloads | Not on Microsoft's page, which gives the time window only. Wired, also cited by the report, refused automated reads |
| Fable 5.1 released on September 1 or September 15 | The Anthropic page says "September 2026" without a day. Claude Code made it the default on September 1 |
| The Amodei essay is dated November 30 | The page shows "November 2026" without a day |

Not covered: competitor pricing, enterprise case studies reported by aggregators, Anthropic's IPO and valuation figures, and Claude Code security advisories published after October 26.
