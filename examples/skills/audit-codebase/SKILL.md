---
name: audit-codebase
description: Codebase health audit scoring 7 categories with progression plan
argument-hint: "[category ...] (secrets security dependencies structure tests imports ai-patterns)"
effort: medium
disable-model-invocation: true
---

# Codebase health audit

Score your codebase across 7 health categories, identify weak spots, and get a prioritized progression plan. Each category is scored 1-10 with specific, actionable findings.

**Scope**: Full project, or the categories named in the arguments

## Instructions

You are a senior engineering consultant performing a codebase health assessment. Analyze the project across all 7 categories (or a subset if `$ARGUMENTS` specifies categories), score each one, and produce a progression plan.

If `$ARGUMENTS` contains category names (e.g., "secrets security tests"), only audit those categories. Otherwise, audit all 7.

---

### Category 1: Secrets (weight: 15%)

Scan for hardcoded credentials, API keys, and sensitive data in code.

**Never print secret values.** Keep the `cut` filters below so that only `file:line` reaches the transcript. If you open a match to confirm it, report the location and the secret type, and never quote the value.

```bash
# API keys and tokens in code
grep -rn --include='*.js' --include='*.ts' --include='*.py' --include='*.go' --include='*.java' --include='*.rb' --include='*.php' --include='*.yaml' --include='*.yml' --include='*.json' --include='*.toml' --include='*.env' --include='*.cfg' --include='*.ini' --include='*.conf' \
  -iE '(api[_-]?key|apikey|secret[_-]?key|password|passwd|token|bearer)\s*[=:]\s*["'\''"][^"'\'']{8,}' \
  --exclude-dir={node_modules,vendor,.git,dist,build,target,__pycache__,.venv} . 2>/dev/null | cut -d: -f1,2 | head -20

# Known provider patterns
grep -rn -E 'sk-[a-zA-Z0-9]{20,}|ghp_[a-zA-Z0-9]{36}|AKIA[A-Z0-9]{16}|xox[bps]-[a-zA-Z0-9\-]{20,}' \
  --exclude-dir={node_modules,vendor,.git,dist,build,target} . 2>/dev/null | cut -d: -f1,2 | head -10

# .env files committed
find . -name ".env*" -not -name ".env.example" -not -path "*/node_modules/*" -not -path "*/.git/*" -type f 2>/dev/null

# .gitignore coverage
[ -f ".gitignore" ] && {
  for pattern in ".env" "*.pem" "*.key" "*.p12"; do
    grep -q "$pattern" .gitignore 2>/dev/null && echo "OK: $pattern in .gitignore" || echo "MISSING: $pattern not in .gitignore"
  done
}
```

**Scoring:**
- 10: Zero secrets, .gitignore covers all sensitive patterns, .env.example exists
- 7-9: No secrets in code, minor .gitignore gaps
- 4-6: 1-3 potential secrets found (may be false positives), or .env committed
- 1-3: Multiple secrets in code, private keys committed, no .gitignore protection

---

### Category 2: Security (weight: 15%)

Check for OWASP-style vulnerabilities and unsafe patterns.

