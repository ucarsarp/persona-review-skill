#!/usr/bin/env bash
# Installs the persona-review skill for Claude Code (user-level) or into a project.
# Usage:
#   ./install.sh            -> ~/.claude/skills/persona-review
#   ./install.sh --project  -> ./.claude/skills/persona-review (current directory)
#   ./install.sh --dir PATH -> PATH/persona-review (any agent's skills folder)
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/skills/persona-review"
case "${1:-}" in
  --project) DEST_ROOT="$PWD/.claude/skills" ;;
  --dir)     DEST_ROOT="${2:?--dir needs a path}" ;;
  "")        DEST_ROOT="$HOME/.claude/skills" ;;
  *) echo "Unknown option: $1" >&2; exit 1 ;;
esac
mkdir -p "$DEST_ROOT"
rm -rf "$DEST_ROOT/persona-review"
cp -R "$SRC" "$DEST_ROOT/persona-review"
echo "Installed persona-review to $DEST_ROOT/persona-review"
