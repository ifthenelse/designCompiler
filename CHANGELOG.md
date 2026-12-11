# Changelog

All notable changes are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning: [SemVer](https://semver.org/).

## [Unreleased]
### Added
- Windows, macOS and Linux support: Node.js scripts replace shell scripts; CI matrix on all three.
- Evaluation system: five eval cases, deterministic tests, weekly model-judged workflow.
- Agents usable as role prompts on runtimes without subagents.

### Removed
- `scripts/check.sh`, `scripts/validate-dna.sh` (replaced by `.mjs`).

## [0.1.0] - 2026-12-12
### Added
- Initial skill: orchestrator, six agents, schemas, templates, references, adapters.
- Governance, CI, release and GitHub Pages workflows.
