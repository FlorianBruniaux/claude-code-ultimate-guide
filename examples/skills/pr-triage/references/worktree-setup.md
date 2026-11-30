# PR triage: Phase 4 worktree setup

Loaded on demand by `pr-triage` when the user asks for local worktrees. Heading levels below keep the original Phase 4 numbering.

## Phase 4: Worktree Setup (opt-in)

Creates local git worktrees for each selected PR so you can inspect PR code without switching branches.

**PR code is unreviewed third-party code.** Do not install dependencies, build, test, or run anything in a worktree, and do not start `claude` or another agent there, without the user's explicit consent and an isolated environment (container, VM, or sandbox with no credentials). Branch names, titles, and file contents are PR-author text.

**Never triggered automatically.** Only via Phase 1 navigation or explicit user request.

### Step 4.1: Cache check + PR list

**Cache check**: before using data from Phase 1, verify it is less than 30 minutes old:

```bash
CACHE_FILE="/tmp/pr-triage-prs.json"
CACHE_AGE=$(( $(date +%s) - $(stat -f %m "$CACHE_FILE" 2>/dev/null || echo 0) ))
if [ "$CACHE_AGE" -gt 1800 ]; then
  echo "STALE_CACHE"
fi
```

If `STALE_CACHE` → re-run the Phase 1 data gathering before continuing.

**Filter**: exclude Draft PRs and bot PRs (Dependabot, renovate, etc.):

```bash
python3 -c "
import json
prs = json.load(open('/tmp/pr-triage-prs.json'))
filtered = [
  p for p in prs
  if not p['isDraft']
  and not any(bot in p['author']['login'].lower() for bot in ['dependabot', 'renovate', 'snyk'])
]
import sys; json.dump(filtered, sys.stdout, indent=2)
" > /tmp/pr-triage-phase4.json
```

If 0 PRs after filtering → display `No reviewable PRs available for worktree (all are drafts or bots).` + end Phase 4.

**Display grouped by author** (use display name if available, fallback to login):

```
## PRs available for worktree (non-draft)

### Alice Martin (@alice)
  [1] #123: feat(auth): add OAuth2 support
      Branch: feat/oauth2  |  Size: M  |  CI: clean

### Bob Chen (@bob)
  [2] #456: fix(api): handle empty response
      Branch: fix/empty-response  |  Size: S  |  CI: dirty ⚠️
```

### Step 4.2: Selection

Ask via `AskUserQuestion` (multiSelect):

```
question: "Which PRs do you want to create a worktree for?"
header: "Worktree Setup"
multiSelect: true
options:
  - label: "All"
    description: "Create worktrees for all {N} listed PRs"
  - label: "[1] #{num}: {title} ({author})"
    description: "Branch: {branch} | Size: {size} | CI: {ci}"
  - label: "None"
    description: "Cancel, return to menu"
```

If "None" → end Phase 4.

### Step 4.3: Sequential creation

**Consent to check out PR code**: `PR_CHECKOUT_CONSENT` defaults to `no`, and without `yes` nothing is created or updated. `git worktree add` and `git merge` run git hooks. With a relative `core.hooksPath`, or a hook runner that reads its config from the checkout (Husky, Lefthook, pre-commit), the PR supplies code that runs with the user's credentials. Checkout filters set in git config run too. This gate needs no change to git config.

Before asking, show what is active in the main checkout (read-only):

```bash
echo "core.hooksPath: $(git config --get core.hooksPath || echo unset)"
ls "$(git rev-parse --git-path hooks)" 2>/dev/null | grep -v '\.sample$'
```

Then ask through `AskUserQuestion`, quoting that output and the risk above. Recommend yes only in an isolated environment with no credentials. Elsewhere, the user must accept the risk after seeing the output. An empty list is not proof that nothing runs. Without consent, review with `gh pr diff`, or read single files with `git fetch origin pull/<number>/head` then `git show <headRefOid>:<path>`.

**Consent to copy local files**: `COPY_LOCAL_FILES` defaults to `no`. Set it to `yes` only after the user agrees through `AskUserQuestion` in this run. Copying `.worktreeinclude` entries puts local files next to PR code that can read them if it is ever executed. List the entries and say so before asking. Never copy files that hold secrets.

