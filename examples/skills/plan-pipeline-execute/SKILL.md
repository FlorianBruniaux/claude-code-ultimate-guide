---
name: plan-pipeline-execute
description: "Execute a validated plan: worktree isolation, TDD scaffolding, level-based parallel agents, quality gate with smoke test, PR creation, and merge after user approval. Use only after /plan-pipeline-validate has resolved all issues."
argument-hint: "[plan-name]"
effort: high
disable-model-invocation: true
---

# /plan-pipeline-execute: Execution to PR and approved merge

Execute the validated plan in an isolated worktree. Spawn per-task agents, verify quality, create the PR, and merge it only after the user approves.

Run `/clear` before this command.

---

## Prerequisite

A validated plan must exist at `docs/plans/plan-{name}.md` with all issues resolved (output of `/plan-pipeline-validate`).

---

## Step 1: Worktree setup

Create an isolated git worktree:

```bash
git worktree add .worktrees/{plan-name} -b feature/{plan-name}
```

All execution happens inside the worktree. Main branch remains clean throughout.

---

## Step 2: TDD scaffolding

*Only for tasks marked as TDD in the plan.*

For each TDD task, before any implementation:
1. Write the failing test(s) that define the acceptance criteria
2. Run tests to confirm they fail (red)
3. Commit the failing tests
4. Mark the test file in the task for the implementation agent to find

Do not write implementation code in this step.

---

## Step 3: Level-Based parallel execution

Parse the task list from the plan. Group tasks by layer (Layer 1 = foundation, Layer 2 = depends on Layer 1, etc.).

**For each layer:**
1. Identify all tasks in the layer. Tasks that modify the same file run one after the other, not in parallel
2. Spawn one agent per task in parallel (Agent tool, `run_in_background: true`)
3. Each agent receives: its task description, files to modify, acceptance criteria, and relevant ADRs
4. Monitor all agents by reading the output path reported by the agent via `Read` (TaskOutput was removed in v2.1.277)
5. Wait for all tasks in the layer to complete
6. Agents share one worktree, so one index and one HEAD: they never commit. You commit, one task at a time, naming that task's files: `git add -- {task files}` then `git commit -m "feat: {task-description}" -- {task files}`. Check `git status` for files no agent reported
7. Only then start the next layer

**Drift detection**: after each layer, diff the actual changes against the plan spec. If implementation deviates significantly from the plan (new files not in plan, plan files not touched), flag and ask how to proceed. Do not silently continue on drift.

**Agent instructions for each task:**
```
You are implementing one task from a validated plan.
Task: {description}
Files to modify: {file list}
Acceptance criteria: {criteria}
Relevant ADRs: {adr list}

First principles:
- Build state-of-the-art. No workarounds, no legacy patterns.
- Fix at the correct architectural level, never with component-level hacks.
- If you discover that the plan is wrong or missing context, stop and report. Do not improvise architecture.

Other agents are working in the same worktree. Do not run git add, commit, stash, checkout, restore or reset.
When complete, report every file you created, modified or deleted.
```

---

## Step 4: Quality gate

Run in parallel:
- Linter
- Type checker (if applicable)
- Full test suite

If all pass: proceed to smoke test.

If any fail: spawn a debugging subagent (`quality-fixer`) with the failure output. It gets up to **3 auto-fix attempts**. After each attempt, re-run the quality gate. If still failing after 3 attempts: stop, report the failure with the full error output, and wait for human intervention.

**Integration smoke test** *(skip for pure frontend or docs-only plans)*:

Run the smoke commands defined in the plan's `## Integration Verification` section. Additionally:
- If GraphQL: run an introspection probe to verify schema is accessible
- If Docker services: scan container logs for ERROR-level entries
- If new API routes: verify each returns expected status codes

Smoke test failures are debugged by a `quality-fixer-smoke` agent with the same 3-attempt limit.

---

## Step 5: Pre-PR documentation

*In the worktree, before creating the PR.*

**PRD Reconciliation**: compare the implemented behavior against the original PRD. Note any deviations or additions discovered during implementation. Update the PRD with actuals. These updates ship in the same PR as the feature.

**Plan Archival**: move `docs/plans/plan-{name}.md` to `docs/plans/completed/plan-{name}.md`. Update the status header.

