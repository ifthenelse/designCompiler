#!/bin/sh
# Usage: validate-dna.sh design-dna.json   (needs jq). Windows: validate-dna.ps1
set -eu
[ $# -eq 1 ] || { echo "usage: validate-dna.sh <design-dna.json>" >&2; exit 2; }
command -v jq >/dev/null 2>&1 || { echo "jq is required" >&2; exit 2; }
jq -e '
  (.source.name|type=="string") and (.philosophy|type=="string")
  and (.grammar|type=="object") and (.typography|type=="object")
  and (.palette|type=="array") and all(.palette[]; has("role") and has("value"))
  and (.constraints|type=="array")
  and (.rules|type=="array") and all(.rules[]; has("rule") and (.evidence=="observed" or .evidence=="interpreted"))
' "$1" >/dev/null && echo valid || { echo "invalid: $1 does not match schemas/visual-dna.schema.json" >&2; exit 1; }
