#!/bin/sh
# sh scripts/eval.sh        deterministic tests (CI, every OS)
# sh scripts/eval.sh --llm  model-judged cases via `claude plugin eval` (billed). Windows: eval.ps1
#                           Extra flags override the cost defaults, e.g. --llm --runs 3 --max-cost-usd 8
cd "$(dirname "$0")/.."
if [ "${1:-}" = "--llm" ]; then shift; exec claude plugin eval . --allow-tools Write,Edit,Bash --trust-plugin --scaffold \
  --runs 1 --ablation none --model claude-sonnet-5-6 --max-cost-usd 2 "$@"; fi
failed=0
t() { if [ "$1" = 0 ]; then echo "PASS $2"; else echo "FAIL $2"; failed=1; fi; }
sh scripts/validate-dna.sh tests/fixtures/dna-valid.json >/dev/null 2>&1; t $? "valid DNA fixture passes"
sh scripts/validate-dna.sh tests/fixtures/dna-invalid.json >/dev/null 2>&1; [ $? -ne 0 ]; t $? "invalid DNA fixture is rejected"
grep -q '"should_trigger": *true' evals/triggers.json && grep -q '"should_trigger": *false' evals/triggers.json; t $? "trigger set has positives and negatives"
[ "$(ls -d evals/*/ | wc -l)" -ge 5 ]; t $? "at least 5 eval cases"
exit $failed
