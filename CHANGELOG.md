# Changelog

All notable changes are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning: [SemVer](https://semver.org/).

## [Unreleased]
### Added
- Windows, macOS and Linux support: every script has a POSIX (`.sh`) and a PowerShell (`.ps1`) twin; CI matrix on all three.
- Evaluation system: five eval cases, deterministic tests, weekly model-judged workflow.
- Agents usable as role prompts on runtimes without subagents.

### Changed
- `scripts/check.sh` extended; `validate-dna.sh` now checks fields with jq; PowerShell versions added.

## [0.1.0] - 2026-12-12
### Added
- Initial skill: orchestrator, six agents, schemas, templates, references, adapters.
- Governance, CI, release and GitHub Pages workflows.
