#!/usr/bin/env bash
# Install Claude Code custom skills to ~/.claude/commands/

set -e

COMMANDS_DIR="$HOME/.claude/commands"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Claude Code skills to $COMMANDS_DIR ..."

mkdir -p "$COMMANDS_DIR"

find "$SCRIPT_DIR" -name "*.md" ! -name "README.md" | while read -r file; do
  filename="$(basename "$file")"
  cp "$file" "$COMMANDS_DIR/$filename"
  echo "  Installed: $filename"
done

echo ""
echo "Done! Restart Claude Code and use /go-code-review to get started."
