# Resource evaluations

Ce dossier contient les évaluations de ressources externes (articles, vidéos, discussions) pour déterminer leur pertinence pour le Claude Code Ultimate Guide.

## Méthodologie

Chaque ressource est évaluée selon un système de scoring standardisé et challengée par un agent technique pour garantir l'objectivité.

### Grille de score (sur 5)

| Score | Signification | Action |
|-------|---------------|--------|
| 5 | **Critical** - Breakthrough, must integrate immediately | Intégrer sous 24h |
| 4 | **High Value** - New capability or major improvement | Intégrer sous 1 semaine |
| 3 | **Moderate** - Useful addition but not urgent | Intégrer si temps disponible |
| 2 | **Marginal** - Secondary info or niche use case | Ne pas intégrer (ou mention minimale) |
| 1 | **Low** - Redundant, incorrect, or off-topic | Rejeter |

### Process

1. **Analyse initiale**: Extraction des faits, vérification des sources
2. **Scoring**: Attribution d'un score avec justification
3. **Challenge**: Agent technical-writer remet en question le score
4. **Décision finale**: Intégration ou rejet avec traçabilité

### Nomenclature des fichiers

Format: `[topic-slug].md` (date supprimée pour stabilité des liens)

Exemple: `remotion-claude-code-video.md`

## Working documents

Les documents de travail bruts (prompts Perplexity, audits clients) restent dans `claudedocs/resource-evaluations/` (gitignored).

## Index des Évaluations

