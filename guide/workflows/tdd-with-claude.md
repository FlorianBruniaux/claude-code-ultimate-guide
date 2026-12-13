---
title: "TDD with Claude Code"
description: "Test-Driven Development workflow with explicit prompting for red-green-refactor cycles"
tags: [workflow, tdd, testing]
---

# TDD with Claude Code

> **Confidence**: Tier 1, based on official Anthropic best practices and extensive community validation.

Test-Driven Development with Claude requires explicit prompting. Claude naturally writes implementation first, then tests. TDD requires the inverse.

---

## Table of contents

1. [TL;DR](#tldr)
2. [The Problem](#the-problem)
3. [Setup](#setup)
4. [The Red-Green-Refactor Cycle](#the-red-green-refactor-cycle)
5. [Integration with Claude Code Features](#integration-with-claude-code-features)
6. [Anti-Patterns](#anti-patterns)
7. [Advanced Patterns](#advanced-patterns)
8. [See Also](#see-also)

---

## TL;DR

```
Red → Green → Refactor

But you MUST prompt Claude explicitly:
"Write a FAILING test for [feature]. Do NOT write implementation yet."
```

---

## The problem

Without explicit instruction, Claude will:
1. Write implementation code
2. Then write tests that pass against that implementation

This defeats TDD's purpose: tests should drive design, not validate existing code.

---

## Setup

### CLAUDE.md Configuration

Add to your project's CLAUDE.md:

```markdown
## Testing Conventions

### TDD Workflow
- Always write failing tests BEFORE implementation
- Use AAA pattern: Arrange-Act-Assert
- One assertion per test when possible
- Test names describe behavior: "should_return_empty_when_no_items"

### Test-First Rules
- When I ask for a feature, write tests first
- Tests should FAIL initially (no implementation exists)
- Only after tests are written, implement minimal code to pass
```

### Hook for auto-run tests (optional)

Create `.claude/hooks/test-on-save.sh`:

```bash
#!/bin/bash
# Auto-run tests when test files change
if [[ "$1" == *test* ]] || [[ "$1" == *spec* ]]; then
  npm test --watchAll=false 2>&1 | head -20
fi
```

---

## The red-green-refactor cycle

### Phase 1: Red (write failing test)

**Prompt**:
```
Write a failing test for [feature description].
Do NOT write the implementation yet.
The test should fail because the function/method doesn't exist.
```

**Example**:
```
Write a failing test for a function that calculates the total price
of items in a cart, applying a 10% discount if total exceeds $100.
Do NOT implement the function yet.
```

**Expected Claude behavior**:
- Creates test file with test cases
- Tests reference function that doesn't exist
- Running tests would fail with "function not defined" or similar

**Verification**:
```bash
npm test  # Should fail with "calculateCartTotal is not defined"
```

### Phase 2: Green (minimal implementation)

**Prompt**:
```
Now implement the minimum code to make these tests pass.
Only write enough code to pass the current tests, nothing more.
```

**Expected Claude behavior**:
- Creates implementation file
- Writes minimal code to satisfy tests
- Avoids over-engineering

**Verification**:
```bash
npm test  # Should pass
```

### Phase 3: Refactor (clean up)

**Prompt**:
```
Refactor the implementation to improve code quality.
Tests must stay green after refactoring.
Focus on: [readability / performance / removing duplication]
```

**Expected Claude behavior**:
- Improves code without changing behavior
- Runs tests to verify they still pass
- Documents any significant changes

---

## Integration with Claude Code features

### With TodoWrite

Track TDD phases in your task list:

```
User: "Implement user authentication with TDD"

Claude creates todos:
- [ ] RED: Write failing tests for login
- [ ] GREEN: Implement login to pass tests
- [ ] REFACTOR: Clean up login implementation
- [ ] RED: Write failing tests for logout
- [ ] GREEN: Implement logout
- [ ] REFACTOR: Clean up
```

### With plan mode

Use planning for test strategy:

```
[Press Shift+Tab to enter Plan Mode]

I need to implement a shopping cart with TDD.
Plan the test cases before we start writing any code.
```

Claude will explore codebase in read-only mode, then propose test plan before any implementation.

### With hooks

Auto-run tests after edits using a PostToolUse hook:

```json
// In .claude/settings.json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "npm test --watchAll=false 2>&1 | head -20"
          }
        ]
      }
    ]
  }
}
```

### With sub-agents

Delegate test writing to scope-focused agent:

```
Use the test-writer agent to create comprehensive tests for
the UserService class, covering all edge cases.
Then I'll implement to pass those tests.
```

---

## Anti-patterns

### The verification gap

The Verification Gap is the failure mode where an agent reports a feature complete before the verification suite confirms it. It is the most common reliability failure in multi-session agent work, and it is entirely preventable with the right harness design.

Three observable symptoms: the agent prints a success message before any test command runs; tests run but stderr is discarded or not read; only unit tests pass when the acceptance criteria specified end-to-end behavior.

The fix is a three-layer verification stack that must all pass before any feature is marked `passing` in the feature list:

1. **Lint**: syntax and style checks (fastest, catches obvious errors before running tests)
2. **Unit and integration tests**: functional correctness of individual components
3. **End-to-end tests**: behavioral contract as seen by a user or external caller

Each layer catches a different class of failure. Unit tests can pass while component boundaries break. End-to-end tests surface state propagation errors and lifecycle issues that unit tests cannot see. Skipping any layer leaves a gap.

The independent evaluator principle: the agent that writes the code must not be the same invocation that certifies it done. This is not about distrust of the model; it is about how context affects evaluation. An agent that just spent two hours building a feature interprets ambiguous output charitably. A PostToolUse hook or a second agent reading the exit code independently does not. The hook in `examples/hooks/bash/verification-gate.sh` implements this pattern.

Anthropic documented this failure in their harness design research: in a bare run (no harness), their agent reported the game editor complete after 20 minutes. Nothing worked. With an independent evaluator added to the harness, the same model ran for 6 hours and delivered a functional result. (Source: [https://www.anthropic.com/engineering/harness-design-long-running-apps](https://www.anthropic.com/engineering/harness-design-long-running-apps))

The WIP=1 rule connects here: keeping only one feature `active` at a time means the verification gap, when it occurs, affects one feature, not several simultaneously.

### What NOT to do

| Anti-Pattern | Why It's Wrong | Correct Approach |
|--------------|----------------|------------------|
| "Write tests for this feature" | Claude implements first | "Write FAILING tests that don't exist yet" |
| "Add tests and implementation" | Loses test-first benefit | Separate into two prompts |
| "Make sure tests pass" | Encourages implementation-first | "Write tests, then implement minimally" |
| Skipping refactor phase | Accumulates technical debt | Always refactor after green |
| Multiple features at once | Loses focus | One feature per TDD cycle |

### Common mistakes

**Mistake**: Asking Claude to "test" existing code.
```
# Wrong
"Write tests for the existing calculateTotal function"

# Right
"Write tests for calculateTotal behavior, assuming function doesn't exist.
Then we'll verify the existing implementation passes."
```

**Mistake**: Combining red and green phases.
```
# Wrong
"Implement calculateTotal with tests"

# Right
"Write failing tests for calculateTotal. Stop there."
[After tests written]
"Now implement to pass those tests."
```

---

## Advanced patterns

### Property-based testing

```
Write property-based tests for the sort function.
Properties to test:
- Output length equals input length
- All input elements exist in output
- Output is ordered
Use fast-check or similar library.
```

### Mutation testing

```
After tests pass, run mutation testing to find weak spots.
Identify tests that don't catch mutations.
```

> **Going further**: JiTTesting applies mutation testing automatically at PR time: LLM-generated, ephemeral, zero maintenance. Meta deployed this at scale with 4x regression catch improvement over traditional tests. See [Just-in-Time Catching Test Generation at Meta](https://arxiv.org/abs/2601.22832). For a workflow to apply with Claude Code, see [the red-green-refactor cycle](#the-red-green-refactor-cycle).

### TDD with legacy code

```
I need to refactor legacyFunction.
First, write characterization tests that capture current behavior.
Then we'll refactor with confidence.
```

Characterization tests pin what the code does today, not what it should do. Keep the odd outputs: in an old system, some of that behavior is what other teams or the business depend on, and an agent will happily "fix" it behind a green suite.

Do not let the session that will change the code be the only author of the tests that judge the change. It then writes a suite that encodes the implementation it is about to invent. Pin the behavior in a separate session, in a separate commit reviewed before the refactor starts, or have a person write the tests; then start the refactor in a fresh session that is told the characterization tests are read-only:

```
The tests in tests/characterization/ are read-only.
Refactor legacyFunction until they pass. If a test looks wrong,
stop and report it instead of editing it.
```

A `PreToolUse` hook matching `Edit|Write` can reject those native file-tool calls. It does not cover writes made through Bash, another tool or an external process. Protect the evaluator's files with permissions or isolation that cover the actual execution paths, or keep acceptance tests in a separate evaluator the implementing agent cannot change. Test both a native edit and a shell write, as well as an allowed change, before claiming the boundary works. The [hooks reference](https://code.claude.com/docs/en/hooks#matcher-patterns) defines tool matching; the [Bash sandbox](../security/sandbox-native.md) has a separate scope. Source: Addy Osmani, [Brownfield Agentic Engineering](https://addyo.substack.com/p/brownfield-agentic-engineering) (September 2026); for zones and migration completeness in legacy codebases, see [Legacy Codebase Modernization](../ultimate-guide.md#921-legacy-codebase-modernization).

#### Find a seam before you write the first test

Characterization tests assume you can run the code in a test harness. Legacy code often refuses: it opens an SMTP connection, reads the clock or hits the database from inside the function you want to pin. Michael Feathers' answer in *Working Effectively with Legacy Code* (2004, chapter 4) is the **seam**: "a place where you can alter behavior in your program without editing in that place". Every seam has an **enabling point**, the place where you decide which behavior runs. Feathers names three kinds:

| Seam | Enabling point | Typical use |
|------|----------------|-------------|
| Object seam | Where the object is created or passed in (constructor, parameter, factory) | First choice in object-oriented code |
| Link seam | Outside the code: classpath, linker, module resolution (`jest.mock()` is the closest JavaScript equivalent) | Hard-wired imports you would rather not edit |
| Preprocessing seam | Macros and compiler flags | C and C++ |

Seam and enabling point both work as [semantic anchors](../ultimate-guide.md#29-semantic-anchors): Claude knows the book, so naming them gets you a structured answer instead of a generic "add some mocks".

Once you have a seam, pick the test double by what the test needs from the dependency. Gerard Meszaros' *xUnit Test Patterns* (2007) names five; the [TDD skill's table](../../examples/skills/tdd-workflow/SKILL.md#test-doubles) lists four of them:

| Double | Use it when the test needs to... |
|--------|----------------------------------|
| Dummy | Fill a parameter the code path never uses |
| Stub | Control an indirect input (what a dependency returns: the current time, an error) |
| Spy | Record indirect outputs and assert on them afterwards |
| Mock | Verify indirect outputs against expectations set up front |
| Fake | Replace a heavy dependency with a working lightweight one (in-memory repository) |

Feathers gives two reasons to break a dependency: *sensing* (you cannot see what the code did) and *separation* (you cannot run the code at all). As a rule of thumb, sensing calls for a spy or mock, separation for a stub, fake or dummy. Watch the vocabulary: Feathers calls his sensing double a "fake object"; in Meszaros' terms it is a spy. For characterization tests a spy usually beats a mock: you record what the code does today instead of prescribing it.

**One example, end to end.** This function cannot run in a test: it sends real mail and reads the real clock.

```ts
// src/billing/reminders.ts (before)
export function sendOverdueReminders(invoices: Invoice[]) {
  const mailer = new SmtpMailer(process.env.SMTP_HOST);
  const today = new Date();
  for (const inv of invoices) {
    if (!inv.paid && inv.dueDate < today) {
      mailer.send(inv.customerEmail, `Invoice ${inv.id} is overdue`);
    }
  }
}
```

1. Ask for the analysis before any edit:

   ```
   Find the seams in sendOverdueReminders (Feathers, Working Effectively
   with Legacy Code). For each dependency that blocks a unit test, name the
   seam type and its enabling point, and say whether the test needs sensing
   or separation. Then pick a test double from Meszaros' taxonomy and justify
   it in one line. Do not change any code yet.
   ```

   Expect: neither dependency has a seam yet, because both are created inside the function. The clock is an indirect input (stub), the mailer an indirect output to sense (spy).

2. Let Claude make the smallest change that creates the seams, nothing else:

   ```
   Create the two object seams with Parameterize Method. Keep the current
   behavior as default arguments so no production caller changes.
   No other edits.
   ```

   ```ts
   type Mailer = Pick<SmtpMailer, 'send'>;

   export function sendOverdueReminders(
     invoices: Invoice[],
     mailer: Mailer = new SmtpMailer(process.env.SMTP_HOST),
     now: () => Date = () => new Date(),
   ) {
     const today = now();
     // loop unchanged; only the two local declarations moved into the signature
   }
   ```

   No test protects this edit yet, so the diff must be trivially reviewable: the signature, one changed line, one deleted line.

3. Pin the behavior through the seams, in a separate session as described above:

   ```ts
   const now = () => new Date('2026-03-10T09:00:00Z');  // stub

   function sentTo(dueDate: string): string[] {
     const sent: string[] = [];
     const spy: Mailer = { send: (to) => { sent.push(to); } };
     const inv = invoice({ dueDate: new Date(dueDate), paid: false });  // test data builder
     sendOverdueReminders([inv], spy, now);
     return sent;
   }

   it('reminds on the due date itself, not only after it', () => {
     expect(sentTo('2026-03-10T00:00:00Z')).toHaveLength(1);
   });

   it('does not remind before the due date', () => {
     expect(sentTo('2026-03-11T00:00:00Z')).toEqual([]);
   });
   ```

   The first test records an oddity worth keeping: due dates carry no time of day, so `dueDate < today` is true at any moment on the due date itself.

4. Check the result before trusting it:
   - Drop the `now` argument from the tests: the second one must go red, or the clock seam is not in use.
   - Change the comparison to whole days (`inv.dueDate.toISOString().slice(0, 10) < today.toISOString().slice(0, 10)`), the "fix" an agent might make: the first test must go red. If it stays green, it pins nothing. Compare in UTC, as here; local-time date getters make the result depend on the machine's time zone.

---

### Contract-generated clients and simulated services

For an API change, version the contract, generate a client with an existing tool, and exercise errors, latency and optional fields with shared mocks. Then verify authentication and behavior with the real service before calling the integration complete. The [contract-first workflow](./contract-first-agent-development.md) separates deterministic generation, simulated tests and provider verification, with a runnable local teaching example.

## Example session

### User request
```
Implement a URL shortener service with TDD.
```

### Phase 1: Red
```
Let's use TDD. First, write failing tests for:
1. Shortening a URL returns a short code
2. Retrieving a short code returns original URL
3. Invalid URLs are rejected
4. Expired links return error

Do NOT implement anything yet.
```

### Phase 2: Green
```
Tests are written and failing. Now implement the minimum
code to make them pass. Use an in-memory store for now.
```

### Phase 3: Refactor
```
Tests pass. Now refactor:
- Extract URL validation to separate function
- Add proper error types
- Improve variable names

Run tests after each change to ensure they stay green.
```

---

## See also

- [AI Design Patterns: Template Method](../core/ai-design-patterns.md#template-method): a skill that lists the steps, with a Stop hook that checks the last one
- [../core/methodologies.md](../core/methodologies.md): full methodology reference
- [Tight Feedback Loops](../ultimate-guide.md): Section 9.5
- [examples/skills/tdd-workflow/SKILL.md](../../examples/skills/tdd-workflow/SKILL.md): TDD skill template
- [Anthropic Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)
- [task-management.md](./task-management.md): track TDD cycles across sessions with Tasks API
- [Superpowers](https://github.com/obra/superpowers): plugin suite that enforces TDD as a mandatory gate, code written before a failing test exists gets deleted and redone from scratch. Stricter enforcement than manual prompting.
- [TDD with Claude Code](https://www.florian.bruniaux.com/guides/tdd-with-claude-code/): a separate hands-on guide to the same workflow
