# Contributing

Thanks for helping. Keep changes small and focused.

1. Open an issue first for anything beyond a typo or small fix.
2. Fork, branch from `main`, make the change.
3. Run the checks locally: ``sh scripts/check.sh && sh scripts/eval.sh` (Windows: `scripts/check.ps1` and `scripts/eval.ps1`)`.
4. Update `CHANGELOG.md` under `[Unreleased]`.
5. Open a pull request; fill the template. At least one review from a code owner is required.

Principles: never copy a studio's artwork or trademarks; keep agents' rules about preserving app logic; keep schemas valid JSON and `SKILL.md`/agent front matter well formed.

Releases are cut by maintainers via the **Publish GitHub release** workflow (manual dispatch, `vX.Y.Z` tags).
