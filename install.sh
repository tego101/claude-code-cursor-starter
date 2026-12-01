#!/usr/bin/env bash
# Copy the Claude Code + Cursor Starter into a project. Writes only the lite files.
# Never writes to ~/.claude.
set -euo pipefail

usage() {
  cat <<EOF
Usage: ./install.sh --target /path/to/your/project [--dry-run] [--force]

  --target   Project directory to install into (required)
  --dry-run  Print actions, write nothing
  --force    Overwrite existing files (backs them up first with a .bak suffix)
EOF
}

TARGET=""
DRY_RUN=0
FORCE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --force) FORCE=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  usage
  exit 1
fi

if [[ ! -d "$TARGET" ]]; then
  echo "Target does not exist or is not a directory: $TARGET" >&2
  exit 1
fi

HERE="$(cd "$(dirname "$0")" && pwd)"
TARGET="$(cd "$TARGET" && pwd)"

copy_file() {
  local src="$1"
  local dest="$2"
  if [[ -e "$dest" && "$FORCE" -ne 1 ]]; then
    echo "skip (exists): $dest"
    return 0
  fi
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "would copy: $src -> $dest"
    return 0
  fi
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && "$FORCE" -eq 1 ]]; then
    cp -p "$dest" "$dest.bak"
    echo "backed up: $dest.bak"
  fi
  cp -p "$src" "$dest"
  echo "copied: $dest"
}

copy_file "$HERE/.claude/skills/ship-check/SKILL.md" "$TARGET/.claude/skills/ship-check/SKILL.md"
copy_file "$HERE/.claude/skills/pr-review/SKILL.md" "$TARGET/.claude/skills/pr-review/SKILL.md"
copy_file "$HERE/.claude/skills/write-tests/SKILL.md" "$TARGET/.claude/skills/write-tests/SKILL.md"
copy_file "$HERE/.claude/hooks/format-after-edit.sh" "$TARGET/.claude/hooks/format-after-edit.sh"
if [[ "$DRY_RUN" -eq 0 ]]; then
  chmod +x "$TARGET/.claude/hooks/format-after-edit.sh"
fi

# settings.json is a merge hazard. Copy only if missing, or when --force is set.
if [[ -e "$TARGET/.claude/settings.json" && "$FORCE" -ne 1 ]]; then
  echo "skip (exists, merge hooks yourself): $TARGET/.claude/settings.json"
else
  copy_file "$HERE/.claude/settings.json" "$TARGET/.claude/settings.json"
fi

copy_file "$HERE/.cursor/rules/00-core.mdc" "$TARGET/.cursor/rules/00-core.mdc"
copy_file "$HERE/.cursor/rules/typescript.mdc" "$TARGET/.cursor/rules/typescript.mdc"

if [[ ! -e "$TARGET/AGENTS.md" ]]; then
  copy_file "$HERE/AGENTS.md" "$TARGET/AGENTS.md"
else
  echo "skip (exists, will not overwrite project AGENTS.md): $TARGET/AGENTS.md"
fi

if [[ ! -e "$TARGET/CLAUDE.md" ]]; then
  copy_file "$HERE/CLAUDE.md" "$TARGET/CLAUDE.md"
else
  echo "skip (exists, will not overwrite project CLAUDE.md): $TARGET/CLAUDE.md"
fi

echo
echo "Done. In Claude Code, try /ship-check. In Cursor, the two .mdc rules should load."
echo "If this project already had hooks in .claude/settings.json, add the PostToolUse formatter by hand."
