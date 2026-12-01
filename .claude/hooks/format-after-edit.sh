#!/usr/bin/env bash
# Format a file after Claude edits it, using the project's local formatter.
# Never downloads a package. If no formatter is configured, exit 0.
set -euo pipefail

if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

INPUT=$(cat)
FILE_PATH=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')
FILE_PATH="${FILE_PATH//\\//}"

if [[ -z "$FILE_PATH" || ! -f "$FILE_PATH" ]]; then
  exit 0
fi

# Skip binaries, lockfiles, and generated folders.
case "$FILE_PATH" in
  *.png|*.jpg|*.jpeg|*.gif|*.webp|*.ico|*.pdf|*.zip|*.woff|*.woff2|*.ttf)
    exit 0
    ;;
esac
if [[ "$FILE_PATH" == *"/node_modules/"* || "$FILE_PATH" == *"/dist/"* || "$FILE_PATH" == *"/build/"* || "$FILE_PATH" == *"/.next/"* || "$FILE_PATH" == *"/coverage/"* ]]; then
  exit 0
fi

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$ROOT"

run_local() {
  local bin="$1"
  shift
  if [[ -x "$ROOT/node_modules/.bin/$bin" ]]; then
    "$ROOT/node_modules/.bin/$bin" "$@"
    return $?
  fi
  return 127
}

# Prefer Biome when the project has it, then Prettier.
if [[ -f "$ROOT/biome.json" || -f "$ROOT/biome.jsonc" || -x "$ROOT/node_modules/.bin/biome" ]]; then
  run_local biome check --write --linter-enabled=false "$FILE_PATH" >/dev/null 2>&1 || \
    run_local biome format --write "$FILE_PATH" >/dev/null 2>&1 || true
  exit 0
fi

if [[ -x "$ROOT/node_modules/.bin/prettier" ]]; then
  # Only format files prettier already understands or that match a config.
  run_local prettier --write --ignore-unknown "$FILE_PATH" >/dev/null 2>&1 || true
  exit 0
fi

exit 0
