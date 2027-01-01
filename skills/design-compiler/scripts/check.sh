#!/bin/sh
# Structural checks. Windows equivalent: scripts/check.ps1
set -eu
cd "$(dirname "$0")/.."
fail=0
bad() { echo "FAIL $1" >&2; fail=1; }

for f in schemas/*.json; do
  if command -v jq >/dev/null 2>&1; then jq empty "$f" 2>/dev/null || bad "$f: invalid JSON"; fi
done
head -1 SKILL.md | grep -qx -- '---' || bad "SKILL.md: missing front matter"
grep -q '^name: [a-z0-9-]*$' SKILL.md || bad "SKILL.md: name must be lowercase letters, digits, hyphens"
grep -q '^description: ' SKILL.md || bad "SKILL.md: missing description"
[ "$(wc -l < SKILL.md)" -le 500 ] || bad "SKILL.md: over 500 lines"
n=0
for f in agents/*.md; do
  n=$((n+1)); b=$(basename "$f" .md)
  grep -qx "name: $b" "$f" || bad "$f: name must match filename"
  grep -q '^description: ' "$f" || bad "$f: missing description"
  grep -q "\`$b\`" SKILL.md || bad "$f: not referenced from SKILL.md"
done
for p in $(grep -o '`\(references\|schemas\|templates\|agents\|scripts\)/[^`<>* ]*`' SKILL.md | tr -d '`'); do
  [ -e "$p" ] || bad "SKILL.md references missing path $p"
done
for d in evals/*/; do
  [ -d "$d" ] || continue
  for need in prompt.md case.yaml; do [ -f "${d}$need" ] || bad "$d: missing $need"; done
  ls "${d}graders"/*.md >/dev/null 2>&1 || bad "$d: needs at least one grader"
done
# Semantic Versioning 2.0.0: package.json version and every released CHANGELOG heading
semver='^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-((0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*)(\.(0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*))*))?(\+[0-9A-Za-z-]+(\.[0-9A-Za-z-]+)*)?$'
v=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' package.json | head -1)
printf '%s\n' "$v" | grep -Eq "$semver" || bad "package.json: version '$v' is not SemVer 2.0.0"
for v in $(sed -n 's/^## \[\([^]]*\)\].*/\1/p' CHANGELOG.md | grep -v '^Unreleased$'); do
  printf '%s\n' "$v" | grep -Eq "$semver" || bad "CHANGELOG.md: '$v' is not SemVer 2.0.0"
done
[ "$fail" = 0 ] && echo "ok: SKILL.md, $n agents, schemas, eval cases"
exit "$fail"
