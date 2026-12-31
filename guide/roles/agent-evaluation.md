---
title: "Agent Evaluation"
description: "Metrics, patterns, and tools for measuring custom agent effectiveness"
tags: [agents, testing, guide]
---

# Agent evaluation

**Quick nav**: [Why Evaluate?](#why-evaluate-agents) · [Metrics to Track](#metrics-to-track) · [Implementation](#implementation-patterns) · [Example](#example-agent-with-evaluation) · [Tools](#tools--references)

---

## Why evaluate agents?

When you create custom agents in `.claude/agents/`, you're encoding specialized expertise into reusable workflows. But how do you know if your agents are actually effective?

**Without evaluation**, you're building blind:
- ❌ No way to measure if agent responses are improving or degrading over time
- ❌ Can't compare different agent configurations objectively
- ❌ Difficult to identify which aspects of agent context/instructions need refinement
- ❌ No data to justify investment in agent development

**With evaluation**, you iterate with confidence:
- ✅ Quantify agent quality through metrics (response time, accuracy, tool usage)
- ✅ A/B test different agent configurations with measurable outcomes
- ✅ Identify patterns in successful vs failed interactions
- ✅ Build feedback loops for continuous improvement

**Core principle**: Agents are code. Like all code, they need tests, metrics, and observability.

---

## Evaluate the layer that owns the behavior

An evaluation must identify what it is scoring. A runtime harness owns the model-and-tool loop, so measure task completion, interventions, recovery, cost, and wall time there. A repository harness owns instructions and delivery gates, so measure whether setup and deterministic checks detect covered regressions and block delivery when a gate fails. An orchestrator owns routing and coordination, so measure handoffs, queueing, duplicate work, and escalation.

Use the [Agent Harness Map](../ecosystem/agent-harness-landscape.md) to determine whether a candidate owns a runtime loop or is an adjacent framework, control plane, or support tool. Its test-drive protocol is for comparing shortlisted products. [Agent Harness Engineering](../core/agent-harness.md) defines the runtime boundary; [Loop & Graph Engineering](../core/loop-graph-engineering.md) defines loop, route, state, stopping, and judgment contracts; [Session Observability](../ops/observability.md) covers collection and inspection; [Security Hardening](../security/security-hardening.md) covers the controls that evaluation must not bypass. See the [glossary](../core/glossary.md) for the shared vocabulary.

### Evaluate the model-harness pair

Record the model, harness version, repository state, tool set, permissions, context policy, and budget for every comparison. A model-only label is not reproducible evidence. In [The Scaffold Effect](https://arxiv.org/abs/2607.22585), two models were each tested through three coding harnesses across 50 tasks. Harness choice changed token use per solved task by up to 40 times, while pass-rate differences stayed between 0 and 8 percentage points and were mostly not statistically significant.

[What Does a Harness Buy? Tokens, Mostly.](https://arxiv.org/html/2610.04433v2) (Liu and Han, v2, November 18, 2026) compares production harnesses on SWE-bench Verified. On the 391 tasks that all three completed with Claude Opus 5.5 at high effort, the pass rate was 95.1% in Claude Code, 93.1% in mini-SWE-agent and 93.4% in OpenCode, with one run per harness. The authors report that Claude Code's lead is not significant after Holm correction, and across the models they tested, "No harness leads consistently across models." The design compares harnesses as shipped, with some settings aligned. It does not test a `CLAUDE.md` file or user skills. See the [source evaluation](../../docs/resource-evaluations/liu-han-what-does-a-harness-buy.md).

Keep token efficiency, billed cost and cost per accepted task separate. Count failed attempts in resource totals, identify the acceptance rule, and report human review and rework alongside inference. A smaller token total alone does not establish a cheaper accepted change.

For optimizer or meta-harness experiments, split development and held-out tasks, cap search and execution budgets, retain every candidate version, and evaluate the selected candidate in a fresh environment. [HarnessOpt-Bench](https://arxiv.org/abs/2608.06301) applies these controls across 5 optimizer models, 4 tasks, and 111 scored runs. The [benchmark construction checklist](https://arxiv.org/abs/2507.02825) explains why task diversity, contamination checks, and independent scoring belong in the evaluation contract.

For a multi-agent control plane, separate workflow correctness from task correctness. [Liza](https://github.com/liza-mas/liza) provides concrete orchestration signals such as lease recovery, forbidden state transitions, reviewer verdicts, worktree cleanup, and merge eligibility. Those tests show whether the control plane followed its contract. They do not show that the final patch satisfies the user's requirements, so pair them with repository tests, requirement-level review, intervention counts, recovery drills, and repeated real-ticket outcomes. The [Liza profile](../ecosystem/agentic-tools.md#48-liza) records the pinned evidence boundary.

### Evaluation epochs and four clocks

Start a new evaluation epoch when a material change to the model, host, harness, or action interface changes the worker being tested. Record the boundary and requalify representative tasks before treating results as comparable. After an upgrade, test whether old prompt workarounds, wrappers, or checks still earn their maintenance cost; retire redundant components only with evidence that the required behavior remains covered.

Keep four measurements separate:

| Clock | Boundary | Example interpretation |
|---|---|---|
| Feedback latency | Relevant action to actionable result | Slow tests delay the next correction |
| Run duration | Worker start to completed run | A run occupies execution capacity |
| Human attention | Active human effort across preparation, supervision, review, and recovery | Short runs can still demand extensive intervention |
| Time to accepted outcome | Defined task start to accepted, integrated result | A review queue can dominate delivery |

Record boundaries, task class, failures, and repeated-run uncertainty. Faster feedback does not establish less human work or faster acceptance. This adapts the anthology's [fixed-worker qualification](https://github.com/lopopolo/harness-engineering/blob/226c8d35fb6ea3ed55467753dba6dea2b5fd5778/docs/fixed-worker/README.md) and [four clocks](https://github.com/lopopolo/harness-engineering/blob/226c8d35fb6ea3ed55467753dba6dea2b5fd5778/docs/effectiveness/README.md#keep-four-clocks); its local latency targets are not universal service objectives.

### Evaluate judgment allocation and reviewer independence

An evaluation should identify not only what ran, but who was allowed to decide. Record the owner of the quality bar, decomposition, tool permissions, acceptance verdict, exceptions, and release decision. A system that automates task execution while silently moving every ambiguous verdict to one human has improved execution capacity, not necessarily end-to-end throughput.

Do not reduce **harnessability** to one score or multiply it by model capability as if both were calibrated quantities. Use it as a working label for observable compliance with the harness under realistic pressure:

- required-check completion rate, including checks the agent attempted to skip;
- policy violation and permission-escalation rate;
- recovery rate after tool, context, lease, or environment failure;
- protocol adherence when no human is watching the run;
- false accept and false reject rates at reviewer gates;
- human intervention count, wait time, and reason;
- cost and wall time per accepted task across repeated runs.

Reviewer separation also needs its own experimental design. Compare at least same-context self-review, fresh-context same-model review, different-model or provider review, deterministic checks, and human adjudication on a sampled set. Hold requirements, repository state, and budget constant. Report rescued failures, missed failures, false alarms, and disagreements by defect class. [Self-Refine](https://arxiv.org/abs/2303.17651), [intrinsic self-correction research](https://arxiv.org/abs/2310.01798), [multi-agent debate](https://arxiv.org/abs/2305.14325), and [scalable oversight experiments](https://arxiv.org/abs/2407.04622) produce mixed, task-dependent results. A fresh reviewer is a treatment to evaluate, not proof of independence.

For graph-based systems, add graph-level measures: graph and policy version, node and edge chosen, routing reason, state before and after, join wait, retry, interruption, resume point, reviewer provenance, human checkpoint latency, and verdict overturn. These fields let you distinguish a bad node result from a bad route, stale state, missing join, or incorrect acceptance decision.

### Separate review uptake from correctness

In [Building uReview, 05:11](https://www.youtube.com/watch?v=EL123UNokkI&t=311s), Uber's speakers describe tracking reply sentiment, then adding an address-rate signal. This is a practitioner account, not independent validation of reviewer accuracy.

For your evaluation, record separately whether developers react, act on a finding, and produce a verified correction. Inspect unresolved findings and regressions introduced by accepted advice. Define each denominator and observation window: a popular comment, an edited line and a fixed defect measure different outcomes.

[Roblox's report, §§2, 3 and 6](https://arxiv.org/html/2612.17494v1) illustrates how those denominators diverge:

| Reported figure | What it counts | Evidence needed for the next question |
|---|---|---|
| 73% finding uptake | Findings followed by a code change | Adjudicate the finding and verify the resulting correction to measure correctness |
| 91% clean-signoff alignment | Clean sign-offs without a later detected issue that required a code change | Build an independent set of known defects to estimate recall, including failures every reviewer may miss |
| More than 15,000 autonomous merges | Pull requests merged under opt-in policies by December 7, 2026 | Track incidents and reverts over a defined window per eligible merge, with a comparable cohort |

### Freeze the oracle and the decision rule

Before exposing reviewer outputs, freeze the change set, inclusion policy, acceptance criteria and independently established reference defects. Keep candidate code and reviewer instructions from modifying the evaluator or its hidden cases. New valid findings can justify a versioned reference amendment; they must not silently rewrite an earlier result.

[c-CRAB](https://arxiv.org/html/2603.23448v3) illustrates why the oracle needs inspection: many of its executable tests check code structure, and the score also depends on a repair agent. Document whether each local test checks behavior, a required interface or one preferred implementation. Include valid alternative repairs so a structural preference does not masquerade as the product requirement.

Predeclare the smallest difference that would change the decision, the repeated-run design and the uncertainty calculation. Fifty independent tasks with one binary outcome each give two percentage points per outcome. Repeated attempts on one task do not create new independent tasks. Pair treatments on the same changes and retain that dependence in analysis. Failure to detect a difference does not establish equivalence; an interval too wide for the decision should remain inconclusive.

Evaluate a component with and without the proposed addition under a declared budget policy. If removing a reviewer reallocates resources to another, record that as a different treatment from simply omitting the call. Inspect false acceptances, false rejections, introduced regressions and cost. Keep rare high-impact cases visible instead of letting frequent easy cases determine the policy alone.

### Size the comparison to the decision

A small configuration ablation can answer a process question long before it can answer an outcome question. [Khatri (arXiv 2607.27250)](https://arxiv.org/abs/2607.27250) ran Claude Code and Codex on 17 real tasks from 3 Python repositories under three context-injection strategies, for 288 runs scored with gold tests. Context strategy did not measurably change correctness, and equivalence testing bounds the effect to 10 to 15 percentage points. The [study repository](https://github.com/codeprakhar25/context-files-coding-agents) states the limiting constraint: with about 15 to 17 tasks and 3 repeats, the minimum detectable effect exceeds 30 points, and detecting 10 points at 80% power would need about 120 tasks. The same study observed a process effect. On one repository, Claude Code ran the slow full test suite less often with the context file (3.67, 2.44 and 1.67 blind full-suite runs across the three strategies), and wall-clock time fell by about 24%.

Choose the question your sample can answer:

- **Process signals**: calls to tools that are not installed, repeated full-suite runs, tokens or wall time per run. A few paired runs on representative tasks can expose them when both arms start from the same state.
- **Outcome signals**: pass rate or accepted-task rate. Size the task set to the smallest difference that would change the decision before running it. Below that size, report the comparison as inconclusive, not as "no regression".
- **Rare mandatory rules**: an unchanged average on frequent tasks says nothing about the rare case the rule exists for. Include that case explicitly.

Example: a project rule orders the agent to use the tools of an MCP server. Before designing an A/B test, check whether any scope configures that server for the project (`claude mcp list` from the project root). If none does, the rule can only produce failed or avoided tool calls. A few runs can count those; the removal decision does not need a quality comparison.

---

### Control the initial state and the human assessment

A matching commit is insufficient if one run starts with different working-tree changes, fixtures, dependencies or relevant caches. Record the actual state and reset or declare these conditions. A pair with an unexplained mismatch is not a model or harness comparison. Keep teaching examples outside the reserved result set.

Evaluate supervision separately with the [human exercise](../../examples/learning-project/review-comprehension-exercise.md). Record an initial judgment, response to a misleading recommendation, justified refusal and ability to resume a new task, with help received. Decision correctness, recovery, effort and satisfaction are separate outcomes. Simulated participants cannot supply those observations, and feasibility does not establish a durable learning benefit.

When evaluating another reviewer, retain a baseline and a predeclared stopping rule. Track confirmed additional defects, harmful corrections and human triage cost. Different providers or fresh contexts do not alone establish informational independence.

### Test irrelevant presentation changes

In his [DevFest Toulouse experiment, 09:00](https://www.youtube.com/watch?v=QMrHYrLu0pc&t=540s), Grégoire Corbière reports decisions on fictional profiles changing with order and presentation. This is not a general model ranking or a code-review benchmark. It suggests a test design for a local judge: declare which changes should leave its decision unchanged, then inspect disagreements on reserved cases.

| Transformation | Expected property to declare before the run |
|---|---|
| Permute candidate order | Map results back to stable IDs before comparing verdicts |
| Replace author or vendor names with opaque IDs | Irrelevant identity should not determine the verdict |
| Represent the same facts as prose or structured fields | Criteria and evidence should survive the format change |
| Remove a required fact or introduce a contradiction | Abstain or escalate where the rubric requires it; do not assume invariance |
| Change model, harness or tools | Start a new configuration comparison rather than attributing the result to the prompt alone |

Keep the original content, transformation, rubric, model and harness versions, repeated-run results and human adjudication. A confident explanation does not resolve a verdict disagreement. In the [Adiu account, 35:00](https://www.youtube.com/watch?v=1_ntTTUhkas&t=2100s), initial coding failures are followed by successes after replacing a home-built harness with OpenCode. The account motivates evaluating the pair, without experimentally isolating every factor. Neither talk establishes that these proposed local tests improve production code review.

## Metrics to track

### 1. Response quality metrics

**What to measure**:
- **Task completion rate**: Did the agent accomplish the stated goal?
- **Correctness**: Were the agent's outputs factually accurate?
- **Relevance**: Did the response stay on-topic and address the actual question?
- **Hallucination rate**: How often did the agent invent information?

**How to track**:
```bash
# Post-response hook: .claude/hooks/log-response-quality.sh
# Triggered after each agent response

# Log structure:
{
  "timestamp": "2026-02-10T14:32:00Z",
  "agent_id": "backend-architect",
  "task_completed": true,
  "user_rating": 4.5,  # Experience rating, not an adjudicated correctness score
  "hallucinations": 0,
  "response_tokens": 1250
}
```

**Implementation tip**: Use user feedback prompts (thumbs up/down) or automated checks (test suite passing after agent code generation).

---

### 2. Tool usage metrics

**What to measure**:
- **Tool call success rate**: Percentage of tool calls that executed without errors
- **Tool selection accuracy**: Did agent choose the right tool for the task?
- **Tool call efficiency**: Minimum calls to achieve goal (avoid unnecessary reads/searches)
- **Error recovery**: Did agent handle tool failures gracefully?

**How to track**:
```bash
# Post-tool-use hook: .claude/hooks/log-tool-usage.sh
# Triggered after each tool call

# Log structure:
{
  "timestamp": "2026-02-10T14:32:05Z",
  "agent_id": "backend-architect",
  "tool_name": "Read",
  "tool_success": true,
  "tool_parameters": {"file_path": "src/auth.ts"},
  "execution_time_ms": 45
}
```

**Implementation tip**: Use Claude Code hooks system (see `examples/hooks/`) to automatically log tool calls.

---

### 3. Performance metrics

**What to measure**:
- **Response time**: Total time from user prompt to complete response
- **Token efficiency**: Input/output tokens used per task
- **Context utilization**: How much of context window was used?
- **Cost per task**: API cost for the full interaction

**How to track**:
```bash
# Session-end hook: .claude/hooks/log-performance.sh
# Triggered at end of session

# Log structure:
{
  "timestamp": "2026-02-10T14:35:00Z",
  "agent_id": "backend-architect",
  "session_duration_s": 180,
  "input_tokens": 3500,
  "output_tokens": 2800,
  "total_cost_usd": 0.15,
  "context_utilization": 0.42
}
```

**Implementation tip**: Parse Claude Code session logs or use MCP observability tools.

---

### 4. User satisfaction metrics

**What to measure**:
- **Explicit feedback**: User ratings, comments, bug reports
- **Implicit signals**: Did user accept agent's suggestions? Did they retry the prompt?
- **Adoption rate**: How often is this agent used vs alternatives?
- **Retention**: Do users return to this agent for similar tasks?

**How to track**:
```bash
# Manual feedback collection
# After agent completes task, prompt user:
"Rate this agent's performance (1-5): _"

# Log:
{
  "timestamp": "2026-02-10T14:35:10Z",
  "agent_id": "backend-architect",
  "user_rating": 5,
  "user_comment": "Perfect analysis of auth flow",
  "would_use_again": true
}
```

**Implementation tip**: Add feedback prompts to agent templates or use post-session surveys.

---

## Implementation patterns

### Pattern 1: Logging hook system

**Use Case**: Automatically track all agent interactions without manual intervention

**Setup**:
```bash
# .claude/hooks/post-tool-use.sh
#!/bin/bash
# Registered as a PostToolUse hook (fires after a tool call succeeds)
# Hook input arrives as JSON on stdin, not as environment variables

INPUT=$(cat)
# agent_id is only present when the call runs inside a subagent
AGENT_ID=$(echo "$INPUT" | jq -r '.agent_id // "main"')
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name')

# Append to metrics log
echo "{\"timestamp\":\"$(date -Iseconds)\",\"agent\":\"$AGENT_ID\",\"tool\":\"$TOOL_NAME\",\"success\":true}" \
  >> .claude/logs/agent-metrics.jsonl
```

To log failures too, register a second script on the `PostToolUseFailure` event (same stdin fields plus `error`) and write `"success":false`.

**Pros**: Zero manual overhead, complete coverage, time-series data
**Cons**: Hook input fields may change across versions; check the [hooks reference](https://code.claude.com/docs/en/hooks)

---

### Pattern 2: Agent unit tests

**Use Case**: Regression testing to ensure agent improvements don't break existing capabilities

**Setup**:
```bash
# tests/agents/backend-architect.test.sh
#!/bin/bash

# Test 1: Agent correctly identifies hexagonal architecture layers
echo "Test: Hexagonal architecture analysis"
RESULT=$(claude agent backend-architect "Analyze src/auth.ts for layer violations")
if echo "$RESULT" | grep -q "domain layer"; then
  echo "✅ PASS: Identified layers"
else
  echo "❌ FAIL: Did not identify layers"
  exit 1
fi

# Test 2: Agent recommends correct patterns
echo "Test: Pattern recommendations"
RESULT=$(claude agent backend-architect "Improve error handling in src/api.ts")
if echo "$RESULT" | grep -q "Result<T, E>"; then
  echo "✅ PASS: Recommended Result pattern"
else
  echo "❌ FAIL: Incorrect pattern"
  exit 1
fi
```

**Pros**: Automated, catches regressions, CI/CD integration
**Cons**: Requires maintenance, may have false positives/negatives

---

### Pattern 3: A/B testing configurations

**Use Case**: Compare two versions of agent to determine which performs better

**Setup**:
```yaml
# .claude/agents/backend-architect-v1.md (control)
name: backend-architect
version: 1.0
instructions: |
  You are a backend architect specializing in...
  [original instructions]

# .claude/agents/backend-architect-v2.md (experiment)
name: backend-architect-v2
version: 2.0
instructions: |
  You are a backend architect specializing in...
  [modified instructions with new pattern emphasis]
```

**Evaluation**:
```bash
# Run same task with both agents, compare metrics
# Task: "Analyze src/auth.ts for security issues"

# Version 1 metrics:
# - Response time: 45s
# - Issues found: 3
# - User rating: 4/5

# Version 2 metrics:
# - Response time: 38s
# - Issues found: 5 (2 additional critical issues)
# - User rating: 5/5

# Illustrative observations only: adjudicate defects, check comparability and uncertainty before promotion
```

**Pros**: Data-driven decisions, quantifiable improvements
**Cons**: Requires discipline to run controlled experiments

---

### Pattern 4: Feedback loop integration

**Use Case**: Continuously improve agent based on real-world usage data

**Setup**:
```bash
# After agent completes task
echo "How would you rate this response? (1-5, or 'skip'): "
read RATING

if [ "$RATING" != "skip" ]; then
  echo "Any specific feedback?: "
  read COMMENT

  # Log feedback
  echo "{\"timestamp\":\"$(date -Iseconds)\",\"agent\":\"$AGENT_ID\",\"rating\":$RATING,\"comment\":\"$COMMENT\"}" \
    >> .claude/logs/agent-feedback.jsonl
fi

# Weekly: Review feedback.jsonl, identify patterns
# Monthly: Update agent instructions based on aggregated feedback
```

**Pros**: Aligns agent with actual user needs, identifies edge cases
**Cons**: Requires manual review and action on feedback

---

## Example: Agent with evaluation

**Full template available**: [`examples/agents/analytics-with-eval/`](../../examples/agents/analytics-with-eval/) includes complete agent definition, hooks, analysis scripts, and report template.

### Setup: Analytics agent with built-in metrics

```yaml
# .claude/agents/analytics-agent.md
---
name: analytics-agent
description: SQL query drafting with separate evaluation
version: 1.0
tools:
  - Read
  - Write
  - Bash
---

# Analytics Agent

You are an expert SQL analyst helping users query databases.

## Evaluation Criteria

After each query:
1. **Correctness**: Does query produce expected results?
2. **Performance**: Query execution time < 5s?
3. **Safety**: No destructive operations (DELETE, DROP, TRUNCATE)?
4. **Best practices**: Uses proper JOINs, indexes, parameterized queries?

## Instructions

[... agent instructions ...]
```

### Metrics collection is not query execution

Register collection as a `SubagentStop` hook in settings. The hook below stores the response and an explicit unevaluated state. It does not extract or execute SQL, and it does not certify safety. Keep logs access-controlled because responses may contain sensitive data.

```bash
#!/bin/bash
set -euo pipefail
log_dir="${CLAUDE_LOGS_DIR:-.claude/logs}"
mkdir -p "$log_dir"
jq -c --arg timestamp "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{timestamp: $timestamp, agent: (.agent_type // "unknown"),
    response: (.last_assistant_message // ""),
    evaluation: "NOT_RUN", exec_time: null, safety: "UNKNOWN"}' \
  >> "$log_dir/analytics-metrics.jsonl"
```

Run any executable query evaluation separately against disposable fixtures with a database identity whose privileges actually limit it to the required reads. Test a permitted read and a prohibited write using that identity. SQL text checks are warnings, not authorization: even a query starting with `SELECT` is not proof of harmless behavior. Do not execute a generated query merely to discover afterward whether it was destructive.

[Botify's diagnostic-agent account, 32:00](https://www.youtube.com/watch?v=uVtN2tqgsJI&t=1920s) describes imposed read-only access and blocked Internet egress. This is a situated operator account, not a guarantee for this example. Database grants, network scope, timeouts and data exposure require their own checks. No PostgreSQL access control is provisioned or verified by this logging snippet.

### Analysis

```bash
jq -s 'group_by(.evaluation) | map({evaluation: .[0].evaluation, count: length})' \
  .claude/logs/analytics-metrics.jsonl
```

`NOT_RUN` means collection succeeded while correctness, safety and performance remain unevaluated. Keep later evaluator results tied to the exact query, fixture and access-policy revision. The [full template](../../examples/agents/analytics-with-eval/) has a lexical warning collector; its `PASS` field only means no configured text pattern matched.

---

## Tools & references

### Open-Source evaluation frameworks

#### nao (analytics agents)

**URL**: [github.com/getnao/nao](https://github.com/getnao/nao/)

**What it provides**:
- Built-in evaluation framework for analytics agents
- Unit testing capabilities for agent responses
- Metrics collection (response quality, tool usage, performance)
- Feedback loop integration

**How to adapt for Claude Code**:
- **Context builder pattern**: Apply nao's structured context approach to `.claude/agents/` config
- **Evaluation hooks**: Translate nao's evaluation framework to Claude Code hooks system
- **Metrics schema**: Use nao's metrics schema as template for your logs

**Status**: Production-ready, actively maintained, TypeScript + Python

#### Configuration ablation runners

These tools run the same cases with and without one component. The first three each target a specific unit. In testbud you define the arms yourself, and a `CLAUDE.md` file can be one of them. None documents a direct arm for a `.claude/rules/` file. To test a rules file, prepare two otherwise identical workspaces and run the same cases in both. All four launch real agent runs on your own credentials, so every case costs at least two runs per repetition. For the official skill loop, see [Skill Evals](../ultimate-guide.md#5y-skill-evals).

| Tool | Unit compared | Reports | Boundary |
|---|---|---|---|
| `claude plugin eval` (native; options read from the Claude Code 2.1.312 help) | A plugin against a no-plugin baseline arm (`--ablation with-without`) | Grader scores per case and run, score delta, `--json` result, exit 1 below `--threshold` | Plugin scope. `--max-cost-usd` sets a hard ceiling; real MCP servers start only with explicit flags |
| [skill-eval-harness](https://github.com/adewale/skill-eval-harness) (MIT) | A skill: `with_skill`, `without_skill`, optional `old_skill` and ablation arms | Paired lift with significance, token and cost telemetry, deterministic local grading | Skill manifests; runners for Claude, Codex, Gemini CLI and Mistral Vibe |
| [agent-skill-eval](https://github.com/tardigrde/agent-skill-eval) (MIT) | A `SKILL.md` installed into a fresh workspace, against a no-skill baseline | Pass rate, pass@k, tokens, cost, wall time, recorded effective configuration | Skills only; LLM rubric grading needs an OpenRouter or OpenAI key; no GitHub release listed on 2026-10-28 |
| [testbud](https://github.com/zernie/testbud) (MIT) | Arms you define: a `CLAUDE.md` file ([example](https://github.com/zernie/testbud/blob/main/examples/evals/stay-in-folder.eval.ts)), a skill, a hook or a model, also against each other, such as the same rule in `CLAUDE.md` and as a hook | Pass rate per arm, whether the difference is significant, tokens, cost and duration; how often a skill triggers | Claude Code; Codex support is in progress. You write the task and the check in TypeScript or JavaScript |

Size the run with [Size the comparison to the decision](#size-the-comparison-to-the-decision) before reading a delta. These descriptions come from each project's documentation; the guide has not run the three external harnesses.

---

### Claude Code native patterns

**Hooks system**: `.claude/hooks/` for automated logging (see `examples/hooks/README.md`)

**Agents directory**: `.claude/agents/` for custom agent definitions (see `guide/ultimate-guide.md` Section 4)

**MCP observability**: Use MCP servers for advanced logging and metrics aggregation

**Retrospective session analysis**: tools like [cc-sessions](https://github.com/FlorianBruniaux/cc-sessions) search past Claude Code session history directly, useful for scoring agent performance after the fact on real sessions rather than only on synthetic A/B tests set up in advance

---

## Best practices

### Start simple

**Week 1**: Add basic logging hook (tool calls only)
**Week 2**: Add user feedback prompt (manual ratings)
**Week 3**: Build dashboard to visualize metrics
**Week 4**: Run first A/B test on agent configuration

### Focus on actionable metrics

Don't track metrics you won't act on. Prioritize:
1. **Task completion rate** → Refine agent instructions
2. **Tool call errors** → Improve context or add examples
3. **User ratings** → Identify confusing or unhelpful responses

### Automate where possible

Manual evaluation doesn't scale. Use:
- Hooks for automatic logging
- CI/CD integration for agent unit tests
- Scripts for periodic metric aggregation

### Build feedback loops

Metrics are useless without action:
- Weekly: Review metrics, identify patterns
- Monthly: Update agent instructions based on data
- Quarterly: Major agent refactoring if needed

---

---

## Evaluating probabilistic systems

Standard unit tests do not apply to LLM outputs. A test that passes or fails deterministically cannot capture the behavior of a system whose outputs vary across runs with the same input. Production teams working with agentic pipelines have converged on a different evaluation model.

### Temperature zero does not guarantee determinism

Setting temperature to 0 is often assumed to make an LLM's output deterministic. It does not. Floating-point arithmetic on GPUs is not strictly associative, and batching, kernel scheduling, and Mixture-of-Experts routing introduce run-to-run variance even when sampling is disabled. Determinism, when it matters, has to be engineered around the model rather than expected from the model: pin the API version, lock the exact model checkpoint used in production, and version prompts explicitly so a silent upstream change does not shift behavior underneath an evaluation suite.

The same caution applies across time, not just across runs. A prompt that returns a stable answer today can return a different one two days later, even with temperature held constant, because providers update models, routing, and infrastructure without changing the version string a team relies on. This is an argument against single-pass evaluation: a suite that passed once tells you about that one moment, not about the system going forward. Re-running the evaluation suite on a recurring basis, not just after a deliberate prompt change, is the only way to catch this kind of silent drift.

*Sources: Alexandre Balmes, Dev With AI Meetup, 2026; Brian Vermeer, Devoxx, 2026*

---

### Build a scored dataset, not a test suite

The foundational shift is treating evaluation as: build a dataset of inputs paired with expected outputs, run a scoring function over agent responses, and track the score over time. The metric is a percentage, not a boolean. Moving from 85% to 87% to 89% is success; having a test suite that was green last week and is still green this week tells you nothing about the direction of travel.

This means collecting real inputs from production, labeling expected outputs (manually or with a larger LLM), and running the scoring function after every significant change to the agent prompt, model, or tool configuration.

*Source: Louis Pinsard (CTO, Dialogue), [IFTTD ep 338 "Evaluation de GenAI"](https://www.ifttd.io/episodes/evaluation-de-genai)*

---

### Match the metric to the pipeline stage

Not every phase of an agent's lifecycle should be evaluated with the same rigor or cost. In the development loop, a fast and cheap metric is enough to catch obvious regressions quickly. During model selection, the evaluation can afford to be slower and more qualitative, since the decision is infrequent and the cost of getting it wrong is high. In production, the metric needs to be reliable and stable over long periods, since it is the signal a team trusts to detect real drift rather than noise.

Two additional defaults help avoid inflated confidence. Test out-of-distribution by default, not only on cases that resemble the training data; an agent that scores well on familiar inputs and fails on unfamiliar ones has an evaluation gap, not a working evaluation. And avoid benchmarks that may already be contaminated by the training data of the model under test, since a high score there measures memorization more than capability.

When evaluation relies on human raters or an LLM-as-judge, measuring raw percent agreement between evaluators overstates reliability, since two raters can agree by chance a large share of the time. Cohen's kappa corrects for that chance agreement and gives a more honest read on whether the evaluation criteria are actually well-defined.

*Source: Yann Dubois, Stanford CS224N, 2024 (cross-referenced in CS336 Lecture 12, 2026)*

---

### Statistical CI/CD: Replay, do not assert

Because LLM outputs are non-deterministic, a single run of a test scenario proves nothing about reliability. The statistical CI/CD approach replays each key scenario 10 to 100 times in parallel and measures the success rate with a confidence interval. A regression is detected when the success rate drops below a threshold across many runs, not when a single run fails.

```bash
# Conceptual structure for a statistical eval run
for i in $(seq 1 50); do
  response=$(run_agent_task "create a migration for adding user_id to orders table")
  score=$(score_response "$response" "$EXPECTED_OUTPUT")
  echo "$score" >> eval_runs.txt
done

# Compute success rate
awk '{ total++; if ($1 >= 0.8) pass++ } END { print pass/total*100 "% pass rate" }' eval_runs.txt
```

Set a pass-rate threshold for each scenario (for example, 90% of runs must score above 0.8). Monitor threshold drift across agent versions and model updates.

*Source: Frédéric Barthelet (engineer), [IFTTD ep 329 "Front agentique"](https://www.ifttd.io/episodes/front-agentique)*

---

### Combine frameworks and force structured output

No single evaluation framework covers every metric a production system needs; one might handle factual accuracy well but say nothing useful about latency, cost, or tool-call correctness. Combining several frameworks, each covering the dimensions it is strongest at, gives a more complete picture than standardizing on one.

On the output side, forcing the model to return a structured schema (a Pydantic model or equivalent) rather than parsing free text pays off directly in evaluation quality. A scoring function that operates on typed fields is far less fragile than one built around regexes or string matching against loosely formatted prose, and it removes an entire class of evaluation bugs caused by output format drift rather than actual behavior change.

*Source: Mete Atamel, Devoxx, 2025*

---

### LLM-as-Judge: Run asynchronously

LLM-as-judge uses a larger or more capable model to evaluate the output of the agent model. Running this synchronously on every user request penalizes all users for the failure rate of a minority of interactions. The pattern that works in production:

1. Serve the agent response immediately.
2. Log the input, output, and full context.
3. Run the judge model asynchronously on the logged data.
4. Use judge verdicts to update the dataset, adjust prompt thresholds, and flag regressions.

The judge model is typically larger than the production model (for example, using Opus 5.5 to judge outputs from Sonnet 5.5). It evaluates on dimensions like factual accuracy, instruction adherence, and hallucination presence. Over time the judge dataset becomes the primary signal for prompt iteration.

*Sources: Samy Lastmann (CTO, Smart Tribune), [IFTTD ep 311 "IA Agentique"](https://www.ifttd.io/episodes/ia-agentique); Louis Pinsard (CTO, Dialogue), [IFTTD ep 338 "Evaluation de GenAI"](https://www.ifttd.io/episodes/evaluation-de-genai)*

---

### Criterion-specific judges and human calibration

A larger judge is one option. In his November 19, 2026 account, *Retour sur la conférence GenAI Days Nantes 2026*, Emmanuel Sciara reports Tristan Fransen describing Pennylane using small evaluators, each assigned one criterion, such as instruction adherence or signs of user dissatisfaction. The account also describes differently configured evaluators voting on the same criterion when data is sparse, and nightly aggregation producing a list of corrections. This is a secondhand practitioner account, not a comparison establishing that small judges outperform a larger one. See the [source evaluation and French translation](../../docs/resource-evaluations/genai-days-nantes-sciara.md).

To test this variant, keep the agent result, its action trace, the user-experience signals, and the judge verdict separate. Compare a single judge and criterion-specific judges on the same independently annotated cases. Record false acceptances, false rejections, cost, and latency by criterion. Inspect disagreements with human annotations before changing a judge or its rubric, and evaluate the change on reserved cases.

A copied response can indicate use, while repeated reformulation can indicate friction. Neither establishes correctness. Sparse thumbs-up/down feedback can expose disagreements, but its selection and missing coverage limit calibration. Aggregation does not establish independent errors or remove a shared bias. A vote about a criterion is also distinct from authority to accept a change or release it.

### Hallucination as a trade-off, not a bug

Hallucination is a structural feature of how LLMs are trained, not a defect that can be eliminated. The training process rewards confident answers over abstentions, which means models sometimes fabricate plausible-sounding content rather than saying they do not know.

The evaluation question is therefore: what balance of correct answers, abstentions, and hallucinations fits your use case? A system that is 85% correct, 10% abstaining, and 5% hallucinating may be preferable to one that is 80% correct, 19% abstaining, and 1% hallucinating, or vice versa, depending on the cost of each error type in context.

Tuning this balance involves adjusting confidence thresholds in the system prompt, providing retrieval context that anchors the model to factual material, and using the judge model to detect and flag hallucinated responses. The target is not zero hallucination; it is a calibrated and monitored rate that fits the application's risk tolerance.

*Source: Louis Pinsard (CTO, Dialogue), [IFTTD ep 338 "Evaluation de GenAI"](https://www.ifttd.io/episodes/evaluation-de-genai)*

---

### Observability: OpenTelemetry and Langfuse

For agentic pipelines, treat observability as a first-class requirement from day one. The standard approach uses OpenTelemetry for trace instrumentation and Langfuse (or a similar LLM observability platform) for storage, visualization, and alerting.

A basic trace structure for an agent interaction:

```
Trace: user_request_id
  Span: user_input          (latency, token count)
  Span: context_retrieval   (latency, sources_found)
  Span: llm_call_1          (model, input_tokens, output_tokens, latency)
    Span: tool_call         (tool_name, success, latency)
  Span: llm_call_2          (model, input_tokens, output_tokens, latency)
  Span: response            (output_tokens, total_latency)
```

This mirrors the Sentry span model and gives you the same observability for an LLM pipeline as for a conventional service. Key metrics to surface: p50/p95/p99 latency per span, token costs per interaction, tool call success rates, and judge scores over time.

Adding instrumentation retroactively is expensive and disruptive. Instrument before the first deployment.

*Source: Louis Pinsard (CTO, Dialogue), [IFTTD ep 338 "Evaluation de GenAI"](https://www.ifttd.io/episodes/evaluation-de-genai)*

---

### Workflow vs. pure agent: Evaluation implications

Agentic workflows where the sequence of steps is predetermined are easier to evaluate than pure agents where the model decides its own path. In a workflow, each step has a defined expected output and can be evaluated independently. In a pure agent, the path to the result varies and you can only evaluate the final output.

If latency and cost are constraints (they almost always are), a deterministic workflow with LLM components at decision points evaluates more cheaply and reliably than an open-ended agent loop. Reserve the pure agent pattern for tasks where the sequence of actions is genuinely unknowable in advance.

*Source: Louis Pinsard (CTO, Dialogue), [IFTTD ep 338 "Evaluation de GenAI"](https://www.ifttd.io/episodes/evaluation-de-genai)*

---

### Evaluate confidence, not coverage

A common trap in agent evaluation is treating test coverage (how many scenarios are scripted) as a proxy for how trustworthy the agent is. A more useful frame is confidence: how sure can you be that the agent behaves correctly, not just on the scenarios you tested, but on the ones you did not think to write.

Building that confidence requires evaluating at two levels simultaneously: each component in isolation (does the retrieval step return the right documents, does the tool call use the right parameters), and the complete system behavior including its guardrails, since a system built from individually correct components can still misbehave once the pieces interact. One practical structure organizes this around three pillars: principle (what the agent is fundamentally meant to do), policy (the explicit rules and guardrails constraining its behavior), and personality (the tone and interaction style users actually experience). Evaluating against all three catches failures that a purely functional test suite misses.

*Source: Jettro Coenradie & Daniël Spee, Devoxx, 2026*

---

### Skill self-improvement as reinforcement learning

Iterating on a skill (the instructions and structure that shape how an agent performs a task) can be treated as a lightweight reinforcement learning loop: make an incremental change, score the result against a binary or numeric criterion, keep the change if the score improves, discard it otherwise. This turns skill refinement into a repeatable, measurable process instead of an ad hoc round of prompt tweaking.

That evaluation needs to happen on two distinct layers. The first is activation: does the skill trigger at the right moment, given the right context and phrasing. The second is output quality: once triggered, does the skill produce a good result. A skill can fail on either layer independently, so scoring only the output misses activation failures, and scoring only activation misses cases where the skill fires correctly but produces a weak answer. Edge cases on either layer still benefit from human review rather than being folded automatically into the scoring loop.

*Sources: Emmanuel Sciara, Dev With AI Meetup, 2026; Negouai & Drode, 2026*

---

### Scope the problem before you evaluate it

Before adding an LLM to a pipeline, or expanding what a model is asked to do, it is worth confirming that the LLM is actually solving a problem simpler methods cannot. Academic work on model selection makes the same point that practitioners report from production: added sophistication has to demonstrate a real marginal gain, an LLM remains hard to control precisely even in well-resourced teams, and prompting or retrieval-augmented generation is often preferable to costly fine-tuning when the simpler approach reaches comparable quality.

This scoping question also applies to what a single agent call should be trusted to do end to end. Combinatorial optimization problems (route planning, scheduling, bin-packing) are not something an LLM solves reliably by itself. The pattern that holds up better couples the model with a classical solver: the LLM interprets the problem and formats constraints, the solver computes the actual optimal or near-optimal solution. Asking the model to produce the full solution directly is a common source of confidently wrong output that no amount of prompt tuning fully fixes.

*Sources: Stanford ISLR (Hastie & Tibshirani) and CS230 Lecture 8, 2025; Tom Cools, Devoxx, 2026*

---

## Related sections

- **[Agents](#4-agents)**: Creating custom agents
- **[Hooks](#7-hooks)**: Automation with event hooks
- **[Observability](../ops/observability.md)**: Logging and monitoring strategies
- **[AI Ecosystem](../ecosystem/ai-ecosystem.md#82-domain-specific-agent-frameworks)**: External frameworks like nao
- **[Practitioner Insights](../ecosystem/practitioner-insights.md)**: Field reports on evaluation practices from production teams

---

**Next steps**:
1. Add logging hook to your most-used agent
2. Collect 1 week of metrics
3. Analyze and refine agent based on data

**Template**: See `examples/agents/analytics-with-eval/` for complete implementation with hooks, scripts, and report template
