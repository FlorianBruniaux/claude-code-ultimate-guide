# Dragos: inference supply chain and canary monitoring

Reviewed December 8, 2026. Initial score: **3/5**. Technical challenge recommended **4/5**, retained as the final score for an operational detection method missing from the guide. Selective integration, documentation review only. No live canary or provider experiment was run.

## Sources and evidence boundary

- HD Moore, Dragos, [Three breaches, endless leaks: Your AI supply chain needs canaries](https://www.dragos.com/blog/ai-supply-chain-security-canary-tokens), November 19, 2026. Primary research account, with selected traces rather than a complete public dataset.
- Anthropic, [Other LLM gateways](https://code.claude.com/docs/en/llm-gateway), checked December 8, 2026. Confirms the Claude Code gateway use case and states that Anthropic does not endorse or audit third-party gateway products.
- OpenRouter, [Zero Data Retention](https://openrouter.ai/docs/guides/features/zdr), checked December 8, 2026. Documents routing scope, Safety Retention choices, and exceptions. This describes the vendor's controls, not an independent verification of their enforcement.
- Thinkst, [Alert Annotation: Semgrep Secrets](https://help.canary.tools/hc/en-gb/articles/36368612692637-Alert-Annotation-Semgrep-Secrets), checked December 8, 2026. Documents automated validation of Slack Canarytokens as a cause of alerts that can resemble an attack.

The incident summary is attributed in the [privacy guide](../../guide/security/data-privacy.md#inference-intermediaries-and-canary-monitoring). The report supports investigating downstream use of submitted bait. Anonymous provider identities and unavailable underlying records limit independent attribution and reproduction. Its route diagram ending at Anthropic identifies a path, not a compromised Anthropic service. No market-wide breach rate is inferred.

## Technical challenge and editorial decision

| Question | Decision |
|---|---|
| Does any alert prove malicious access? | No. URL fetches and credential checks need correlation with expected agent actions, previews, and scanners. Thinkst provides a concrete scanner counterexample. |
| Does a ZDR flag secure the entire route? | Assess the policy, endpoint, recipients, and exceptions. Retention commitments do not protect against a live compromise. Do not copy the article's blanket claim that a privacy flag binds only the first hop. |
| Is this a new Claude Code security feature? | No. It is an external monitoring method relevant to deployments using intermediaries. The proposed synthetic procedure has not been executed here. |
| Why raise the score from 3 to 4? | The technical-writer challenge identified a useful gap between inspecting outbound requests and detecting subsequent use. The score reflects documentary value, not reproduced findings or a security endorsement. |

Keep the practical procedure limited to synthetic context, unique bait, private request mapping, a separate alert-delivery control, and investigation of unexpected interactions. A silent token cannot establish absence of copying or retention. Normal production credentials are unsuitable bait.

Exclude hardware pricing, absolute self-hosting privacy claims, speculative theft of other customers' data, and attribution based on geography or a route diagram.

## Placement

The canonical subsection follows reversible tokenization in [data privacy](../../guide/security/data-privacy.md#inference-intermediaries-and-canary-monitoring). The [market snapshot](../../guide/ops/llm-market-snapshot.md#6-where-the-data-goes) links to it after the provider table, without implying that one named router caused the reported breaches. The hardening guide already delegates privacy to this page, so no duplicate threat entry or new standalone guide was added.