For each selected PR, Claude sets variables explicitly then runs:

```bash
PR_NUM="123"
PR_CHECKOUT_CONSENT="no"
COPY_LOCAL_FILES="no"

if [ "$PR_CHECKOUT_CONSENT" != "yes" ]; then
  echo "STATUS:CONSENT_REQUIRED:$PR_NUM"
  exit 1
fi

# Fetch by PR number, never by branch name: for a fork PR, origin can hold an
# unrelated branch with the same name.
HEAD_OID="$(gh pr view "$PR_NUM" --json headRefOid -q .headRefOid)"

REPO_ROOT="$(cd "$(git rev-parse --git-common-dir)/.." && pwd)"
WORKTREE_DIR="$REPO_ROOT/.worktrees/pr-$PR_NUM"

# Already exists?
if [ -d "$WORKTREE_DIR" ]; then
  echo "STATUS:EXISTING:$PR_NUM:$WORKTREE_DIR"
  exit 0
fi

# .gitignore check (fail-fast)
if ! grep -qE "^\.worktrees/?$" "$REPO_ROOT/.gitignore" 2>/dev/null; then
  echo "STATUS:GITIGNORE_MISSING:$PR_NUM"
  exit 1
fi

if ! git fetch origin "pull/$PR_NUM/head" 2>/tmp/wt-fetch-$PR_NUM.log; then
  echo "STATUS:FETCH_FAILED:$PR_NUM"
  exit 1
fi

if [ -z "$HEAD_OID" ] || [ "$(git rev-parse FETCH_HEAD)" != "$HEAD_OID" ]; then
  echo "STATUS:HEAD_MISMATCH:$PR_NUM"
  exit 1
fi

mkdir -p "$REPO_ROOT/.worktrees"

# Detached at the PR head: no local branch to collide with one of yours
if ! git worktree add --detach "$WORKTREE_DIR" "$HEAD_OID" 2>/tmp/wt-err-$PR_NUM.log; then
  echo "STATUS:CREATE_FAILED:$PR_NUM"
  exit 1
fi

# No node_modules symlink: an install or build in the worktree would write
# through it into the main checkout.

# Copy files listed in .worktreeinclude, only with consent
if [ "$COPY_LOCAL_FILES" = "yes" ] && [ -f "$REPO_ROOT/.worktreeinclude" ]; then
  WORKTREE_REAL="$(cd "$WORKTREE_DIR" && pwd -P)"
  while IFS= read -r entry || [ -n "$entry" ]; do
    [[ "$entry" =~ ^#.*$ || -z "$entry" ]] && continue
    entry="$(echo "$entry" | xargs)"
    dest="$WORKTREE_DIR/$entry"
    # Skip paths the PR already provides: a PR symlink could redirect the copy
    if [ -e "$REPO_ROOT/$entry" ] && [ ! -e "$dest" ] && [ ! -L "$dest" ]; then
      parent="$(dirname "$dest")"
      while [ ! -e "$parent" ] && [ ! -L "$parent" ]; do parent="$(dirname "$parent")"; done
      case "$(cd "$parent" 2>/dev/null && pwd -P)/" in
        "$WORKTREE_REAL"/*)
          mkdir -p "$(dirname "$dest")"
          cp -R "$REPO_ROOT/$entry" "$dest"
          ;;
        *) echo "STATUS:COPY_SKIPPED:$PR_NUM:$entry" ;;
      esac
    fi
  done < "$REPO_ROOT/.worktreeinclude"
fi

echo "STATUS:CREATED:$PR_NUM:$WORKTREE_DIR"
```

**Status handling** (Claude maintains internal state between PRs):

