#!/bin/sh
# Install for Claude Code (macOS/Linux): sh scripts/install.sh [--copy]. Windows: install.ps1
set -eu

case "${1:-}" in
    ""|--copy) ;;
    *) printf '%s\n' 'Usage: sh scripts/install.sh [--copy]' >&2; exit 2 ;;
esac
[ "$#" -le 1 ] || exit 2

src=$(cd "$(dirname "$0")/.." && pwd -P)
skills="$HOME/.claude/skills"
dest="$skills/design-compiler"
mkdir -p "$skills"
if [ -e "$dest" ] || [ -L "$dest" ]; then
    printf '%s\n' "Installation already exists at $dest. Review and remove it manually before reinstalling." >&2
    exit 1
fi

if [ "${1:-}" = "--copy" ]; then
    cd "$src"
    set -- SKILL.md agents references schemas templates scripts
    if [ -f LICENSE ]; then set -- "$@" LICENSE; fi
    if [ -n "$(find "$@" ! -type d ! -type f -print)" ]; then
        printf '%s\n' 'Installation files must be regular files or directories.' >&2
        exit 1
    fi
    mkdir "$dest"
    cp -R "$@" "$dest/"
else
    ln -s "$src" "$dest"
fi
printf 'Installed at %s\n' "$dest"
