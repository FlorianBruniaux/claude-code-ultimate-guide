# Emmanuel Sciara on building a software factory

**Reviewed December 16, 2026. Score 3/5, selective integration.** Sciara's Dev With AI presentation on December 8 proposes an architecture for operating agent workflows across runs. The slides and their transcript establish what he proposes. They give no implementation audit, operating measurements or comparison of delivery outcomes. [Public slides and transcript](https://speakerdeck.com/esciara/construire-une-software-factory-20-min-dev-with-ai-fr)

| Slides | Takeaway and evidence limit |
|---|---|
| 7 and 16 | Shared intake decides what runs, and policy defines who may act and verify. Sciara credits Lei Hua for the cross-run definition. Hua's preprint is a single-operator case study. [Hua, *Beyond the Agent Harness*](https://arxiv.org/abs/2611.06946) |
| 17 | The design gives the builder and reviewer different identities and sandboxes, with a human merge decision. Separate permissions can protect the verdict. Review accuracy still needs its own evaluation. |
| 9, 11 and 20 | The CI and laptop slides illustrate missing shared controls. The same deck places a laptop-based setup at its minimal level. GitHub Actions documents simultaneous jobs and runs, and optional deployment controls with plan and repository constraints. Test the configured boundaries and where state survives. [Concurrency](https://docs.github.com/en/actions/concepts/workflows-and-actions/concurrency) · [Deployment protections](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments) |
| 27 | Sciara proposes comparing traces across runs, replaying past cases and reviewing a change before applying it to future runs. The slide describes a process to evaluate. |

The [Agent Harness Map](../../guide/ecosystem/agent-harness-landscape.md#orchestrators-products-above-the-runtime) already distinguishes runtime ownership from coordination, including local and remote execution. The [factory orientation guide](../../guide/workflows/agentic-software-factories.md#test-what-holds-across-runs) applies that distinction to a two-request qualification exercise. The exercise is the Guide's own procedure.

A separate technical review confirmed the score and narrowed the addition to the controls the existing guide did not exercise together. It recommended queueing both requests before dispatch, distinguishing a disconnected client from a lost worker, and verifying a protected verdict on the exact candidate revision. This was a review of the documentation and test design. The exercise was not run against a live factory.
