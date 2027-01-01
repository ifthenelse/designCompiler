# Changelog

All notable changes are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning: [SemVer](https://semver.org/).

## [Unreleased]

## [0.3.0] - 2027-01-01
### Added
- Harden local skill installation or publication and add a security audit workflow.
- Add a Codex plugin marketplace and native installation guidance.
- Refresh the social image.

## [0.2.0] - 2026-12-28
### Added
- Add client-specific installation guidance and a project landing page.
- Showcase refresh: terminal demo GIF, market research memo and launch plan (`.agents/showcase/`), marketplace install shown on the site.
- Plugin marketplace manifests (`.claude-plugin/marketplace.json`, `plugin.json`) so the repo can be added in Claude Desktop and Claude Code; `npx skills add` is unchanged.
- Commit messages validated against Conventional Commits 1.0.0 (commitlint) by Lefthook locally and in CI; versions validated against SemVer 2.0.0 in `check` and the release workflow; `.node-version` pins Node 26 for dev tooling.
- Windows, macOS and Linux support: every script has a POSIX (`.sh`) and a PowerShell (`.ps1`) twin; CI matrix on all three.
- Evaluation system: five eval cases, deterministic tests, model-judged workflow.
- Agents usable as role prompts on runtimes without subagents.
- Eval cases now ship an example app and a starting Visual DNA (`tests/fixtures/inkwell`, placed with `--scaffold`) so they have inputs to work on.

### Changed
- Billed model-judged evals run only by manual dispatch, with one run per case and arm on Claude Haiku 5.5 and a $1 list-price ceiling per invocation (budget: €3 a month).
- `scripts/check.sh` extended; `validate-dna.sh` now checks fields with jq; PowerShell versions added.

## [0.1.0] - 2026-12-12
### Added
- Initial skill: orchestrator, six agents, schemas, templates, references, adapters.
- Governance, CI, release and GitHub Pages workflows.