```bash
# SQL injection patterns
grep -rn --include='*.js' --include='*.ts' --include='*.py' --include='*.java' --include='*.go' --include='*.rb' --include='*.php' \
  -E '(query|execute|exec)\s*\(\s*[`"'\''"].*\+|\$\{|%s|\.format\(' \
  --exclude-dir={node_modules,vendor,.git,dist,build,target,test,__test__} . 2>/dev/null | head -15

# eval/exec usage
grep -rn -E '\b(eval|exec|execSync|Function\(|setTimeout\([^,]*[+`]|setInterval\([^,]*[+`])' \
  --include='*.js' --include='*.ts' --include='*.py' --exclude-dir={node_modules,vendor,.git,dist} . 2>/dev/null | head -10

# Unsafe deserialization
grep -rn -E '(pickle\.loads|yaml\.load\(|JSON\.parse\(.*user|unserialize\()' \
  --exclude-dir={node_modules,vendor,.git,dist} . 2>/dev/null | head -10

# Missing input validation on routes/endpoints
grep -rn -E '(app\.(get|post|put|delete|patch)|router\.(get|post|put|delete))' \
  --include='*.js' --include='*.ts' --exclude-dir={node_modules,.git,dist} . 2>/dev/null | wc -l
```

**Scoring:**
- 10: No injection patterns, no eval/exec, input validation on all endpoints, CSP headers
- 7-9: Minor issues (1-2 eval usages in non-user-facing code)
- 4-6: Some injection patterns, missing validation on several endpoints
- 1-3: Active SQL injection risk, eval with user input, no input sanitization

---

### Category 3: Dependencies (weight: 15%)

Audit package health, known CVEs, and freshness.

```bash
# Report a missing or silent audit tool instead of returning empty output
run_audit() {
  command -v "${1}" >/dev/null 2>&1 || { echo "NOT RUN: ${1} is not installed"; return; }
  out=$("$@" 2>&1); rc=$?
  printf '%s\n' "$out" | tail -20
  echo "'$*' exit status: $rc"
  [ -n "$out" ] || { echo "NOT RUN: '$*' printed nothing"; return; }
  # A non-zero status means findings or a broken run: only a printed result tells them apart
  [ "$rc" -eq 0 ] || printf '%s\n' "$out" | grep -qE '(Found [0-9]+ known vulnerabilit|[0-9]+ vulnerabilit(y|ies) found|affected by [0-9]+ vulnerabilit)' ||
    echo "NOT RUN: '$*' failed without printing a vulnerability result"
}

# Node.js audit
[ -f "package-lock.json" ] && { npm audit --json | jq -e '.metadata.vulnerabilities // empty' || echo "NOT RUN: npm audit returned no vulnerability summary"; }
if [ -f "package.json" ]; then
  out=$(npx --no-install npm-check 2>&1); rc=$?
  printf '%s\n' "$out" | tail -40
  echo "npm-check exit status: $rc"
  # It exits 1 both for findings and for a broken run: look for a printed result
  if printf '%s\n' "$out" | grep -q 'NPM ERR!'; then
    echo "NOT RUN: npm-check hit a registry error, the update check is incomplete"
  elif ! printf '%s\n' "$out" | grep -qE 'Your modules look amazing|npm-check -u'; then
    echo "NOT RUN: npm-check printed no result"
  fi
fi

# Python
[ -f "requirements.txt" ] && run_audit pip-audit -r requirements.txt
[ -f "pyproject.toml" ] && run_audit pip-audit

# Rust
[ -f "Cargo.toml" ] && run_audit cargo audit

# Go
[ -f "go.mod" ] && run_audit govulncheck ./...

# Lockfile presence
for lockfile in package-lock.json yarn.lock pnpm-lock.yaml Cargo.lock go.sum poetry.lock; do
  [ -f "$lockfile" ] && echo "OK: $lockfile exists"
done
[ ! -f "package-lock.json" ] && [ ! -f "yarn.lock" ] && [ ! -f "pnpm-lock.yaml" ] && [ -f "package.json" ] && echo "MISSING: No lockfile for Node.js project"
```

**No result is not a clean result.** Count zero CVEs only when an audit printed a vulnerability result that says so. If a tool shows `NOT RUN`, prints an error instead of a result, or no audit command above covers the project (for example `yarn.lock` or `pnpm-lock.yaml` only), mark Dependencies `NOT RUN` with the reason and give it no score. `npm-check` is not a CVE audit: if only `npm-check` shows `NOT RUN`, keep the score and report freshness and unused packages as unchecked.

**Scoring:**
- 10: Zero CVEs, lockfile present, all dependencies <6 months old
- 7-9: No critical/high CVEs, minor outdated packages
- 4-6: 1-3 high CVEs, or >50% dependencies outdated by a year+
- 1-3: Critical CVEs, no lockfile, abandoned dependencies

---

### Category 4: Structure (weight: 10%)

Evaluate file organization, naming conventions, and module boundaries.

```bash
# File count per top-level directory
for dir in */; do
  [ -d "$dir" ] && [ "$dir" != "node_modules/" ] && [ "$dir" != ".git/" ] && [ "$dir" != "vendor/" ] && \
    echo "$dir: $(find "$dir" -type f -not -path "*/node_modules/*" -not -path "*/.git/*" 2>/dev/null | wc -l) files"
done

# Deeply nested files (complexity indicator)
find . -type f -not -path "*/node_modules/*" -not -path "*/.git/*" -not -path "*/vendor/*" -mindepth 6 2>/dev/null | head -10

# Mixed naming conventions
find . -type f -name "*_*" -not -path "*/node_modules/*" -not -path "*/.git/*" 2>/dev/null | head -5
find . -type f -name "*-*" -not -path "*/node_modules/*" -not -path "*/.git/*" 2>/dev/null | head -5

# Circular dependency indicators (for JS/TS projects)
if [ -f "package.json" ]; then
  out=$(npx --no-install madge --circular --extensions ts,js src/ 2>&1); rc=$?
  printf '%s\n' "$out" | head -30
  echo "madge exit status: $rc"
  # It exits 1 both when it finds cycles and when it fails (no src/, for example)
  if printf '%s\n' "$out" | grep -qE 'Processed 0 files' ||
    ! printf '%s\n' "$out" | grep -qE 'No circular dependency found|Found [0-9]+ circular dependenc'; then
    echo "NOT RUN: madge checked no files or printed no result"
  fi
fi
```

If `madge` shows `NOT RUN`, report circular dependencies as unchecked, not as absent.

**Scoring:**
- 10: Clear module boundaries, consistent naming, no circular deps, flat hierarchy
- 7-9: Good structure with minor inconsistencies
- 4-6: Mixed conventions, some circular deps, unclear module boundaries
- 1-3: No clear structure, deeply nested files, widespread circular deps

---

### Category 5: Tests (weight: 15%)

Assess test coverage, test quality, and testing practices.

```bash
# Test file count vs source file count
TEST_COUNT=$(find . -type f \( -name "*.test.*" -o -name "*.spec.*" -o -name "test_*" -o -path "*/test/*" -o -path "*/__tests__/*" \) \
  -not -path "*/node_modules/*" -not -path "*/.git/*" 2>/dev/null | wc -l)
SRC_COUNT=$(find . -type f \( -name "*.ts" -o -name "*.js" -o -name "*.py" -o -name "*.go" -o -name "*.java" \) \
  -not -name "*.test.*" -not -name "*.spec.*" -not -name "test_*" \
  -not -path "*/node_modules/*" -not -path "*/.git/*" -not -path "*/dist/*" 2>/dev/null | wc -l)
echo "Test files: $TEST_COUNT | Source files: $SRC_COUNT | Ratio: $(echo "scale=2; $TEST_COUNT / ($SRC_COUNT + 1)" | bc)"

# Coverage config presence
for cfg in jest.config.* vitest.config.* .nycrc .coveragerc pytest.ini setup.cfg; do
  [ -f "$cfg" ] && echo "OK: $cfg exists"
done

# Coverage report (if available)
[ -d "coverage" ] && [ -f "coverage/coverage-summary.json" ] && cat coverage/coverage-summary.json | jq '.total' 2>/dev/null

# Snapshot test count (potential maintenance burden)
find . -name "*.snap" -not -path "*/node_modules/*" 2>/dev/null | wc -l
```

**Scoring:**
- 10: >0.8 test ratio, coverage >80%, CI runs tests, no stale snapshots
- 7-9: >0.5 test ratio, coverage >60%, coverage config present
- 4-6: Some tests exist but gaps are obvious, no coverage tracking
- 1-3: <0.2 test ratio or no tests at all

---

### Category 6: Imports (weight: 10%)

Check for unused imports, circular dependencies, and type coverage.

```bash
# Unused imports (TypeScript/JavaScript)
# (strict mode does not report unused code; the two noUnused flags do)
if [ -f "tsconfig.json" ]; then
  out=$(npx --no-install tsc --noEmit --noUnusedLocals --noUnusedParameters 2>&1); rc=$?
  echo "tsc exit status: $rc"
  if [ "$rc" -ne 0 ] && ! printf '%s\n' "$out" | grep -q 'error TS'; then
    echo "NOT RUN: $out"
  else
    unused='error TS(6133|6138|6192|6196|6198|6199|6205)'
    echo "Unused declarations: $(printf '%s\n' "$out" | grep -cE "$unused")"
    printf '%s\n' "$out" | grep -E "$unused" | head -10
    echo "Other compiler errors:"
    printf '%s\n' "$out" | grep 'error TS' | grep -vE "$unused" | head -10
  fi
fi

# TypeScript strict mode
[ -f "tsconfig.json" ] && grep -E '"strict"|"noImplicitAny"|"strictNullChecks"' tsconfig.json 2>/dev/null

# Python unused imports
if [ -f "pyproject.toml" ] || [ -f "setup.py" ]; then
  out=$(python3 -m pyflakes . 2>&1); rc=$?
  echo "pyflakes exit status: $rc"
  if [ "$rc" -ne 0 ] && ! printf '%s\n' "$out" | grep -qE '^[^:]+:[0-9]+:'; then
    echo "NOT RUN: $out"
  else
    echo "Unused imports: $(printf '%s\n' "$out" | grep -c 'imported but unused')"
    printf '%s\n' "$out" | grep 'imported but unused' | head -10
    echo "Other pyflakes output:"
    printf '%s\n' "$out" | grep -v 'imported but unused' | head -10
  fi
fi

# Wildcard imports (code smell)
grep -rn 'import \*' --include='*.py' --include='*.ts' --include='*.js' --exclude-dir={node_modules,vendor,.git} . 2>/dev/null | head -10
```

If `tsc` shows `NOT RUN`, or the other errors show that it could not load the project (configuration errors, no input files), the unused count means nothing: mark Imports `NOT RUN`. Do the same for Python code when `pyflakes` shows `NOT RUN`, and report files it could not parse. A `tsconfig.json` that only holds `references` checks no files; run the command with `-p` on each referenced config.

**Scoring:**
- 10: Zero unused imports, TypeScript strict mode, no wildcard imports
- 7-9: <5 unused imports, strict mode enabled with minor gaps
- 4-6: 5-20 unused imports, no strict mode, some wildcard imports
- 1-3: >20 unused imports, widespread wildcard imports, no type checking

---

### Category 7: AI patterns (weight: 20%)

Evaluate Claude Code configuration maturity and AI-assisted development readiness.

```bash
# CLAUDE.md presence and quality
[ -f "CLAUDE.md" ] && echo "OK: CLAUDE.md exists ($(wc -l < CLAUDE.md) lines)" || echo "MISSING: No CLAUDE.md"
[ -f ".claude/settings.json" ] && echo "OK: .claude/settings.json exists" || echo "MISSING: No .claude/settings.json"

# Skills and legacy commands (a skill is .claude/skills/<name>/SKILL.md)
SKILLS=$(find .claude/skills -maxdepth 2 -name "SKILL.md" 2>/dev/null | wc -l)
echo "Skills: $SKILLS"
COMMANDS=$(find .claude/commands -name "*.md" 2>/dev/null | wc -l)
echo "Legacy commands: $COMMANDS"

# Hooks
HOOKS_CFG=$(grep -c "hooks" .claude/settings.json 2>/dev/null || echo "0")
echo "Hook configurations: $HOOKS_CFG"

# Rules files
RULES=$(find .claude/rules -name "*.md" 2>/dev/null | wc -l)
echo "Rule files: $RULES"

# Agents
AGENTS=$(find .claude/agents -name "*.md" 2>/dev/null | wc -l)
echo "Agent definitions: $AGENTS"

# .gitignore for AI artifacts
grep -q "claude" .gitignore 2>/dev/null && echo "OK: Claude patterns in .gitignore" || echo "INFO: No Claude patterns in .gitignore"
```

**Scoring:**
- 10: CLAUDE.md with conventions, hooks configured, skills, rules, agents
- 7-9: CLAUDE.md exists with project context, some skills or rules
- 4-6: Basic CLAUDE.md, no hooks or skills
- 1-3: No CLAUDE.md or empty CLAUDE.md

---

## Scoring & report

### Overall score calculation

```
Overall = (Secrets * 0.15) + (Security * 0.15) + (Dependencies * 0.15) +
          (Structure * 0.10) + (Tests * 0.15) + (Imports * 0.10) +
          (AI Patterns * 0.20)
```

Round to one decimal place.

A category marked `NOT RUN` has no score. Leave it out, divide the weighted sum by the total weight of the scored categories, and label the overall score as partial, naming the missing categories.

### Output format

```markdown
## Codebase Health Audit

**Project**: [directory name]
**Date**: [timestamp]
**Categories audited**: [all 7 or filtered subset]

### Overall Score: [X.X] / 10

| Category | Score | Weight | Weighted | Key Finding |
|----------|-------|--------|----------|-------------|
| Secrets | X/10 | 15% | X.XX | [one-line summary] |
| Security | X/10 | 15% | X.XX | [one-line summary] |
| Dependencies | X/10 | 15% | X.XX | [one-line summary] |
| Structure | X/10 | 10% | X.XX | [one-line summary] |
| Tests | X/10 | 15% | X.XX | [one-line summary] |
| Imports | X/10 | 10% | X.XX | [one-line summary] |
| AI Patterns | X/10 | 20% | X.XX | [one-line summary] |
| **Overall** | | **100%** | **X.XX** | |

### Detailed Findings

#### 🔴 Critical (fix immediately)
- [Finding with file:line reference and concrete fix]

#### 🟡 Warning (fix this week)
- [Finding with context and suggested approach]

#### 🟢 Info (nice to improve)
- [Observation with optional suggestion]

### Progression Plan

[Based on overall score, show the appropriate tier]

#### Tier 1: Foundation (current score <5, target: 5)
Focus on eliminating critical risks before anything else.

| Priority | Action | Category | Impact | Effort |
|----------|--------|----------|--------|--------|
| 1 | [specific action] | [category] | [score gain] | [time estimate] |
| 2 | [specific action] | [category] | [score gain] | [time estimate] |
| ... | | | | |

#### Tier 2: Solid (current score 5-7, target: 8)
Build reliable practices on top of the foundation.

| Priority | Action | Category | Impact | Effort |
|----------|--------|----------|--------|--------|
| 1 | [specific action] | [category] | [score gain] | [time estimate] |
| ... | | | | |

#### Tier 3: Excellent (current score 8+, target: 10)
Polish and optimize for maximum team velocity.

| Priority | Action | Category | Impact | Effort |
|----------|--------|----------|--------|--------|
| 1 | [specific action] | [category] | [score gain] | [time estimate] |
| ... | | | | |

### Quick Wins (< 30 minutes each)
1. [Action that improves score with minimal effort]
2. [...]
3. [...]
```

### Severity split

Approximately 70% of findings should be automatable (scripts, linters, CI checks can detect them). Flag the remaining 30% as requiring human judgment, and explain why automation falls short for those cases.

---

**Sources**:
- Variant Systems codebase analyzer plugin (variantsystems.io, Feb 2026): 7-category analysis framework
- OWASP Top 10 (2021): Security category patterns
- Claude Code Security Hardening Guide: AI Patterns category baseline

$ARGUMENTS
