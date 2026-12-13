---
title: "Contract-first development with coding agents"
description: "Generate repeatable artifacts and develop against simulated API scenarios, then qualify the integration with the real provider."
tags: [workflow, contracts, testing, code-generation]
---

# Contract-first development with coding agents

Use this workflow when a stable interface lets work proceed before every service is available. The acceptance unit is a versioned contract, generated artifacts and explicit scenario results. Passing simulated tests does not establish authentication, authorization or provider compatibility.

## Choose what should remain deterministic

[Julien Bajon, DevFest Toulouse at 11:00](https://www.youtube.com/watch?v=rDIs3s8OR8Q&t=660s), describes using AI to help build a generator for a particular OpenAPI specification. [OpenAirlines, 10:00](https://www.youtube.com/watch?v=5AeOcSAxei8&t=600s), describes a delivered DSL-to-SQL translator surrounded by equivalence checks. These are operator accounts, not proof that a custom generator is preferable for your project.

First try an existing generator against the troublesome contract and retain the failing case. Build a custom transformation only if that failure warrants its maintenance. Ask the agent to implement the transformation and its tests, rather than asking a model to regenerate every final client independently. A deterministic tool can repeat the same defect, so qualification still matters.

```text
Approved contract -> generator -> typed client
                  -> scenarios -> simulated behavior tests
Real service + authorized test identity -> separate integration results
```

## Work from a contract and named scenarios

1. Version the interface and identify who may change it. Include required and optional values, errors, pagination and compatibility behavior the callers rely on. Do not silently weaken the contract to fit generated code.
2. Generate clients and reusable mocks. [Orval's MSW guide](https://orval.dev/docs/guides/msw/) documents generating handlers from OpenAPI. Its `mock: true` option emits handlers and data factories. Pin the toolchain and control random fixtures before comparing outputs.
3. Exercise success, empty results, invalid input, authorization failures, provider errors and latency. Define scenario selection in test setup; a production request must not be able to enable arbitrary mocks.
4. Check the release entry point. Keep test/browser mock initialization out of the production import graph or behind a build-time boundary that rejects mock mode. Inspect the built result and exercise the real path; a development flag alone is insufficient evidence.
5. Run the same accepted behavior against an authorized real-service test environment. Record differences in authentication, access rights, data and error semantics. Keep these results separate from the mock suite.

[The MSW/Orval DevFest account, 33:01](https://www.youtube.com/watch?v=PrFWVe5DaDg&t=1981s), motivates reproducible agent work without a live backend. The speakers also identify integration and authentication limits. [MSW's quick start](https://mswjs.io/docs/quick-start) distinguishes defining handlers from activating them in a browser or Node process. Reading those instructions is not execution evidence for your application.

## Run the small local teaching example

From the cloned guide repository root, with Python 3.10 or later:

```bash
python3 examples/workflows/contract-first-demo.py
```

The example has no dependencies or network calls. It uses a deliberately restricted flat contract to generate a TypeScript type, validates fixtures, and simulates success, delay and service-error results. Its eight checks include required/optional fields, an intentionally changed contract, invalid values, unknown scenarios and refusal to enable simulation outside the test environment.

It is not an OpenAPI implementation, an HTTP server, an Orval/MSW installation or a test of a production bundle. The environment refusal demonstrates a local policy in this example only. A real application still needs the build and provider checks above.

## Hand the agent an explicit evidence contract

```text
Read the current API contract and its owner before changing it.
Reuse the installed client generator and test setup.
Add named success, error and delay scenarios with synthetic fixtures.
Run the generator twice with the same pinned inputs and explain any diff.
Make one required-field contract change and demonstrate the affected check fails.
Keep mocks inaccessible through the production entry point.
Report separately: generated types, simulated tests, production-build inspection,
and real-service integration. An unavailable provider check stays unverified.
```

For a breaking API change, inspect existing callers as well as schema compatibility. [Laura Trotta's account, 19:02](https://www.youtube.com/watch?v=4UUmrUHG2K8&t=1142s), describes runtime behavior that callers depended on during a client migration. A compilation check alone cannot preserve every such contract.

## Related workflows

- [TDD with Claude](./tdd-with-claude.md): test-first and characterization checks.
- [Spec-first development](./spec-first.md): acceptance criteria and changing requirements.
- [Agent evaluation](../roles/agent-evaluation.md): configuration comparisons and frozen criteria.
- [DevFest source evaluation](../../docs/resource-evaluations/devfest-toulouse-2026.md): source coverage and limits.
