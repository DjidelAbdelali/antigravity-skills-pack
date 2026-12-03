#!/usr/bin/env bash
set -euo pipefail

DEST_AGY="$HOME/.gemini/config/skills"
DEST_CLAUDE="$HOME/.claude/skills"
SRC="$(cd "$(dirname "$0")" && pwd)/skills"

mkdir -p "$DEST_AGY" "$DEST_CLAUDE"
cp -R "$SRC"/* "$DEST_AGY"/
cp -R "$SRC"/* "$DEST_CLAUDE"/

echo "Installed skills to:"
echo " - $DEST_AGY"
echo " - $DEST_CLAUDE"
