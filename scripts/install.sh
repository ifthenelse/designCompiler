#!/bin/sh
# Install for Claude Code (macOS/Linux): sh scripts/install.sh [--copy]. Windows: install.ps1
set -eu
src=$(cd "$(dirname "$0")/.." && pwd)
dest="$HOME/.claude/skills/design-compiler"
mkdir -p "$HOME/.claude/skills"
rm -rf "$dest"
if [ "${1:-}" = "--copy" ]; then cp -R "$src" "$dest"; rm -rf "$dest/.git"; else ln -s "$src" "$dest"; fi
echo "installed: $dest"
