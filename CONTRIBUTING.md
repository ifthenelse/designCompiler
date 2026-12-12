# Contributing

Thanks for helping. Keep changes small and focused.

1. Open an issue first for anything beyond a typo or small fix.
2. Fork, branch from `main`, make the change.
3. Run the checks locally: ``sh scripts/check.sh && sh scripts/eval.sh` (Windows: `scripts/check.ps1` and `scripts/eval.ps1`)`.
4. Commit messages follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) and are written in English. Run `npm ci` once (Node 26, see `.node-version`): Lefthook then validates every message before the commit is created. CI re-checks them on the PR.
5. Update `CHANGELOG.md` under `[Unreleased]`.
6. Open a pull request; fill the template. At least one review from a code owner is required.

Principles: never copy a studio's artwork or trademarks; keep agents' rules about preserving app logic; keep schemas valid JSON and `SKILL.md`/agent front matter well formed.

Releases are cut by maintainers via the **Publish GitHub release** workflow (manual dispatch, `vX.Y.Z` tags). Version numbers follow [Semantic Versioning 2.0.0](https://semver.org/); `scripts/check` validates `package.json` and the `CHANGELOG.md` headings.