| Ressource | Score Initial | Score Final | Décision | Fichier |
|-----------|---------------|-------------|----------|---------|
| **Clay Map** (François Zaninotto, Marmelab, December 14, 2026) | 4/5 | **4/5** | Selective integration of two comprehension maps and a worked revalidation example. Experimental method with no measured team outcomes in the reviewed sources. | [clay-map.md](./clay-map.md) |
| **Construire une software factory** (Emmanuel Sciara, December 8, 2026) | 3/5 | **3/5** | Selective integration: work intake, effective authority, durable execution and independent merge evidence, with a two-request smoke test. Architecture talk without measured outcomes. | [sciara-software-factory.md](./sciara-software-factory.md) |
| **Prompt caching in parallel code review** (Roblox and Cloudflare, 2026) | 4/5 | **4/5** | Selective integration in multi-provider review and dynamic workflows. Separates documented cache boundaries from operator reports and provides a protocol to compare request compatibility, cost and review quality. | [parallel-review-prompt-caching.md](./parallel-review-prompt-caching.md) |
| **IndyDevDan: 512 GB Mac Studio** (December 7, 2026) | 3/5 | **3/5** | Caption-backed capacity and ownership case, proposed Mac host plus CUDA inference benchmark. No controlled task-success result, reproduced hardware performance or ROI advantage claimed. | [indydevdan-mac-studio-local-inference.md](./indydevdan-mac-studio-local-inference.md) |
| **Dragos: inference supply chain and canaries** (HD Moore, November 19, 2026) | 3/5 | **4/5** | Selective integration in data privacy, linked from the market snapshot. Technical challenge retained the detection method and strengthened scanner false-positive, ZDR-scope, and attribution limits. Documentation review only; no live experiment. | [dragos-ai-supply-chain-canaries.md](./dragos-ai-supply-chain-canaries.md) |
| **DevFest Toulouse 2026** (47 transcript-based analyses of 48 selected replays) | 3/5 | **3/5** | Selective operator cases, qualification boundaries, judge transformations and contract-first development. Analyses read, not all raw transcripts or videos; reported company results are not audited benchmarks. | [devfest-toulouse-2026.md](./devfest-toulouse-2026.md) |
| **A Visual Guide to Agent Harnesses** (Maarten Grootendorst, November 30, 2026) | 3/5 | **3/5** | Selective integration: secondary anatomy of Pi, OpenCode, Hermes and OpenClaw, no performance measurements; two mechanisms read in pinned code, nothing run: OpenClaw's pre-compaction memory flush is supported with conditions, the stated Hermes skill-review trigger does not match the code, and its default skill writes need no human approval | [grootendorst-visual-guide-agent-harnesses.md](./grootendorst-visual-guide-agent-harnesses.md) |
| **e2e** (e2e-inc/e2e, agentic end-to-end testing framework and `npx e2e mcp` server; issue #112) | 3/5 | **3/5** | Short entry under Browser automation in mcp-servers-ecosystem.md, documentation review only: replay covers `agent.act` steps verified by a later check (`assert`, `waitFor`, `extract` always call the model), Claude Code plugin ships skills without the MCP server, pre-1.0, telemetry on by default; suggestion is vendor-authored and star history could not be checked; nothing run | [e2e-agentic-testing-framework.md](./e2e-agentic-testing-framework.md) |
| **GenAI Days Nantes, compte rendu d’Emmanuel Sciara** (19 novembre 2026) | 3/5 | **3/5** | Intégration ciblée : évaluateurs spécialisés et calibration, champions et formation par rôle, procédures support explicites. Récit secondaire, sans replays ni comparaison de performance vérifiés. | [genai-days-nantes-sciara.md](./genai-days-nantes-sciara.md) |
| **git-ai** (line-level AI attribution in git notes, built from source at `5420ab9` and tested) | 4/5 | **4/5** | Integrated in ai-traceability.md §3.4 and new §3.5 "Provenance in git notes" plus a diagram in 12-enterprise-governance.md: note on `refs/notes/ai` held through amend, rebase and `git merge --squash` in a local test with the `mock_ai` preset; plain `notes.rewriteRef` covers amend and rebase but not squash; forge merge-button rewrites, cherry-pick and pushing git-ai notes not tested; unsourced "AI Code Halflife 3.33 years" withdrawn | [git-ai-provenance-notes.md](./git-ai-provenance-notes.md) |
| **Local review surfaces for agent-written changes** (diffo, glassbox, hunk, drift, ai-pr-review, guidedreview) | 4/5, 3/5, 3/5, 3/5, 2/5, 2/5 | **4/5, 3/5, 3/5, 3/5, 2/5, 2/5** | Integrated as a comparison table in multi-provider-code-review.md (Interactive companions vs. CI) and a diagram in 06-development-workflows.md: none of the five read in code puts the agent's explanation in a column beside the diff, only diffo types reviewer feedback, at the versions read only drift was found to read and write GitLab discussions; security caveat on ai-pr-review running Codex with network access on pull request code; read statically, nothing run | [agent-review-surfaces.md](./agent-review-surfaces.md) |
| **Agent provenance traces** (Agent Trace specification, `Dillonsmart/docket`, `wasabeef/AgentNote`) | 3/5, 3/5, 2/5 | **3/5, 3/5, 2/5** | Used in ai-traceability.md §3.5 "Provenance in git notes" (read, not run): Agent Trace record shape and range content hash as reference format (RFC 0.1.0, canonical `cursor/agent-trace` not found on 2026-11-08, `superhq-dev` copy read), docket as reviewer-facing design (per-hunk intent and evidence density), AgentNote as a caution (unredacted transcripts pushed; per code and documentation, notes keyed to a SHA are orphaned after rewrites, not tested). Distinct from the Siddhant `agent-trace` recorder | [agent-provenance-traces.md](./agent-provenance-traces.md) |
| **Three talks on reviewing agent-written changes** (Geoffrey Litt, Sachin Gupta, Ryan Lopopolo) | 4/5, 3/5, 3/5 | **4/5, 3/5, 3/5** | Kept for the planned workflow page on reviewable agent changes, not integrated yet: Litt's explainer document and author-side quiz gate, Gupta's "why, not what" description criterion and the limits of trailer-based attribution, Lopopolo's permission for the agent to defer or push back on feedback; Faros AI figures cited by Gupta are second-hand and kept out | [reviewable-agent-changes-talks.md](./reviewable-agent-changes-talks.md) |
| **Resisting Cognitive Surrender** (knlb.dev essay, November 2026) | 3/5 | **3/5** | Integrated as a short passage in learning-with-ai.md (third review mode): definition, "yes, continue" warning sign, comprehension tactics including a pull request view with the agent's running commentary; Kaufman et al. (arXiv, n=86) as a caution that explanations of generated assertions gave no overall benefit; Kerr and Jain talks as two framings of review; new "Approve only what you can explain" diagram | [knlb-cognitive-surrender.md](./knlb-cognitive-surrender.md) |
| **Sparks of Weight-Space Programming** (MIT CSAIL blog, `gpt-6-astra` edits Qwen3.5-0.8B) | 3/5 | **3/5** | Integrated as a case study in ai-ecosystem.md §13 (autoresearch): the MATH-500 gain coincides with loop repair (93% of base answers truncated), the prompt named repetition, one run per budget, negative Gemma control; third-party checkpoint re-run confirmed, no published comparison with the base model at the model card's settings | [weight-space-programming.md](./weight-space-programming.md) |
| **prismantis** (NahumLitvin, Claude Code terminal rendering mod) | 4/5 | **4/5** | Integrated: third-party-tools.md "Terminal rendering (mods)" and persona row; `diagramHints` cost stated as the README's figure (about 630 tokens per prompt, not measured); validator check on v0.38.2; main-guide cross-reference pending (em-dash hook) | [prismantis-terminal-rendering-mod.md](./prismantis-terminal-rendering-mod.md) |
| **Agent-native Git forges** (Entire forge, Cursor Origin, Cloudflare Artifacts, Anthropic Scion) | 4/5 | **4/5** | Landscape section in third-party tools; all Entire CLI passages corrected against the CLI reference (no SOC 2 attestation found, nonexistent commands removed, refs storage) | [agent-native-git-forges.md](./agent-native-git-forges.md) |
| **AI design pattern crosswalks** (kage-ai, agentpatterns.ai, aicodingpatterns, roanbrasil, GO4, four arXiv papers) | 3/5 | **3/5** | Cited as sources of `guide/core/ai-design-patterns.md`: consensus and divergent rows kept apart, every Claude Code pairing no source states is labeled as the guide's mapping; snippet-only papers provisional; leak-derived repositories excluded | [ai-design-pattern-crosswalks.md](./ai-design-pattern-crosswalks.md) |
| **Agent Harness Engineering Patterns** (ashishpatel26, 192 patterns) | 3/5 | **3/5** | Inspiration and cited reference for `guide/core/ai-design-patterns.md`; no license, so no text or diagram reused; its fixes appendix informs the anti-patterns | [agent-harness-engineering-patterns-ahep.md](./agent-harness-engineering-patterns-ahep.md) |
| **Bruno Boucard: frugal agent harnesses** (2026-10-23) | 3/5 | **3/5** | Selective bilingual integration: cached-input/output cost example, prefix-safe working state and proportional artifacts; no measured gain from removing controls | [boucard-frugal-agent-harnesses.md](./boucard-frugal-agent-harnesses.md) |
| **Grill me** (Cherny gatekeeper, official interview-first spec, Pocock `grill-me`) | 4/5 | **4/5** | Integrated in `guide/workflows/spec-first.md`: three patterns compared, failure modes and opt-out, no controlled study; Cherny thread date corrected to Jan 2026 | [grill-me-interview-patterns.md](./grill-me-interview-patterns.md) |
| **Desktop agent workspaces** (Conductor, Vibe Kanban, Emdash, Superset, Escouade, Opcode, Orca) | Emdash/Superset/Escouade/Orca: 3; Opcode: 2 | **Emdash/Superset/Escouade/Orca: 3; Opcode: 2** | Refresh existing profiles; keep Opcode evaluation-only; add Orca documentation review with Codex continuity and permission limits (3/5). Escouade 1.8.8 local trial: dependency scheduling, restart/resume and test-gated merges verified; parser, file-summary and installation limits recorded, without a productivity ranking | [agent-workspace-cockpits.md](./agent-workspace-cockpits.md) |
| **Lexigraph** (bilingual AI lexicon and concept comparisons) | 3/5 | **3/5** | Selective adaptation: six concept distinctions and original comprehension exercises; CC BY 4.0 attribution, export gaps and answer-position bias documented | [lexigraph-ai-lexicon.md](./lexigraph-ai-lexicon.md) |
| **Lopopolo: Harness Engineering anthology** | 4/5 | **4/5** | Selective integration: truth ownership, local quality bar, MLD telemetry, curated publication, worker epochs and four clocks; no executed playbook or local gain claimed | [lopopolo-harness-engineering.md](./lopopolo-harness-engineering.md) |
| **Honkonen: architect-engineer protocol** | 4/5 | **4/5** | Integrate into existing dual-instance workflow and handoff templates; remove unsupported cost/quality guarantees; custom eng tooling is not a Claude Code feature | [honkonen-architect-engineer.md](./honkonen-architect-engineer.md) |
| **WikiSkill** (persistent knowledge for skill evolution) | 4/5 | **4/5** | Selective integration: retain rejected proposals, separate learning from execution, evaluate model transfer; benchmark evidence does not establish native skill routing or production gains | [wikiskill-persistent-skill-evolution.md](./wikiskill-persistent-skill-evolution.md) |
| **Grob** (Rust LLM proxy, DLP and budgets) | 3/5 | **3/5** | Technical reference and bounded pilot only: two sanitizer gaps reproduced; fan-out HIT, judge and accounting limits; no production-security endorsement | [grob-llm-proxy.md](./grob-llm-proxy.md) |
| **Mistral Large 4** (October 6 public preview) | 3/5 | **3/5** | Selective integration: API pricing, benchmark evidence, procurement, and future weight-deployment limits; parameters clarified, context and planned release dates differ across sources | [mistral-large-4.md](./mistral-large-4.md) |
| **shunt** (spotify/portal-ai-plugins, hook-enforced delegation to a cheaper model) | 3/5 | **3/5** | Integrated as a pattern: context-engineering-tools.md §3 and the cost levers table; 90% figure scoped to Claude's context on 3 private scenarios; Portal-only; `~` path bypass and PDF blocking confirmed live | [spotify-portal-shunt.md](./spotify-portal-shunt.md) |
| **logseq-wiki** (ystreibel/logseq-wiki, LLM Wiki port of obsidian-wiki) | 2/5 | **2/5** | Case study only: memory-systems.md §7.1 (ingestion-time poisoning of a single-user wiki: headless `--dangerously-skip-permissions` over third-party transcripts, opt-in staging not on that path); 5 stars, single author | [logseq-wiki-llm-wiki-port.md](./logseq-wiki-llm-wiki-port.md) |
| **Brownfield Agentic Engineering** (Addy Osmani, Sep 2026) | 4/5 | **4/5** | Integrated: zones, independent characterization tests, migration completeness, parallelize last | [osmani-brownfield-agentic-engineering.md](./osmani-brownfield-agentic-engineering.md) |
| **Rewriting Bun in Rust** (Jarred Sumner, Jul 2026) | 4/5 | **4/5** | Integrated as a Claude Code migration case study in guide section 9.21 | [bun-rust-rewrite-claude-code.md](./bun-rust-rewrite-claude-code.md) |
| **From SDLC to ADLC** (Rakesh Gohel, LinkedIn, Sep 2026) | 2/5 | **2/5** | Not integrated: restates the Anthropic playbook; two fixes made from the primary source | [gohel-sdlc-to-adlc-post.md](./gohel-sdlc-to-adlc-post.md) |
| **Harness corpus supplement** (3 papers, 3 talks) | 3-4/5 | **3-4/5** | Selective additions: review constraints, memory migration, explanations, logs, tool recovery and review metrics | [harness-corpus-supplement-2026.md](./harness-corpus-supplement-2026.md) |
| **Learn Harness Engineering** | 3/5 | **3/5** | Teaching cases with reproduced failure controls; no production scaffold endorsement | [learn-harness-engineering-2026.md](./learn-harness-engineering-2026.md) |
| **AutoHarness** | 3/5 | **3/5** | Skill maintenance case with targeted counterexamples; no live benefit measurement | [autoharness-2026.md](./autoharness-2026.md) |
| **AI Agents Push Humans Out of the Loop** | 4/5 | **4/5** | Position paper informs supervision exercises; no local human outcomes claimed | [human-oversight-agents-2608-23642.md](./human-oversight-agents-2608-23642.md) |
| **Liu and Han: What Does a Harness Buy?** (arXiv v2) | 3/5 | **3/5** | Selective integration: one scoped Opus 5.5 harness comparison; no ranking and no conclusion about user configuration | [liu-han-what-does-a-harness-buy.md](./liu-han-what-does-a-harness-buy.md) |
| **Marmelab and harness evaluation evidence** | 4/5 | **4/5** | Selective integration: tested controls, reviewer ablations, evaluation limits and context-file corrections | [harness-evidence-marmelab-2026.md](./harness-evidence-marmelab-2026.md) |
| **Jev / TypeSafe AI** (typed decisions) | 3/5 | **3/5** | Work in progress: API evidence, independent reports and experiment criteria; no production recommendation | [jev-typesafe-system-one.md](./jev-typesafe-system-one.md) |
| **DarkMoon and Strix** (agentic pentesting) | 3/5 | **3/5** | Documented comparison and evidence requirements; no performance ranking or production endorsement | [darkmoon-strix-agentic-pentesting.md](./darkmoon-strix-agentic-pentesting.md) |
| **Databricks: Managing AI Coding Costs at Scale** | 4/5 | **4/5** | ✅ Intégration sélective: routage à trois niveaux, budgets progressifs, cache et clarification meta-harness; chiffres internes non généralisés | [databricks-managing-ai-coding-costs-scale.md](./databricks-managing-ai-coding-costs-scale.md) |
| **MLTUT + Awesome Claude Code learning corpus** | 4/5 | **4/5** | ✅ Lacunes ciblées, parcours et actifs de distribution intégrés | [mltut-learning-resources-comparative-audit.md](./mltut-learning-resources-comparative-audit.md) |
| **Claude Code current product surface** | - | **5/5** | ✅ Intégré depuis la documentation officielle du 31 août 2026 | [claude-code-current-surface-2026-08.md](./claude-code-current-surface-2026-08.md) |
| **Best-of-N and verification evidence** | - | **4/5** | ✅ Intégré avec protocole, skill et proof log | [best-of-n-verification-evidence.md](./best-of-n-verification-evidence.md) |
| **Anthropic Releases** (Jan 16-23, 2026) | - | - | ✅ Suivi régulier | [anthropic-releases-jan16-23-2026.md](./anthropic-releases-jan16-23-2026.md) |
| **ColdMemory v0.7.2** | 3/5 | **3/5** | Selective mention: tagged read defaults, decision ledger and provider/privacy boundaries; source review only | [coldmemory-tagged-source.md](./coldmemory-tagged-source.md) |
| **Caliber** (rely-ai-org/caliber) | 3/5 | 3/5 | ✅ Intégré: Configuration Quality | [caliber-config-quality-tool.md](./caliber-config-quality-tool.md) |
| **AST-grep** (Flavien Métivier) | 3/5 | **4/5** | ✅ Intégrer workflow | [astgrep-flavien-metivier.md](./astgrep-flavien-metivier.md) |
| **MCP Apps** (SEP-1865) | 3/5 | **4/5** | ✅ Intégré (architecture + guide) | [mcp-apps-announcement.md](./mcp-apps-announcement.md) |
| **Boris Cherny** (Cowork Video) | 4/5 | **4/5** | ✅ Intégré (mental models) | [boris-cowork-video-eval.md](./boris-cowork-video-eval.md) |
| **Clawdbot** (Twitter Analysis) | 2/5 | **2/5** | ⚠️ Watch only | [clawdbot-twitter-analysis.md](./clawdbot-twitter-analysis.md) |
| **GSD** (Getting Shit Done) | 4/5 | **4/5** | ✅ Intégré (workflow) | [gsd-evaluation.md](./gsd-evaluation.md) |
| **Nick Jensen Plugins** | 3/5 | **3/5** | ✅ Mention | [nick-jensen-plugins.md](./nick-jensen-plugins.md) |
| **Prompt Repetition Paper** | 3/5 | **4/5** | ✅ Intégrer best practices | [prompt-repetition-paper.md](./prompt-repetition-paper.md) |
| **Remotion + Claude Code** (Video Production) | 2/5 | **3/5** | ✅ Mention minimale | [remotion-claude-code-video.md](./remotion-claude-code-video.md) |
| **SE-Cove Plugin** | 2/5 | **2/5** | ⚠️ Watch only | [se-cove-plugin.md](./se-cove-plugin.md) |
| **Self-Improve Skill** | 3/5 | **3/5** | ✅ Template ajouté | [self-improve-skill.md](./self-improve-skill.md) |
| **Steinberger** (Inference Speed) | 3/5 | **3/5** | ✅ Intégré (minimal) | [steinberger-inference-speed.md](./steinberger-inference-speed.md) |
| **UML & OOP Diagrams** | 3/5 | **3/5** | ✅ Mention | [uml-oop-diagrams.md](./uml-oop-diagrams.md) |
| **Vibe Coding Level 2** (Rusitschka) | 4/5 | **4/5** | ✅ Intégré (workflows) | [vibe-coding-rusitschka.md](./vibe-coding-rusitschka.md) |
| **Peter Wooldridge** (Productivity Stack) | 2/5 | **3/5** | ✅ Practitioner Insights | [wooldridge-productivity-stack.md](./wooldridge-productivity-stack.md) |
| **System Prompts** (Official vs Community) | 4/5 | **2/5** | ⚠️ Watch only (official sources exist) | [system-prompts-official-vs-community.md](./system-prompts-official-vs-community.md) |
| **Worktrunk** | 4/5 | **4/5** | ✅ Intégré (workflow) | [worktrunk-evaluation.md](./worktrunk-evaluation.md) |
| **Pat Cullen** (Multi-Agent PR Review) | 5/5 | **5/5** | ✅ Intégré (review-pr, code-reviewer, guide) | [017-pat-cullen-final-review.md](./017-pat-cullen-final-review.md) |
| **airgap v0.3.2** | 3/5 | **3/5** | Selective cloud-section entry: setup/data-flow boundaries and heuristic limits; static review only | [airgap-tagged-source.md](./airgap-tagged-source.md) |
| **Docker Sandboxes** (Isolation Landscape) | 4/5 | **4/5** | ✅ Intégré (guide + notice) | [docker-sandboxes-isolation.md](./docker-sandboxes-isolation.md) |
| **dclaude** (Dockerized Claude Code) | 2/5 | **2/5** | ⚠️ Footnote (sandbox-isolation.md) | [dclaude-docker-wrapper.md](./dclaude-docker-wrapper.md) |
| **10 Tips from Inside the Claude Code Team** (paddo.dev) | 4/5 | **4/5** | ✅ Intégré (4 sections) | [paddo-team-tips-eval.md](./paddo-team-tips-eval.md) |
| **Sankalp's Claude Code 2.0 Experience** | 2/5 | **2/5** | ⚠️ Watch only (85% overlap, probable errors) | [sankalp-claude-code-experience.md](./sankalp-claude-code-experience.md) |
| **Kajan Siva** (/insights command) | 2/5 | **2/5** | ❌ Do not integrate (no technical content) | [kajan-siva-insights-command.md](./kajan-siva-insights-command.md) |
| **Zolkos** (/insights deep dive) | 4/5 | **4/5** | ✅ Integrate (architecture + facets) | [zolkos-insights-deep-dive.md](./zolkos-insights-deep-dive.md) |
| **Grenier** (Agent/Skill Quality) | 3/5 | **3/5** | ✅ Intégrer partiellement | [grenier-agent-skill-quality.md](./grenier-agent-skill-quality.md) |
| **Awesome Claude Skills** (BehiSecc) | 3/5 | **3/5** | ✅ Mention spécialisée | [awesome-claude-skills-github.md](./awesome-claude-skills-github.md) |
| **Wasp Fullstack Essentials** (Vinny @ Wasp) | 3/5 | **3/5** | ✅ Intégrer concepts framework-agnostiques | [wasp-fullstack-essentials-eval.md](./wasp-fullstack-essentials-eval.md) |
| **Master Claude Code Infographic** (Rakesh Gohel / Aakash Gupta) | 2/5 | **2/5** | ❌ Ne pas intégrer (surface-level, erreur Cursor) | [rakesh-gohel-aakash-gupta-master-claude-code.md](./rakesh-gohel-aakash-gupta-master-claude-code.md) |
| **Snyk ToxicSkills** (Supply Chain Audit) | 4/5 | **4/5** | ✅ Intégré (security-hardening.md §1.1, §1.2, §1.5) | [snyk-toxicskills-evaluation.md](./snyk-toxicskills-evaluation.md) |
| **System Prompts Opus 4.6** (Official Update) | 2/5 | **2/5** | ⚠️ Watch only (2nd eval, same URL, already covered) | [system-prompts-opus-4-6-update.md](./system-prompts-opus-4-6-update.md) |
| **Straude** (Social usage tracker) | 3/5 | **3/5** | ✅ Intégré (third-party-tools.md, analyse sécurité) | [straude-evaluation.md](./straude-evaluation.md) |
| **qmd Token Savings** (Simone Ruggiero, Medium) | 2/5 | **2/5** | ❌ Ne pas intégrer (redundant avec grepai, claims non vérifiables) | [2026-02-14-simone-ruggiero-qmd-token-savings-medium.md](./2026-02-14-simone-ruggiero-qmd-token-savings-medium.md) |
| **Rippletide** (AI Reliability Platform) | 2/5 | **2/5** | ⚠️ Watch only (MCP server tiers, claims non vérifiables, pas de traction) | [072-rippletide-ai-reliability-platform.md](./072-rippletide-ai-reliability-platform.md) |
| **Community Signals & Benchmark** (March 2026 synthesis) | 4/5 | **3/5** | ✅ No integration (all gaps already covered; 2 factual errors detected) | [community-signals-benchmark-march-2026.md](./community-signals-benchmark-march-2026.md) |
| **context-evaluator** (PackmindHub/context-evaluator) | 4/5 | **4/5** | ✅ Integrated: third-party-tools.md + 2 patterns in skill-design-patterns.md | [context-evaluator-evaluation.md](./context-evaluator-evaluation.md) |
| **liza-mas CLI Tools** (scip-search, mdtoc, functional-clusters, stacklit-cli) | 1-2/5 | **2-3/5** | Reassessed 2026-10-13: mdtoc and stacklit-cli 3/5, guide examples eligible but pending comparison; scip-search and functional-clusters 2/5 | [liza-mas-token-saving-cli-tools.md](./liza-mas-token-saving-cli-tools.md) |
| **Semble** (MinishLab/semble) | 3/5 | **3/5** | ✅ Integrated: mcp-servers-ecosystem.md Code Search section | [semble-code-search.md](./semble-code-search.md) |
| **MDMA** (MobileReality/mdma) | 3/5 | **3/5** | ✅ Integrated: ai-ecosystem.md Section 7.1 (generative UI) | [mdma-evaluation.md](./mdma-evaluation.md) |
| **BMAD-METHOD** (bmad-code-org) | 4/5 | **4/5** | ✅ Integrated: spec-first.md (multi-role planning) | [bmad-method-spec-driven-agents.md](./bmad-method-spec-driven-agents.md) |
| **OpenHands** (All Hands AI) | 4/5 | **4/5** | ✅ Integrated: agentic-tools.md §2.4 | [openhands-autonomous-agent.md](./openhands-autonomous-agent.md) |
| **Kajan Siva** (Mini Claude Code build tutorial) | 2/5 | **2/5** | ❌ Do not integrate (redundant with architecture.md, French-only content; Thorsten Ball added instead in learning-with-ai.md) | [kajan-siva-mini-claude-code.md](./kajan-siva-mini-claude-code.md) |
| **Spec-Kitty** (Priivacy-ai) | 3/5 | **3/5** | ✅ Mention: spec-first.md (worktree isolation) | [spec-kitty-worktree-isolation.md](./spec-kitty-worktree-isolation.md) |
| **Agent Orchestrator** (OrchestratorInc, previously AgentWrapper/ComposioHQ) | 3/5 | **3/5** | Codex trial, October 27: PR tracking and CI notification verified; review correction required a manual wake-up; 5 local tests pass, remote CI billing-blocked | [agent-orchestrator-composio.md](./agent-orchestrator-composio.md) |
| **Liza** (framework MAS, liza-mas/liza) | 3/5 | **3/5** | ✅ Mention: spec-first.md (OSS governance reference architecture) | [liza-mas-framework.md](./liza-mas-framework.md) |
| **IA-QA CLI** (@ia-qa/cli, Jean-Christophe Jamet) | 3/5 | **2/5** | ⚠️ Watch only (thin client, tous les inputs partent sur un serveur tiers ; heuristiques mesurées à -35% sur du code) | [ia-qa-cli-llm-testing.md](./ia-qa-cli-llm-testing.md) |
| **Fusion** (Runfusion/Fusion, MIT) | 4/5 | **4/5** | ✅ Case study only, not a recommended tool (double-checkout anti-cheat pattern + agentic velocity without architecture ; bus factor 1, 94% of commits by one person) | [fusion-multi-agent-orchestrator.md](./fusion-multi-agent-orchestrator.md) |
| **ORF** (Open Reasoning Format, Guillaume Laforge) | 3/5 | **2/5** | ✅ Integrated in the file-based playbook track (memory-systems.md §3.7) after an adversarial challenge pass; novelty corrected (progressive disclosure already covered by claude-mem §3.1 and Auto Memory §2.2-2.3), ReasoningBank arXiv 2509.25140 anchor kept | [orf-open-reasoning-format.md](./orf-open-reasoning-format.md) |
| **DiffMem** (Growth Kinetics, git-native memory) | 3/5 | **3/5** | ✅ Case study only (memory-systems.md §3.7, LLM-agentic git-shell retrieval + teaching point "match retrieval to query shape" ; bus factor 1, no LICENSE, retrieval untested) | [diffmem-git-native-memory.md](./diffmem-git-native-memory.md) |
| **Executor** (UsefulSoftwareCo/executor, integration governance layer) | 3/5 | **3/5** | ✅ Cross-reference only: enterprise-governance.md §3.5 (productized form of the manual MCP registry pattern); watch-list, bus factor 1, cadence down 76% since April | [executor-integration-governance-layer.md](./executor-integration-governance-layer.md) |
| **agentOS** (Rivet, in-process agent VM) | 4/5 | **4/5** | ✅ Integrated: sandbox-isolation.md §5 (in-process counter-example to the four cloud sandbox vendors); watch-list, bus factor 1, vendor-only benchmarks | [agentos-in-process-agent-vm.md](./agentos-in-process-agent-vm.md) |
| **Rippletide** ("The Harness is the Agent") | 2/5 | **2/5** | ❌ Reject, no new content vs. agent-harness.md, third Rippletide submission | [084-rippletide-harness-is-the-agent.md](./084-rippletide-harness-is-the-agent.md) |
| **just-bash** (vercel-labs, simulated bash for agents) | 4/5 | **4/5** | ✅ Integrated: sandbox-isolation.md §5 ("simulate, don't isolate" counterpart to agentOS); bus factor 1 (84.7%), no LICENSE file despite Apache-2.0 claim | [just-bash-simulated-shell.md](./just-bash-simulated-shell.md) |
| **Multi-Project Agent Network** (M. Grenier, CTO Easystrat) | 3/5 | **3/5** | ✅ Partial: 2 patterns into agent-teams.md §Advanced (steering rule, single-writer); novelty claim rejected (contradicted by agent-teams mailbox, Gas Town, Hermes GEPA). ⚠️ Author is NOT the same person as `grenier-agent-skill-quality.md` | [grenier-multi-project-agent-network.md](./grenier-multi-project-agent-network.md) |
| **Supermemory** (supermemoryai/supermemory, memory API + context engine) | 3/5 | **3/5** | ✅ Integrated: memory-systems.md §3.8/§3.9 (entry), §4.7 (team-gap evidence), §9 (95%/85.4% benchmark inconsistency); paid Claude Code plugin ($19/mo min.) vs free generic MCP | [supermemory-memory-context-engine.md](./supermemory-memory-context-engine.md) |
| **Pavan Belagatti 2026 corpus** (62 YouTube transcripts) | 3/5 | **3/5** | ✅ Selective integration: execution versus governance, software-factory operating model, evidence boundaries; Port tutorials not treated as independent validation | [pavan-belagatti-agentic-engineering-2026.md](./pavan-belagatti-agentic-engineering-2026.md) |
| **Switch** (Flint AI / SandboxAQ, agent-human chat bridge) | 3/5 | **3/5** | ✅ Known Gaps line only: third-party-tools.md (cross-platform agent-human chat bridge with governance, no comparable peer found); watch-list, pre-1.0 (0.21.0), 252 stars/6 weeks, bus factor close to 1 (80%) | [switch-agent-human-chat-bridge.md](./switch-agent-human-chat-bridge.md) |
| **Multica** (multica-ai/multica) | 3/5 | **3/5** | ✅ Integrated as an adjacent control plane with deployment, data, permission, Git, licence, and runtime-evidence boundaries | [2026-09-05-multica.md](./2026-09-05-multica.md) |

## Watch list

Ressources surveillées mais pas encore intégrées : [watch-list.md](./watch-list.md)

---

**Last updated**: 2026-12-10 (223 Markdown files on disk, 100 index rows above; the disk/index gap remains a separate maintenance backlog)