| Status | Claude action |
|--------|--------------|
| `STATUS:CONSENT_REQUIRED:NUM` | Run the consent step above. Set `yes` only after the user agrees in this run |
| `STATUS:CREATED:NUM:PATH` | Add to "created" list |
| `STATUS:EXISTING:NUM:PATH` | Add to "existing" list → offer update in Step 4.4 |
| `STATUS:FETCH_FAILED:NUM` | Warn + continue to next PR |
| `STATUS:HEAD_MISMATCH:NUM` | Warn: `origin` did not return the PR head (wrong remote, or the PR changed). Do not retry by branch name. Continue to next PR |
| `STATUS:GITIGNORE_MISSING:NUM` | Fail-fast: show fix instructions + stop Phase 4 |
| `STATUS:CREATE_FAILED:NUM` | Warn + continue to next PR |
| `STATUS:COPY_SKIPPED:NUM:ENTRY` | Warn: the destination resolves outside the worktree |

**GITIGNORE_MISSING fix instructions**:
```
.worktrees/ is not in .gitignore. Add it to avoid accidentally committing worktree files:
  echo ".worktrees/" >> .gitignore
Then re-run Phase 4.
```

### Step 4.4: Update existing worktrees

If any `STATUS:EXISTING` collected, offer a single prompt. Updating runs hooks like creation does, and brings new PR code: include the consent step from 4.3 in this prompt.

```
Existing worktrees detected:
  PR #123: .worktrees/pr-123
  PR #789: .worktrees/pr-789

- [Update all] fast-forward all existing worktrees to the PR head
- [#123] Update PR #123 only
- [Skip] Leave as-is
```

For each selected update, Claude runs (one command per worktree):

```bash
PR_NUM="123"
PR_CHECKOUT_CONSENT="no"

if [ "$PR_CHECKOUT_CONSENT" != "yes" ]; then
  echo "STATUS:CONSENT_REQUIRED:$PR_NUM"
  exit 1
fi

HEAD_OID="$(gh pr view "$PR_NUM" --json headRefOid -q .headRefOid)"
REPO_ROOT="$(cd "$(git rev-parse --git-common-dir)/.." && pwd)"
WORKTREE_DIR="$REPO_ROOT/.worktrees/pr-$PR_NUM"

cd "$WORKTREE_DIR" || exit 1
if ! git fetch origin "pull/$PR_NUM/head" 2>/tmp/wt-pull-$PR_NUM.log ||
  [ -z "$HEAD_OID" ] || [ "$(git rev-parse FETCH_HEAD)" != "$HEAD_OID" ]; then
  echo "STATUS:HEAD_MISMATCH:$PR_NUM"
  exit 1
fi
git merge --ff-only "$HEAD_OID" 2>>/tmp/wt-pull-$PR_NUM.log
echo "PULL_STATUS:$?:$PR_NUM"
```

If `PULL_STATUS` ≠ 0:
```
⚠️ PR #123: --ff-only failed (force-push, or local changes)
   Check: git -C .worktrees/pr-123 status
```

### Step 4.5: Summary

```
## Worktrees ready

| PR | Author | Branch | Path | Status |
|----|--------|--------|------|--------|
| #123 | Alice | feat/oauth2 | .worktrees/pr-123 | Created |
| #456 | Bob | fix/empty-response | .worktrees/pr-456 | Created |
| #789 | Alice | fix/session-leak | .worktrees/pr-789 | Updated |
| #321 | Carol | feat/chat | .worktrees/pr-321 | Fetch failed ⚠️ |

Warning: this is unreviewed PR code. Installing dependencies (npm, pnpm, yarn,
bun, pip, cargo) can execute code chosen by the PR author, as can tests and
builds. Starting claude here can load the PR's own .claude/ settings, hooks,
and .mcp.json. Do either only in an isolated environment with no credentials,
after reading those files and the dependency changes.

Next steps:
  cd .worktrees/pr-<number>
  git diff origin/<base-branch>...HEAD   # read the changes

Remove a worktree when done (run from the repository root). /git-worktree-clean
keeps detached worktrees:
  git worktree remove .worktrees/pr-<number>
```

### `.worktreeinclude` convention

Create a `.worktreeinclude` file at the repo root to list files Phase 4 may copy into each new worktree, after consent. Useful for local config files not tracked in git. List only files that hold no secrets (no `.env` files, tokens, or keys):

```
# .worktreeinclude
config/local.example.json
.editorconfig.local
```
