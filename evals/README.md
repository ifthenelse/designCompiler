# Evals

Continuous evaluation in three layers:

1. **Structure (every PR, Linux/macOS/Windows):** `scripts/check.sh` / `check.ps1` — front matter, agent wiring, referenced paths, eval-case format, `SKILL.md` size.
2. **Deterministic tests (every PR):** `scripts/eval.sh` / `eval.ps1` — schema fixtures in `tests/fixtures/`, trigger set sanity.
3. **Model-judged cases (monthly + manual):** `eval.sh --llm` / `eval.ps1 -Llm` runs the case folders here through `claude plugin eval` (with and without the skill) in `.github/workflows/llm-evals.yml`. Needs the `ANTHROPIC_API_KEY` repository secret; skipped without it. Defaults are cost-limited (see `AGENTS.md`).

Each case folder: `prompt.md`, `case.yaml`, `graders/NN-*.md` (one assertion per file). `triggers.json` holds should/should-not trigger queries for tuning the `description`.

Add a case whenever a bug or regression is found; keep assertions about the result, not the method.