Commit documentation updates: `docs: reconcile PRD and archive plan for {feature-name}`.

---

## Step 6: Push and PR

Push the worktree branch and create the PR:

```bash
git push origin feature/{plan-name}
gh pr create \
  --title "{feature-name}: {one-line summary from plan}" \
  --body-file "$PR_BODY_FILE"
```

Write the PR body (template below) to `$PR_BODY_FILE` outside the worktree first, so it is not committed.

PR body template:
```markdown
## Summary
{plan summary paragraph}

## Changes
{auto-generated from task list: bullet per task with files affected}

## ADRs
{list of ADRs created during this plan}

## Test Plan
{from plan test plan section}

## Smoke Test Results
{output from integration verification}
```

Wait for CI. Creating the PR is not an approval to merge it.

```bash
gh pr checks "feature/{plan-name}" --watch --fail-fast
gh pr view "feature/{plan-name}" --json url,headRefOid,reviewDecision,mergeable
```

If a check fails, or the command reports no checks, show the output and do not merge on your own (checks can take a moment to register: look again before concluding there are none).

**STOP.** Show the user the PR URL, the check results and the review status, then ask whether to merge. Run the next block only after an explicit yes in the conversation, with the `headRefOid` you showed. Without it, end here: leave the PR open and the worktree in place, and skip Steps 7 and 8.

```bash
gh pr merge "feature/{plan-name}" --squash --delete-branch --match-head-commit "{headRefOid}"
```

---

## Step 7: Post-Merge metrics

*Only after the merge.*

Switch back to develop/main. Update `docs/plans/metrics/{name}.json` with execution data:
- Task count and per-layer breakdown
- TDD task count
- Diff stats (files changed, lines added/removed)
- Quality gate results (pass/fail, fix attempts)
- Smoke test results
- Drift score (0-1, how closely implementation matched plan)
- PR data (number, merge commit, timestamp)

Commit metrics update.

---

## Step 8: Worktree cleanup

*Only after the merge.*

```bash
git worktree remove .worktrees/{plan-name}
```

---

## Usage

```
/plan-pipeline-execute
```

Picks up the most recent validated plan. Or specify:

```
/plan-pipeline-execute plan-user-authentication
```

## Output

```
Setting up worktree: .worktrees/user-authentication
Branch: feature/user-authentication

TDD scaffolding: 2 tasks marked TDD
  ✓ Written failing tests for: auth-token-validation
  ✓ Written failing tests for: refresh-token-rotation
  Committed: "test: failing tests for auth pipeline (TDD)"

Executing Layer 1 (3 tasks, parallel)...
  [agent-1] Implementing: JWT token generation service
  [agent-2] Implementing: User session model
  [agent-3] Implementing: Auth middleware
  ✓ Layer 1 complete. 3 commits.

Drift check: Layer 1... ✓ No drift detected.

Executing Layer 2 (2 tasks, parallel)...
  [agent-4] Implementing: Login endpoint
  [agent-5] Implementing: Refresh endpoint
  ✓ Layer 2 complete. 2 commits.

Quality gate...
  ✓ Lint passed
  ✓ Type check passed
  ✓ Tests: 47 passed, 0 failed

Smoke test...
  ✓ GraphQL introspection: OK
  ✓ POST /api/auth/login: 200
  ✓ POST /api/auth/refresh: 200

Pre-PR docs...
  ✓ PRD reconciled (1 minor deviation noted)
  ✓ Plan archived to docs/plans/completed/

PR created: #142 "user-authentication: JWT auth with refresh token rotation"
CI checks: passed
Merge PR #142? > yes
PR merged (squash). Branch deleted.

Metrics committed. Worktree cleaned.
✅ Feature complete.
```

## When to use

After `/plan-pipeline-validate` confirms all issues are resolved. Never skip validation: executing an unvalidated plan skips the independent review that catches plan issues before code exists.

## Pipeline position

```
/plan-pipeline-ceo-review    → product direction locked
/plan-pipeline-eng-review    → architecture locked
/plan-pipeline-start         → produce implementation plan
/plan-pipeline-validate      → validate before execution
/plan-pipeline-execute       → execute to PR, approved merge ← you are here
```
