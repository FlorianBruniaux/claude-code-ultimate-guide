---
title: "Claude in 2026: Dated Reference"
description: "Dated source tables for Claude and Claude Code changes in 2026: models, releases, plans, security and API updates, with verification limits."
tags: [reference, releases, models, claude-code, security, guide]
---

# Claude in 2026: dated changes and source reference

This dated reference keeps the change tables, sources, verification method and rejected claims behind the [Claude in 2026 setup decisions and checklist](https://cc.bruniaux.com/claude-2026/). Use the overview to decide what to check in your setup, and this page to inspect the evidence.

> **Reading time**: ≈20 minutes
>
> **Snapshot date**: 2026-12-10, updated 2026-12-24. Anthropic, press and researcher facts were read at their primary source on December 10. The December 24 update covers Claude Code releases through 2.1.357 (December 23), the Opus 5.6 and Sonnet 5.6 launch, and the Anthropic changelog and API release notes entries cited for them, read that day. Stars, downloads and advisory counts stay as read on December 10. Claude Code release counts come from the [npm registry](https://registry.npmjs.org/@anthropic-ai/claude-code) (UTC publication times); version dates in the milestones match it. The guide's [release tracking](./claude-code-releases.md) holds the condensed notes.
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

1. **Fourteen model announcements.** Opus 4.6 and Sonnet 4.6 (February), Opus 4.7 and 4.8 (spring), Fable 5, Sonnet 5 and Opus 5 (summer), the 5.5 line and Fable 5.2 (September to November), then Opus 5.6 and Sonnet 5.6 (December 21). The default Opus price fell from $5/$25 to $4/$20 per MTok with Opus 5.5 and stayed there with Opus 5.6.
2. **310 Claude Code releases on npm.** npm lists 310 stable versions published in 2026 through December 23, from 2.0.77 (January 6) to 2.1.357 (December 23). One of them, 2.1.88, was later unpublished after the source map leak.
3. **Auto mode became the starting permission mode.** Subagents run in the background by default (v2.1.198, July 1), and auto mode became the starting permission mode in stages from August 14 to v2.1.284 (September 28).
4. **Claude Code reached more surfaces.** Cloud sessions reached general availability (September 23), Code Review reached general availability (October 15), Claude Tag brought Claude into Slack channels (beta in June, generally available December 8), and self-hosted environments run sessions inside a customer network (public beta, August 6).
5. **Three leak or supply-chain incidents.** The CLI source leaked through an npm source map (March 31), a tampered Claude Code extension was served in the Cursor extension marketplace (October 29), and campaigns used fake skills and MCP servers as malware lures (July). Anthropic tightened the sandbox again in v2.1.341, v2.1.346 and v2.1.349.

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
| Dec 21 | Claude Opus 5.6 and Sonnet 5.6 | $4/$20 and $2/$10 per MTok, on the Claude API, Bedrock (`bedrock-runtime`), Claude Platform on AWS, Google Cloud and Microsoft Foundry. Default Opus and Sonnet on most plans and providers in Claude Code v2.1.354, with 1M context there (the announcement states no context window). On Enterprise an admin turns them on, and the default stays Opus 5.5 for now. Vendor claim: 73.0% on Terminal-Bench 4.1 for Opus 5.6, a newer benchmark version than the 4.0 figure given for Opus 5.5 | [Anthropic](https://www.anthropic.com/news/claude-opus-5-6), [API release notes](https://platform.claude.com/docs/en/release-notes/overview), [Claude Code changelog](https://code.claude.com/docs/en/changelog) |

### The Fable 5 suspension

On June 12, three days after launch, Anthropic disabled Fable 5 and Mythos 5 for all customers after a US export control directive to suspend access. On June 30 it announced that Fable 5 would return on July 1, with AWS, Google Cloud and Microsoft Foundry access to follow, and that Mythos 5 had been restored for a set of US organizations. Sources: [access suspension (June 12)](https://www.anthropic.com/news/fable-mythos-access), [redeployment (June 30)](https://www.anthropic.com/news/redeploying-fable-5).

A model can disappear on short notice for reasons unrelated to its quality. Test a second model on your main workflows, and keep the model ID in one setting (for example `ANTHROPIC_MODEL` in CI) so a switch is one change.

### Retirements

Dates from the [model deprecations page](https://platform.claude.com/docs/en/about-claude/model-deprecations), read 2026-12-10 (the Opus 4.5 row re-read 2026-12-24):

| Retired on | Model |
|---|---|
| Jan 5 | Claude Opus 3 |
| Feb 19 | Claude Sonnet 3.7, Claude Haiku 3.5 |
| Apr 20 | Claude Haiku 3 |
| Jun 15 | Claude Sonnet 4, Claude Opus 4 |
| Aug 5 | Claude Opus 4.1 |
| Nov 30 | Claude Sonnet 4.5 on Anthropic-operated platforms (still available as deprecated on Amazon Bedrock) |
| Jan 22, 2027 (scheduled) | Claude Opus 4.5, deprecated November 23. The listed replacements are Opus 5.6 or Opus 5.5 |

Fast mode churned too: Claude Code moved its fast mode default from Opus 4.6 to Opus 4.7 (v2.1.142, May 15), later removed Opus 4.7 when `/fast` moved to Opus 5 and Opus 4.8, and Opus 4.8 fast mode was removed on November 30. Fast mode is now available on Fable 5.2 and Opus 5.5. Opus 5.6 fast mode launched on Google Cloud only (December 21), so new Claude Code sessions with fast mode on stay on Opus 5.5 where Opus 5.6 cannot run fast (v2.1.354). See the [pricing section](../ultimate-guide.md#pricing-model-rates-checked-november-23-2026).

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
| December (to Dec 23) | 20 |

Counts are stable versions (no prerelease tag) in the [npm registry](https://registry.npmjs.org/@anthropic-ai/claude-code), by UTC publication month, read on 2026-12-24 for versions published through December 23 (2.1.358 followed on December 24). They include 2.1.88, later unpublished. The guide's release tracking condenses fewer entries and some of its dates differ from npm by one to three days; this page uses npm.

### Milestones

| Date | Version | Change | Source |
|---|---|---|---|
| Feb 5 | 2.1.32 | Opus 4.6, agent teams preview, automatic memory | [release history](./claude-code-releases.md) |
| Feb 19 | 2.1.49 | `--worktree` (`-w`) starts Claude in an isolated git worktree, and subagents accept `isolation: "worktree"` | [Claude Code changelog](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md) |
| Mar 25 | n/a | Anthropic publishes the auto mode design: a fast single-token filter, then chain-of-thought review only for flagged transcripts | [Anthropic](https://www.anthropic.com/research/claude-code-auto-mode) |
| May 11 | 2.1.139 | `/goal` sets a completion condition and Claude keeps working across turns until it is met. Agent view (research preview) lists every session, running, blocked or done, with `claude agents` | [changelog: /goal](https://claude.com/changelog/claude-code-goal-command), [changelog: agent view](https://claude.com/changelog/claude-code-agent-view) |
| May 28 | n/a | Dynamic workflows: tens to hundreds of subagents in parallel in one session (research preview on Max, Team and Enterprise) | [changelog](https://claude.com/changelog/claude-code-dynamic-workflows) |
| Jun 18 | n/a | Claude Code can turn its work into shareable artifacts, live web pages that update as the work moves on (beta, Team and Enterprise) | [changelog](https://claude.com/changelog/claude-code-artifacts-beta) |
| Jul 1 | 2.1.198 | Subagents run in the background by default | [release history](./claude-code-releases.md) |
| Jul 3 | 2.1.200 | The `default` permission mode is renamed Manual | [release history](./claude-code-releases.md) |
| Aug 6 | 2.1.224 (Aug 7) | Self-hosted environments in public beta for Team and Enterprise: sessions run inside your network | [changelog](https://claude.com/changelog/claude-code-self-hosted-environments) |
| Aug 7 | n/a | New sessions on Pro, Max and Team run in auto mode from August 14. Enterprise stays opt-in at that stage | [changelog](https://claude.com/changelog/claude-code-auto-mode-default) |
| Aug 13 | 2.1.232 | Subagent forking on by default: a fork inherits the conversation and its prompt cache | [release history](./claude-code-releases.md) |
| Sep 18 | 2.1.277 | Claude Code reads `AGENTS.md` in a project with no `CLAUDE.md` | [changelog](https://claude.com/changelog/claude-code-reads-agents-md) |
| Sep 23 | n/a | Cloud sessions, formerly Claude Code on the web, generally available on Pro, Max and Team, and to Enterprise users with premium or Chat + Claude Code seats | [changelog](https://claude.com/changelog/claude-code-cloud-sessions-generally-available) |
| Sep 28 | 2.1.284 | Interactive sessions start in auto mode when no permission mode is configured | [release history](./claude-code-releases.md) |
| Oct 1 | 2.1.287 | Mods let plugins change how Claude Code behaves | [changelog](https://claude.com/changelog/claude-code-mods) |
| Oct 30 | 2.1.314 | `permissions.blockWritesOutsideWorkingDirectories`: Write, Edit and NotebookEdit refuse paths outside the working directories in every permission mode. Shell commands, MCP tools and hooks are not covered | [changelog](https://claude.com/changelog/claude-code-block-outside-edits) |
| Nov 6 | 2.1.319 | `permissions.denyInsteadOfPrompting`: a tool call that would wait on a permission prompt is denied and the turn continues. Only user or managed settings can set it, and it also removes Claude's question and plan tools | [changelog](https://claude.com/changelog/claude-code-deny-instead-of-prompting) |
| Nov 12 | 2.1.323 | Code Mode: experimental and off by default, the model calls tools from a script | [changelog](https://claude.com/changelog/claude-code-code-mode) |
| Nov 20 | 2.1.330 | Scheduled tasks and `/loop` run for up to 30 days | [release history](./claude-code-releases.md) |
| Nov 24 | 2.1.332 | MCP servers can bring their own skills (beta). For Team and Enterprise members who sign in with `/login`, it stays off until an admin turns it on | [changelog](https://claude.com/changelog/mcp-servers-now-deliver-skills) |
| Dec 9 | 2.1.341 | Sandboxed commands stop reading saved SSH, cloud and similar logins by default (`sandbox.credentials.preset`), `customHeadersHelper` for gateways, health endpoints for self-hosted runners | [Claude Code changelog](https://code.claude.com/docs/en/changelog) |
| Dec 14 | 2.1.347 | `/eval-builder` (beta) builds a test set from past pull requests that introduced bugs later fixed, and reports which ones `/code-review` would have caught. A check refuses `rm` on the home folder, the whole disk or a top-level system folder on macOS, Linux and WSL | [changelog](https://claude.com/changelog/eval-builder-for-code-review-beta), [release history](./claude-code-releases.md) |
| Dec 15 | 2.1.349 (Dec 16) | MCP events in beta: Claude Code subscribes to events from MCP servers, such as a finished build, and can act on them (opt-in on Pro, Max and Ultra). The Anthropic entry names v2.1.345 or later; the Claude Code changelog lists the feature in 2.1.349. The default limit on subagents running at once rises from 20 to 64 | [changelog](https://claude.com/changelog/mcp-event-subscriptions-in-claude-code), [release history](./claude-code-releases.md) |
| Dec 17 | 2.1.352 | `/code-review --stack` reviews a branch and the branches it is stacked on in one run. Permission rules can target one MCP tool parameter, such as `mcp__github__create_pull_request(repo:acme*)` | [release history](./claude-code-releases.md) |
| Dec 18 | 2.1.353 | Skills from MCP servers generally available, on by default on Pro, Max and Ultra. Auto mode is shown the block rules from your settings | [changelog](https://claude.com/changelog/skills-from-mcp-servers-are-generally-available), [release history](./claude-code-releases.md) |
| Dec 21 | 2.1.354 | Opus 5.6 and Sonnet 5.6 become the default Opus and Sonnet. Connectors can send and receive local files, and `sandbox.filesystem.ask` prompts before sandboxed commands open listed paths | [release history](./claude-code-releases.md) |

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
| Dec 15 | Voice conversations in Claude Code on web and desktop, in cloud and local sessions, beta on Pro, Max, Ultra and Team | [changelog](https://claude.com/changelog/voice-conversations-in-claude-code) |
| Dec 18 | Agent Proxy for self-hosted Claude Code in beta: a Linux program in your network, between self-hosted sessions and the services they call, checks each request with Anthropic's servers and adds your credentials to allowed ones. For eligible Team and Enterprise organizations; Claude Tag must be set up, and some session data, including request details that can contain cookies or API keys, still reaches Anthropic | [changelog](https://claude.com/changelog/proxy-for-self-hosted-claude-code) |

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

### Claude Code security advisories

The [Claude Code repository](https://github.com/anthropics/claude-code/security/advisories) published 23 security advisories in 2026, read through the GitHub API on December 10: 17 high, 4 medium and 2 low. Four of them concern Claude Desktop. The latest is dated October 26. The high-severity ones below share three themes: the workspace trust dialog, the sandbox boundary, and writes outside the workspace.

| Published | Advisory | Issue | Fixed in |
|---|---|---|---|
| Feb 6 | GHSA-ff64-7w26-62rf (CVE-2026-25725) | Sandbox escape through configuration injection in `settings.json` | 2.1.2 |
| Mar 18 | GHSA-mmgp-wc2j-qcv7 (CVE-2026-33068) | Workspace trust dialog bypass through a repository-controlled settings file | 2.1.53 |
| Apr 20 | GHSA-vp62-r36r-9xqp (CVE-2026-39861) | Sandbox escape through symlink following, writing outside the workspace | 2.1.64 |
| Apr 24 | GHSA-q5hj-mxqh-vv77 (CVE-2026-40068) | Trust dialog bypass through git worktree spoofing, leading to code execution | 2.1.84 |
| Jun 25 | GHSA-7835-87q9-rgvv (CVE-2026-55607) | Sandbox escape through git worktree path confusion | 2.1.163 |
| Oct 5 | GHSA-5j29-h97v-84ch (CVE-2026-103435) | File write through symlink following at write time (TOCTOU) | 2.1.129 |
| Oct 9 | GHSA-pq7j-f95f-qfcv (CVE-2026-86063) | Plugin commit SHA pin bypass, installing attacker-controlled code | 2.1.179 |
| Oct 26 | GHSA-5xjx-9qx6-jcrv (CVE-2026-88968) | TOCTOU race in the Edit tool, writing outside the workspace | 2.1.251 |

Publication trails the fix: 2.1.179 reached npm on June 16, and its advisory was published on October 9. A machine that updates only after reading advisories runs a vulnerable version for months.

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
| Dec 21 | Opus 5.6 requires 30-day data retention unless the organization is eligible for zero data retention. Anthropic's update of December 22 states no change for Free, Pro, Max and Ultra plans, Claude Code included. In Claude Code v2.1.354 the default Opus requires data retention unless the organization is confirmed for zero data retention with it, and `ANTHROPIC_DEFAULT_OPUS_MODEL` keeps Opus 5.5 | [changelog](https://claude.com/changelog/claude-opus-5-6-data-retention), [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |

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
- From January 5, 2027, the experimental advisor turns off in the Claude Code CLI, Claude Desktop and VS Code on Anthropic's own API and apps, except Claude Enterprise in AWS Marketplace. An environment variable turns it back on; its calls then count toward plan usage limits or are billed ([changelog](https://claude.com/changelog/claude-code-advisor-turns-off-by-default)).
- From January 5, 2027, every paid subscription behind a proxy or custom certificate authority sends some requests to paths under `/v1/messages/`. Proxy rules should match the `/v1/messages` prefix (v2.1.352, [release history](./claude-code-releases.md)).
- On January 21, 2027, skills from MCP servers turn on by default for eligible Team and Enterprise members, unless an admin changes two settings first ([changelog](https://claude.com/changelog/skills-from-mcp-servers-are-generally-available)).
- Claude Opus 4.5 retires on January 22, 2027 ([deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations)). Move any pinned `claude-opus-4-5` reference before then. Claude Code 2.1.353 also warns that Claude Opus 4.1 retires on Amazon Bedrock on January 8, 2027.
- From February 16, 2027, auto mode requires server-side safety checks and client-side checks stop working. It needs Claude Code 2.1.345 or later, and scripts, CI and self-hosted runners need updating too ([changelog](https://claude.com/changelog/auto-mode-changes-february-16)).

---

## 8. API and SDKs

| Date | Change | Source |
|---|---|---|
| Apr 7 | The Messages API on Amazon Bedrock in research preview, at `/anthropic/v1/messages`, with the same request shape as the first-party API | [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| May 4 | Workload Identity Federation: workloads authenticate with short-lived OIDC tokens from their own identity provider instead of long-lived API keys | [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| May 11 | Claude Platform on AWS generally available | [changelog](https://claude.com/changelog/claude-platform-on-aws) |
| Jun 26 | Sonnet and Haiku rate limits now match Opus at every tier, and the usage tiers become Start, Build and Scale | [changelog](https://claude.com/changelog/api-rate-limits-raised) |
| Aug 19 | Files API and Skills API out of beta | [changelog](https://claude.com/changelog/files-and-skills-apis-out-of-beta) |
| Aug 20 | Python SDK 1.0: the HTTP layer moves from `httpx` to `httpx2`, Python 3.10 or later is required, and the legacy Text Completions API and the `temperature`, `top_p` and `top_k` parameters on Messages methods are removed | [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| Oct 21 | API version 2026-10-21, with new SDK majors that send it by default: Python 2.0.0, TypeScript 1.0.0, C# 13.0.0, Go 2.0.0, Java 3.0.0, PHP 1.0.0, Ruby 2.0.0 and `ant` CLI 2.0.0. The new SDK and CLI versions are licensed under Apache 2.0 instead of MIT | [API release notes](https://platform.claude.com/docs/en/release-notes/overview), [migration guide](https://platform.claude.com/docs/en/api/migration-2026-10-21) |
| Oct 22 | Claude Models on Google Cloud generally available | [changelog](https://claude.com/changelog/claude-models-on-google-cloud) |
| Nov 10 | Ramp limits: after a sharp jump in traffic, a request can return a 429 `rate_limit_error` with `ramp_limit_exceeded`, even under the rate limits | [changelog](https://claude.com/changelog/claude-api-adds-ramp-limits) |
| Dec 1 | Claude Managed Agents for Amazon Bedrock in beta | [changelog](https://claude.com/changelog/claude-managed-agents-on-amazon-bedrock) |
| Dec 16 | Rust SDK in public beta, and OpenTelemetry export for the Claude Platform out of beta | [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |
| Dec 21 | Code written for Opus 5.5 or Sonnet 5.5 can break on 5.6, for example code that edits a conversation's system prompt, tools or earlier messages. Thinking is always on in Sonnet 5.6, and a new stop reason, `schema_enforcement_failed`, can appear with structured outputs or strict tool calls | [API release notes](https://platform.claude.com/docs/en/release-notes/overview) |

An SDK upgrade can now change the API version a script sends. Read the [migration guide](https://platform.claude.com/docs/en/api/migration-2026-10-21) before moving a pinned SDK to a new major.

---

## 9. The open-source ecosystem

Community projects around Claude Code grew faster than any release note. Stars were read through the GitHub API on December 10 and are rounded. Stars can be bought or inflated, so the usage column adds npm downloads for the 30 days to December 8, Homebrew installs on request over 30 days, or plugin installs, when the package clearly belongs to the repository. "n/m" means no matching package was measured.

| Project | What it does | Stars | Created | Usage |
|---|---|---|---|---|
| [Superpowers](https://github.com/obra/superpowers) | Skills framework and development methodology. "Anthropic verified" in [Claude's plugin directory](https://claude.com/plugins/superpowers) | 336k | Oct 2025 | 1,009,371 plugin installs |
| [ECC](https://github.com/affaan-m/ECC) | Harness of skills, memory and security rules | 321k | Jan 2026 | 68,935 npm |
| [Orca](https://github.com/stablyai/orca) | Runs a fleet of coding agents on your own subscription | 172k | Mar 2026 | n/m |
| [cc-switch](https://github.com/farion1231/cc-switch) | Desktop assistant to switch providers and settings | 160k | Aug 2025 | n/m |
| [Graphify](https://github.com/Graphify-Labs/graphify) | Turns a codebase into a queryable knowledge graph | 159k | Apr 2026 | n/m |
| [gstack](https://github.com/garrytan/gstack) | Review, QA and a destructive-command guard for agent-written code | 143k | Mar 2026 | n/m |
| [Caveman](https://github.com/JuliusBrussee/caveman) | Skill and local proxy for shorter answers and smaller tool output | 126k | Apr 2026 | 87,842 npm |
| [claude-mem](https://github.com/thedotmack/claude-mem) | Persistent context across sessions | 122k | Aug 2025 | 699,659 npm |
| [Paperclip](https://github.com/paperclipai/paperclip) | Manages teams of agents | 121k | Mar 2026 | 281,754 npm |
| [OmniRoute](https://github.com/cheaper-inference/OmniRoute) | One OpenAI-compatible endpoint across many providers | 93k | Feb 2026 | 299,501 npm |
| [RTK](https://github.com/rtk-ai/rtk) | CLI proxy that filters command output before the model reads it | 89k | Jan 2026 | 26,298 Homebrew |
| [ruflo](https://github.com/ruvnet/ruflo) (formerly claude-flow) | Multi-agent swarm orchestration | 84k | Jun 2025 | 286,411 npm |
| [Headroom](https://github.com/headroomlabs-ai/headroom) | Compresses tool outputs, logs and files before they reach the model | 82k | Jan 2026 | 128,241 npm |
| [CodeGraph](https://github.com/colbymchenry/codegraph) | Pre-indexed code graph that syncs on code changes | 80k | Jan 2026 | 840,905 npm |
| [awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) | Curated list of resources | 60k | Apr 2025 | n/m |
| [claude-code-router](https://github.com/musistudio/claude-code-router) | Routes agent requests across models | 39k | Feb 2025 | 181,945 npm |
| [SuperClaude](https://github.com/SuperClaude-Org/SuperClaude_Framework) | Commands, personas and methodologies on top of Claude Code | 24k | Jun 2025 | n/m |
| [ccusage](https://github.com/ccusage/ccusage) | Token and cost reports from local logs | 20k | May 2025 | 1,032,127 npm |
| [Claude Squad](https://github.com/smtg-ai/claude-squad) | Several terminal agents in separate sessions and worktrees | 9k | Mar 2025 | n/m |
| [ICM](https://github.com/rtk-ai/icm) | Permanent memory for agents, a single binary with MCP | 0.7k | Feb 2026 | n/m |

This is a selection, not a census. Eleven of the twenty were created in 2026. By usage the order changes: ccusage, CodeGraph and claude-mem lead npm downloads, and RTK leads Homebrew installs. For scale, `@anthropic-ai/claude-code` itself had 68,988,487 npm downloads over the same 30 days ([npm downloads API](https://api.npmjs.org/downloads/point/2026-11-09:2026-12-08/@anthropic-ai/claude-code)).

### Came first in the community, shipped later by Anthropic

The dates below show order only. No Anthropic page credits these projects, so they do not prove influence.

| Idea | Community project | Native feature |
|---|---|---|
| Parallel agents in isolated worktrees | Claude Squad (repository March 2025) | `--worktree` and `isolation: "worktree"`, 2.1.49 (February 19) |
| Memory across sessions | claude-mem (August 2025) | Auto-memory managed with `/memory`, 2.1.59 (npm, February 25 UTC) |
| Cost reports by model | ccusage (May 2025) | Per-model and cache-hit breakdown in `/cost` for subscribers, 2.1.92 (April 4) |
| Curated plugin collections | Superpowers (October 2025), awesome-claude-code (April 2025) | [Claude Marketplace](https://claude.com/changelog/claude-marketplace), more than 2,000 connectors and plugins (September 23) |
| Less tool output in context | RTK and Headroom (January 2026) | [Code Mode](https://claude.com/changelog/claude-code-code-mode), 2.1.323 (November 12): a different mechanism, the model writes a script that calls tools |
| Terse answers | Caveman (April 2026) | Not shipped. Anthropic's own verbosity prompt line was reverted on April 20 (see [the April quality regression](#the-april-quality-regression)) |

Version dates come from the [Claude Code changelog](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md); their publication times come from npm.

### Community tools carry their own advisories

Several of these projects published GitHub security advisories, read on December 10: [ruflo](https://github.com/ruvnet/ruflo/security/advisories) (13, two critical), [Paperclip](https://github.com/paperclipai/paperclip/security/advisories) (12, five critical), [RTK](https://github.com/rtk-ai/rtk/security/advisories) (3), [Headroom](https://github.com/headroomlabs-ai/headroom/security/advisories) (2), [Graphify](https://github.com/Graphify-Labs/graphify/security/advisories) (2 high) and [OmniRoute](https://github.com/cheaper-inference/OmniRoute/security/advisories) (1 critical). A tool installed to save tokens runs with the agent's permissions. Pin its version like any other dependency.

Anthropic added two controls in this area: plugin pinning to git commit SHAs in 2.1.14 (January 20), and [skill and plugin scanning for malicious content](https://claude.com/changelog/skill-and-plugin-security-scanning-beta) on Enterprise plans (August 6, beta, off by default). Anthropic calls the scan "one layer of protection".

---

## What to check in your own setup

| Check | Why | Where |
|---|---|---|
| Which model `/model` and `/status` report | The default Opus model changed three times in 2026: Opus 5 (v2.1.219), Opus 5.5 (v2.1.280), then Opus 5.6 (v2.1.354), except on Enterprise, where the default stays Opus 5.5 for now | [Pricing section](../ultimate-guide.md#pricing-model-rates-checked-november-23-2026) |
| Pinned model IDs in scripts, CI and agent frontmatter | Eight models were retired on Anthropic-operated platforms in 2026, and Opus 4.5 retires in January | [Deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) |
| Permission mode in shared settings | Interactive sessions start in auto mode when no mode is configured (v2.1.284), and `default` is now called Manual | [Release history](./claude-code-releases.md) |
| `blockWritesOutsideWorkingDirectories` and `denyInsteadOfPrompting` for unattended runs | The first keeps the file tools inside the project; the second turns a prompt that nobody will answer into a denial. Neither limits shell commands | [Milestones](#milestones) |
| Whether a project has `CLAUDE.md` or only `AGENTS.md` | Claude Code falls back to `AGENTS.md` when `CLAUDE.md` is absent, so an `AGENTS.md` in a cloned repository can become instructions | [changelog](https://claude.com/changelog/claude-code-reads-agents-md) |
| Data retention with the default Opus | Since v2.1.354 the default Opus requires data retention unless your organization is confirmed for zero data retention with it. `ANTHROPIC_DEFAULT_OPUS_MODEL` keeps Opus 5.5 | [Policy and data](#policy-and-data) |
| Sandbox access to SSH and cloud logins after 2.1.341 | Sandboxed commands no longer read them by default, which can break scripts that relied on it. Since 2.1.349, sandboxed shells on macOS and Linux run startup files in an empty folder, so project-only aliases and functions no longer load | [Claude Code changelog](https://code.claude.com/docs/en/changelog) |
| Strict rules kept in `MEMORY.md` | Since v2.1.348, auto memory's `MEMORY.md` is no longer presented to Claude as instructions to follow exactly. Strict rules belong in `CLAUDE.md` | [Release history](./claude-code-releases.md) |
| Claude Code version on every machine | 23 security advisories were published in 2026, and publication can trail the fix by months. Later fixes include the shell startup files fix in v2.1.309 and the MCP OAuth and sandbox-bypass fixes in v2.1.321 | [Security hardening](../security/security-hardening.md) |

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

Not covered: competitor pricing, enterprise case studies reported by aggregators, Anthropic's IPO and valuation figures, status-page incident counts (the history page loads them with JavaScript, so they could not be read), and legal events (the Pentagon designation and rulings, the authors' settlement, the music publishers' suits, the EU Digital Omnibus): the court coverage and government pages refused automated reads or did not show the claim. Star growth over 2026 is also left out, because it rests on archive snapshots taken between December 18, 2025 and January 7, 2026.
