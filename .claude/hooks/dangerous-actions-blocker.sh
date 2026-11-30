#!/bin/bash
# Hook: PreToolUse - Block dangerous actions
# Exit 0 = allow, Exit 2 = block (stderr message shown to Claude)
#
# Place in: .claude/hooks/dangerous-actions-blocker.sh
# Register in: .claude/settings.json under PreToolUse event

set -e

# Read JSON from stdin
INPUT=$(cat)

TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
TOOL_INPUT=$(echo "$INPUT" | jq -r '.tool_input // empty')

# Canonicalize a path: resolve symlinks, "..", and duplicate slashes.
# Works when the leaf does not exist yet (Write creates new files): the
# deepest existing ancestor is resolved and the remainder re-attached.
canonicalize_path() {
    local target="$1"
    [[ -z "$target" ]] && return 0
    [[ "$target" != /* ]] && target="$(pwd)/$target"

    if command -v python3 >/dev/null 2>&1; then
        if python3 -c 'import os, sys; print(os.path.realpath(sys.argv[1]))' "$target" 2>/dev/null; then
            return 0
        fi
    fi

    # Fallback without python3: walk up to the deepest existing directory.
    local suffix="" probe="$target" resolved=""
    while [[ ! -d "$probe" && "$probe" != "/" && "$probe" != "." ]]; do
        suffix="/$(basename "$probe")$suffix"
        probe="$(dirname "$probe")"
    done
    resolved=$(cd -P "$probe" 2>/dev/null && pwd -P) || resolved="$probe"
    [[ "$resolved" == "/" ]] && resolved=""
    printf '%s\n' "${resolved}${suffix}"
}

# True when $1 is the same path as $2, or sits under it.
# Compares whole path segments, so /tmpfoo is not "inside" /tmp.
path_is_within() {
    local child="$1" parent="$2"
    [[ -z "$parent" || -z "$child" ]] && return 1
    parent="${parent%/}"
    if [[ -z "$parent" ]]; then
        [[ "$child" == /* ]]
        return
    fi
    [[ "$child" == "$parent" || "$child" == "$parent"/* ]]
}

# === BASH: Dangerous commands ===
if [[ "$TOOL_NAME" == "Bash" ]]; then
    COMMAND=$(echo "$TOOL_INPUT" | jq -r '.command // empty')

    # Recursive delete aimed at a root target: /, /*, ~, $HOME.
    # An anchored regex is used instead of a substring test, otherwise
    # "rm -rf /" matches every absolute path and blocks legitimate
    # deletions such as /tmp/build or /Users/me/project/dist.
    # Tolerates flag order (-rf, -fr, -r -f, --recursive --force),
    # optional quotes around the target, and trailing whitespace.
    RM_ROOT_PATTERN='(^|[;&|(]|[[:space:]])[[:space:]]*rm([[:space:]]+(-[a-zA-Z]+|--[a-zA-Z-]+))*[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)([[:space:]]+(-[a-zA-Z]+|--[a-zA-Z-]+))*[[:space:]]+['\''"]?(/|~|\$\{?HOME\}?)[*/]*['\''"]?[[:space:]]*($|[;&|])'

    if echo "$COMMAND" | grep -qE "$RM_ROOT_PATTERN"; then
        echo "BLOCKED: Recursive delete of a root target (/, /*, ~, \$HOME) detected" >&2
        exit 2
    fi

    # Dangerous patterns (literal substrings)
    DANGEROUS_PATTERNS=(
        "dd if="
        "mkfs"
        ":(){:|:&};:"          # Fork bomb
        "> /dev/sda"
        "chmod -R 777 /"
        "chown -R"
        "sudo rm"
        "DROP DATABASE"
        "DROP TABLE"
        "--no-preserve-root"
    )

    for pattern in "${DANGEROUS_PATTERNS[@]}"; do
        if [[ "$COMMAND" == *"$pattern"* ]]; then
            echo "BLOCKED: Dangerous command detected: '$pattern'" >&2
            exit 2
        fi
    done

    # Block force push to main/master
    if echo "$COMMAND" | grep -qE "git push.*(-f|--force).*(main|master)"; then
        echo "BLOCKED: Force push to main/master is forbidden" >&2
        exit 2
    fi

    # Block bypasses of the Git hooks (pre-commit, prek, Husky, lefthook).
    # A failing hook gets fixed, not skipped. Before matching, heredoc bodies
    # and commit message arguments (-m, --message) are removed, then quote
    # characters are dropped so a quoted flag is still seen. A commit message
    # that mentions --no-verify passes. Without python3 the raw command is
    # checked: more false positives, no silent bypass.
    HOOK_SCAN=$(printf '%s' "$COMMAND" | python3 -c '
import re, sys
s = sys.stdin.read()
s = re.sub(r"(<<-?[ \t]*([\x27\x22]?)(\w+)\2)([^\n]*\n)(.*?\n)?[ \t]*\3[ \t]*$", r"\1\4", s, flags=re.S | re.M)
s = re.sub(r"((?:^|\s)(?:-[a-zA-Z]*m|--message))(?:=|\s+)(?:\x27[^\x27]*\x27|\x22(?:[^\x22\\]|\\.)*\x22)", r"\1 ", s)
s = s.replace("\x27", "").replace("\x22", "").replace("\\\n", " ").replace("\n", " ")
print("\n".join(re.split(r"[;&|]", s)))
' 2>/dev/null) || HOOK_SCAN=$(printf '%s' "$COMMAND" | tr '\n;&|' ' \n\n\n')
    GIT_SEGMENTS=$(printf '%s\n' "$HOOK_SCAN" | grep -E '(^|[[:space:](])git[[:space:]]' || true)
    if [[ -n "$GIT_SEGMENTS" ]]; then
        if printf '%s\n' "$GIT_SEGMENTS" | grep -qE '(^|[[:space:]])--no-verify([[:space:]=]|$)'; then
            echo "BLOCKED: --no-verify skips the Git hooks. Fix the failing hook instead." >&2
            exit 2
        fi
        # -n means --no-verify on commit (it means --dry-run on push).
        if printf '%s\n' "$GIT_SEGMENTS" | grep -qE 'git[[:space:]](.*[[:space:]])?commit([[:space:]].*)?[[:space:]]-[a-zA-Z]*n[a-zA-Z]*([[:space:]]|$)'; then
            echo "BLOCKED: git commit -n skips the Git hooks. Fix the failing hook instead." >&2
            exit 2
        fi
        if printf '%s\n' "$GIT_SEGMENTS" | grep -qE '(^|[[:space:]])-c[[:space:]]*core\.hooksPath='; then
            echo "BLOCKED: overriding core.hooksPath disables the Git hooks" >&2
            exit 2
        fi
        if printf '%s\n' "$GIT_SEGMENTS" | awk '/git[[:space:]](.*[[:space:]])?config[[:space:]]/ && /core\.hooksPath/ && !/--get/ {f = 1} END {exit !f}'; then
            echo "BLOCKED: changing core.hooksPath disables or redirects the Git hooks" >&2
            exit 2
        fi
        if printf '%s\n' "$GIT_SEGMENTS" | grep -qE '(^|[[:space:]])(SKIP|PREK_SKIP)=[^[:space:]]|(^|[[:space:]])(HUSKY|LEFTHOOK)=0'; then
            echo "BLOCKED: SKIP, PREK_SKIP, HUSKY=0 or LEFTHOOK=0 skips Git hooks" >&2
            exit 2
        fi
    fi
    if printf '%s\n' "$HOOK_SCAN" | grep -qE 'export[[:space:]]+(SKIP|PREK_SKIP|HUSKY|LEFTHOOK)='; then
        echo "BLOCKED: exporting a hook skip variable disables Git hooks" >&2
        exit 2
    fi
    if printf '%s\n' "$HOOK_SCAN" | grep -qE '(prek|pre-commit|lefthook)[[:space:]]+uninstall|(^|[[:space:]])(rm|mv|ln|cp|chmod|tee)[[:space:]].*\.git/hooks|>[[:space:]]*[^[:space:]]*\.git/hooks'; then
        echo "BLOCKED: removing or replacing .git/hooks disables the Git hooks" >&2
        exit 2
    fi

    # Block npm publish without confirmation
    if echo "$COMMAND" | grep -qE "npm publish|pnpm publish|yarn publish"; then
        echo "BLOCKED: Package publication requires manual confirmation" >&2
        exit 2
    fi

    # Check for potential secrets in command
    SECRET_PATTERNS=(
        "password="
        "secret="
        "api_key="
        "apikey="
        "token="
        "aws_access_key"
        "aws_secret"
        "private_key"
    )

    for pattern in "${SECRET_PATTERNS[@]}"; do
        if echo "$COMMAND" | grep -qi "$pattern"; then
            echo "BLOCKED: Potential secret detected in command: '$pattern'" >&2
            exit 2
        fi
    done
fi

# === EDIT/WRITE: Sensitive files ===
if [[ "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "Write" ]]; then
    FILE_PATH=$(echo "$TOOL_INPUT" | jq -r '.file_path // empty')

    # Protected files
    PROTECTED_FILES=(
        ".env"
        ".env.local"
        ".env.production"
        ".env.development"
        "credentials.json"
        "serviceAccountKey.json"
        "id_rsa"
        "id_ed25519"
        "id_ecdsa"
        ".npmrc"
        ".pypirc"
        "secrets.yml"
        "secrets.yaml"
    )

    FILENAME=$(basename "$FILE_PATH")
    for protected in "${PROTECTED_FILES[@]}"; do
        if [[ "$FILENAME" == "$protected" ]]; then
            echo "BLOCKED: Editing sensitive file '$FILENAME' is forbidden" >&2
            exit 2
        fi
    done

    # Block editing outside project (with configurable exceptions)
    PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
    CLAUDE_HOME="${HOME}/.claude"

    # Allowed paths (configurable via environment variable)
    # Format: colon-separated paths - e.g., ALLOWED_PATHS="/custom/path:/other/path"
    EXTRA_ALLOWED="${ALLOWED_PATHS:-}"

    ALLOWED_ROOTS=("$PROJECT_DIR" "$CLAUDE_HOME" "/tmp")

    if [[ -n "$EXTRA_ALLOWED" ]]; then
        # Split without a here-string. `read -ra <<<` makes bash write a temp
        # file, so on a read-only or restricted TMPDIR the hook died with
        # "cannot create temp file for here document" and exited 1. Only exit 2
        # blocks a PreToolUse hook, so that failure mode let the write through
        # unchecked: a security control that fails open. Word splitting on IFS
        # needs no temp file. `set -f` stops a path containing * from globbing.
        _old_ifs=$IFS
        IFS=':'
        set -f
        # shellcheck disable=SC2206
        EXTRA_PATHS=($EXTRA_ALLOWED)
        set +f
        IFS=$_old_ifs
        for extra in "${EXTRA_PATHS[@]}"; do
            [[ -n "$extra" ]] && ALLOWED_ROOTS+=("$extra")
        done
    fi

    # A raw prefix test is bypassed by a symlink pointing outside the
    # allowed roots, and it wrongly rejects the reverse case (/tmp is a
    # symlink to /private/tmp on macOS). Both sides are canonicalized.
    REAL_FILE_PATH=$(canonicalize_path "$FILE_PATH")

    is_allowed=false
    for allowed_path in "${ALLOWED_ROOTS[@]}"; do
        real_allowed=$(canonicalize_path "$allowed_path")
        if path_is_within "$REAL_FILE_PATH" "$real_allowed"; then
            is_allowed=true
            break
        fi
    done

    if [[ "$is_allowed" == "false" ]]; then
        echo "BLOCKED: Editing outside project is forbidden: $FILE_PATH" >&2
        echo "Resolved to: $REAL_FILE_PATH" >&2
        echo "Allowed paths: $PROJECT_DIR, $CLAUDE_HOME, /tmp" >&2
        [[ -n "$EXTRA_ALLOWED" ]] && echo "Additional allowed: $EXTRA_ALLOWED" >&2
        exit 2
    fi
fi

# === DELETE: Always warn ===
if [[ "$TOOL_NAME" == "Bash" ]]; then
    COMMAND=$(echo "$TOOL_INPUT" | jq -r '.command // empty')
    if echo "$COMMAND" | grep -qE "rm -r|rmdir|unlink"; then
        # Warning but not blocking (exit 0)
        echo '{"systemMessage": "Warning: File deletion detected. Verify this is intentional."}'
    fi
fi

# Allow by default
exit 0
