# DevFest Toulouse 2026: selected engineering accounts

**Reviewed:** December 7, 2026, with a coverage follow-up on December 8  
**Initial score:** 3/5  
**Decision:** selective integration of operator examples and bounded test designs.

## Sources and coverage

The [2026 edition](https://devfesttoulouse.fr/fr/editions/2026) lists 54 sessions. The research selected 48 public replays. The December 7 editorial pass read 47 full-transcript analyses and the research synthesis. A December 8 follow-up read the remaining analysis: the corpus now contains 47 YouTube-caption transcripts and one local speech-recognition transcript. The model input covered all deduplicated captions in those transcripts. Neither pass watched the full videos or independently audited the speakers' systems. Automatic transcription, interpretation errors and missing visual demonstrations limit that evidence.

[Highway to DMX](https://www.youtube.com/watch?v=kXLqOMjnpSo) exposed no recoverable YouTube subtitles. Its later local speech-recognition transcript completes the 48-analysis corpus. The account describes human intervention on memory concurrency; its code and test counts remain speaker-reported. It does not justify a separate embedded-development chapter or a claim that tests make a probabilistic model deterministic. The private analysis archive is not offered as reader-accessible evidence; the public replay links below locate the relevant accounts.

## What the selected sources add

| Source | Selective contribution | Boundary |
|---|---|---|
| [Botify, 16:00](https://www.youtube.com/watch?v=uVtN2tqgsJI&t=960s) | Developers moved from the first cloud issue-to-PR interface to local agents and worktrees; first review and transverse maintenance remain useful in the account | Reported adoption and results, not audited metrics or a closed-platform comparison |
| [Clever Cloud, 31:50](https://www.youtube.com/watch?v=7_6qo7-_U0A&t=1910s) | Specifications, protected tests and failure simulation | Per-commit checks differ from release pentests; commit shares do not measure quality |
| [OpenAirlines, 10:00](https://www.youtube.com/watch?v=5AeOcSAxei8&t=600s) | Delivered translator, equivalence checks and controlled migration | The more autonomous factory is still a direction; speed is compared with an initial estimate |
| [GroupBees, 38:45](https://www.youtube.com/watch?v=RQsfTMRm_M8&t=2325s) | Project distribution and versioning, with behavioral evaluations not yet integrated | The demonstration changes context sources and hooks too, so skill effects are not isolated |
| [Corbière, 09:00](https://www.youtube.com/watch?v=QMrHYrLu0pc&t=540s) | Sensitivity to order and format suggests local judge transformations to test | Fictional personnel profiles, not a model ranking or code-review evaluation |
| [Adiu, 35:00](https://www.youtube.com/watch?v=1_ntTTUhkas&t=2100s) | Initial failures followed by successes after a harness change | Factors are not experimentally isolated |
| [MCP authorization, 27:01](https://www.youtube.com/watch?v=fVKHVwjy6vE&t=1621s) | Tool-list filtering and call-time authorization have different purposes | The demonstrated identity configuration is not the protocol's only supported flow |
| [MSW/Orval, 33:01](https://www.youtube.com/watch?v=PrFWVe5DaDg&t=1981s) and [Bajon, 11:00](https://www.youtube.com/watch?v=rDIs3s8OR8Q&t=660s) | Contract-generated artifacts, simulations and deterministic transformations | Mock success is not provider verification; a custom generator is not the default recommendation |
| [Puccetti, 13:00](https://www.youtube.com/watch?v=XdAPTyHhyUs&t=780s) and [Dobigny, 26:00](https://www.youtube.com/watch?v=me4jxUPyugU&t=1560s) | Accessible names, state feedback and rendered user-path checks | Study protocols differ; no universal gain or automatic accessibility certification follows |

## Corrections and exclusions before reuse

Do not describe 50 rejected generations out of 117 as a majority. Do not turn prompt instructions into a guarantee of reliability, thirteen internal Obeo deliverables into a universal regulatory checklist, or uncertain captioned model names into executable recommendations. Avoid importing hardware budgets, benchmark ratios or product commands from phonetic transcripts alone.

Claude Code's [skills reference](https://code.claude.com/docs/en/skills) documents native Agent Skills support; Pollen is not a prerequisite for that support. The [hooks reference](https://code.claude.com/docs/en/hooks#matcher-patterns) defines tool matching, while [sandboxing](https://code.claude.com/docs/en/sandboxing) has its own execution scope. The [MCP HTTP authorization specification](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization) distinguishes credentials and client-registration mechanisms. These primary references support targeted corrections, not validation of every conference claim.

## Integration and checks

Integrated into the factory map, agent evaluation, TDD, design-to-code, English/French full-guide skill and MCP passages, and a contract-first workflow. The learning-path skill module links the distribution case. The SQL metrics example collects data without executing generated queries.

The contract-first teaching example exercises a restricted local generator and simulated responses. It is not an Orval/MSW runtime test or a provider integration. No company system, production access policy or conference benchmark was reproduced.

## Score rationale

3/5: useful field examples and negative outcomes, with most underlying mechanisms already covered in the guide. The corpus warrants selective additions rather than 47 new sections, a new product ranking or adoption of a particular factory. Technical challenge confirmed the 3/5 selective-integration score and reran the local example successfully (eight checks). It identified a stale design-to-code link and residual outcome figure, and a displaced French lifecycle anchor; all three were corrected. The review did not reproduce company systems or establish provider integration.
