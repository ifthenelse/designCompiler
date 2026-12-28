# Evals

Continuous evaluation in three layers:

1. **Structure (every PR, Linux/macOS/Windows):** `scripts/check.sh` / `check.ps1` — front matter, agent wiring, referenced paths, eval-case format, `SKILL.md` size.
2. **Deterministic tests (every PR):** `scripts/eval.sh` / `eval.ps1` — schema fixtures in `tests/fixtures/`, trigger set sanity.
3. **Model-judged cases (manual only, billed):** `eval.sh --llm` / `eval.ps1 -Llm` runs the case folders here through `claude plugin eval` (with and without the skill) in `.github/workflows/llm-evals.yml`. Each invocation does one run per case and arm and stops starting new runs once the list-price estimate reaches $5. Needs the `ANTHROPIC_API_KEY` repository secret; skipped without it.

Each case folder: `prompt.md`, `case.yaml`, `graders/NN-*.md` (one assertion per file). `triggers.json` holds should/should-not trigger queries for tuning the `description`.

Add a case whenever a bug or regression is found; keep assertions about the result, not the method.
