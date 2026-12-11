#!/bin/sh
# Local and CI checks: JSON validity, front matter, shell syntax.
set -e
cd "$(dirname "$0")/.."
for f in schemas/*.json; do node -e "JSON.parse(require('fs').readFileSync('$f'))" && echo "ok $f"; done
for f in SKILL.md agents/*.md; do
  head -1 "$f" | grep -qx -- '---' || { echo "missing front matter: $f" >&2; exit 1; }
  grep -q '^name: ' "$f" || { echo "missing name: $f" >&2; exit 1; }
  grep -q '^description: ' "$f" || { echo "missing description: $f" >&2; exit 1; }
done
for f in scripts/*.sh; do sh -n "$f"; done
echo "all checks passed"
