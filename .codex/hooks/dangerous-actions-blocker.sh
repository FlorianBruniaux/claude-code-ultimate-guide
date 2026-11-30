#!/bin/bash
# Hook: PreToolUse - Block dangerous actions
# Exit 0 = allow, Exit 2 = block (stderr message shown to the model)
#
# Place in: .codex/hooks/dangerous-actions-blocker.sh
# Register in: .codex/hooks.json under PreToolUse (matcher Bash|Edit|Write;
# Edit and Write also match apply_patch). Requires jq, python3, git.

set -e

# Fail closed: Codex lets the tool call continue on any exit code other than 2.
trap 'rc=$?; if [[ $rc -ne 0 && $rc -ne 2 ]]; then echo "BLOCKED: security hook failed (exit $rc)" >&2; exit 2; fi' EXIT

# Read JSON from stdin
INPUT=$(cat)

# Fails when jq is missing, the JSON is invalid, or tool_name is not a string.
printf '%s' "$INPUT" | jq -es 'length == 1 and (.[0].tool_name | type == "string")' >/dev/null
TOOL_NAME=$(printf '%s' "$INPUT" | jq -r '.tool_name')
TOOL_INPUT=$(printf '%s' "$INPUT" | jq -r '.tool_input // empty')

# === BASH: Dangerous commands ===
if [[ "$TOOL_NAME" == "Bash" ]]; then
    COMMAND=$(echo "$TOOL_INPUT" | jq -r '.command // empty')

    # Codex applies a shell "apply_patch <<EOF" as a file edit, but the hook only
    # sees tool_name Bash. The path rules cannot run here, so require the tool.
    if [[ "$COMMAND" == *"*** Begin Patch"* ]] && [[ "$COMMAND" == *apply_patch* || "$COMMAND" == *applypatch* ]]; then
        echo "BLOCKED: Use the apply_patch tool, not a shell apply_patch command" >&2
        exit 2
    fi

    # Dangerous patterns
    DANGEROUS_PATTERNS=(
        "rm -rf /"
        "rm -rf ~"
        "rm -rf \$HOME"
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

# === FILE EDITS: sensitive files and outside-project writes ===
# Codex reports file edits as tool_name "apply_patch", with the patch text in
# tool_input.command. Edit and Write are matcher aliases only; their branch is
# kept for payloads that carry tool_input.file_path.
#
# The parser follows openai/codex codex-rs/apply-patch/src/streaming_parser.rs.
# Anything it cannot classify is blocked.
#
# Allowed roots: the project (CLAUDE_PROJECT_DIR, else the git root of the
# session cwd, else that cwd), ~/.claude, /tmp, and the colon-separated
# ALLOWED_PATHS.
PATH_CHECK=$(cat <<'PY'
import json, os, subprocess, sys

# Same set as Rust str::trim (Unicode White_Space).
WS = ("\t\n\x0b\x0c\r \x85\xa0        "
      "        　")
HEADERS = (("*** Add File: ", "add"), ("*** Delete File: ", "delete"),
           ("*** Update File: ", "update"))
PROTECTED = {n.lower() for n in (
    ".env", ".env.local", ".env.production", ".env.development",
    "credentials.json", "serviceAccountKey.json", "id_rsa", "id_ed25519",
    "id_ecdsa", ".npmrc", ".pypirc", "secrets.yml", "secrets.yaml")}


def block(message):
    print("BLOCKED: " + message, file=sys.stderr)
    sys.exit(2)


def patch_paths(patch):
    def bad(reason):
        block("Cannot parse apply_patch input: " + reason)

    lines = [l[:-1] if l.endswith("\r") else l for l in patch.strip(WS).split("\n")]
    if len(lines) >= 4 and lines[0] in ("<<EOF", "<<'EOF'", '<<"EOF"') and lines[-1].endswith("EOF"):
        lines = lines[1:-1]
    if (len(lines) < 2 or lines[0].strip(WS) != "*** Begin Patch"
            or lines[-1].strip(WS) != "*** End Patch"):
        bad("missing Begin Patch or End Patch line")

    paths, mode, can_move = [], "start", False
    for line in lines[1:-1]:
        probe = line.rstrip(WS) if mode == "update" else line.strip(WS)
        header = next((h for h in HEADERS if probe.startswith(h[0])), None)
        if header:
            paths.append(probe[len(header[0]):])
            mode = header[1]
            can_move = mode == "update"
        elif mode == "add" and line.startswith("+"):
            pass
        elif mode == "update" and can_move and probe.startswith("*** Move to: "):
            paths.append(probe[len("*** Move to: "):])
            can_move = False
        elif mode == "update" and (line == "" or line[0] in " +-" or probe == "@@"
                                   or probe.startswith("@@ ") or probe == "*** End of File"):
            can_move = False
        else:
            # Includes "*** Environment ID:", whose working directory is unknown here.
            bad("unexpected line: " + repr(line[:120]))
    if not paths:
        bad("no file operation found")
    return paths


def main():
    event = json.load(sys.stdin)
    tool_input = event.get("tool_input")
    key = "command" if event["tool_name"] == "apply_patch" else "file_path"
    value = tool_input.get(key) if isinstance(tool_input, dict) else None
    if not isinstance(value, str) or not value:
        block("Missing tool_input." + key)
    paths = patch_paths(value) if key == "command" else [value]

    cwd = event.get("cwd") or os.getcwd()
    project = os.environ.get("CLAUDE_PROJECT_DIR")
    if not project:
        git = subprocess.run(["git", "-C", cwd, "rev-parse", "--show-toplevel"],
                             capture_output=True, text=True)
        project = git.stdout.rstrip("\n") if git.returncode == 0 else cwd
    roots = [project, os.path.join(os.path.expanduser("~"), ".claude"), "/tmp"]
    roots += [r for r in os.environ.get("ALLOWED_PATHS", "").split(":") if r]
    roots = [os.path.realpath(r) for r in roots]

    for path in paths:
        if not path or "\0" in path:
            block("Cannot parse file path: " + repr(path))
        # Codex joins paths lexically against cwd; realpath then follows symlinks.
        lexical = os.path.normpath(os.path.join(cwd, path))
        real = os.path.realpath(lexical)
        for name in (os.path.basename(lexical), os.path.basename(real)):
            if name.lower() in PROTECTED:
                block("Editing sensitive file '%s' is forbidden" % name)
        if not any(real == r or real.startswith(r.rstrip("/") + "/") for r in roots):
            block("Editing outside project is forbidden: %s\nAllowed paths: %s"
                  % (path, ", ".join(roots)))


try:
    main()
except Exception as error:
    block("File path check failed: %r" % (error,))
PY
)

if [[ "$TOOL_NAME" == "apply_patch" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "Write" ]]; then
    # -I: do not import modules from the project directory.
    printf '%s' "$INPUT" | python3 -I -c "$PATH_CHECK" || { echo "BLOCKED: file path check did not pass" >&2; exit 2; }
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
