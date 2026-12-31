# AGENTS.md

Instructions for AI agents working in this repository.

## Workflow

- `main` is protected: work on a branch and open a pull request.
- Run `git pull` on the branch when starting or resuming a task.
- Write commit messages and PR text in English.
- Node is pinned in `.node-version`.

## Commit messages

- Follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/): `<type>[optional scope][!]: <description>`, then an optional body and footers.
- `feat` adds a feature, `fix` fixes a bug; other types: `build`, `chore`, `ci`, `docs`, `perf`, `refactor`, `style`, `test`. Mark breaking changes with `!` or a `BREAKING CHANGE:` footer.
- Lefthook checks each message locally (`npm ci` once), CI checks them again on the PR. The squash commit title follows the same format.

## Versioning

- Follow [SemVer 2.0.0](https://semver.org/). Breaking change: MAJOR; `feat`: MINOR; `fix` or `perf`: PATCH. Before 1.0.0 a breaking change bumps MINOR. Other types alone do not bump.
- A PR that needs a bump updates, in the same PR: `package.json`, `package-lock.json` (`npm version <x.y.z> --no-git-tag-version` does both), `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, and moves `CHANGELOG.md` entries from `[Unreleased]` to the new version.
- Publish with the **Publish GitHub release** workflow (`vX.Y.Z` tag).

## Architecture and efficiency

- For design decisions use the `/engineering:architecture` skill (an ADR: options, trade-offs, decision) and record the outcome in the PR description.
- Aim for high performance with the fewest tokens: search before reading, read only the needed parts, reuse results, spawn subagents only when the task requires them, use the cheapest model that does the job.
- Prefer command-line tools (`gh`, `git`, `npm`, `claude`, cloud CLIs) over MCP servers whenever a CLI can do the task.

## Eval budget

Model-judged evals are billed to the Anthropic API key (console workspace `Skills`). Budget: 3 EUR a month.

- `scripts/eval.sh --llm` / `eval.ps1 -Llm` run each case once with and once without the skill, on Claude Haiku 5.5 (agent and judge), capped at 1 USD list price per invocation. The workflow runs only by manual dispatch.
- Ask the user before any billed run, and run at most three a month.
- Do not loosen these flags without the user's approval.
- The cap is per invocation: the monthly limit is the workspace spend limit in the Claude Console.

## Pull requests

- Merge PRs with **Squash and merge**. Never use merge commits or rebase merges.
- Fix the PR until all its non-skipped checks pass. Do not merge while any non-skipped check is failing or pending.
- After a PR is merged, delete its branch, both remote and local (the repository setting "Automatically delete head branches" should do the remote one; verify it, and delete manually if it did not).

## CI pipeline efficiency (assess first, then optimize)
Goal: fast PR feedback, minimal wasted runner minutes, no loss of safety. Applies to any project type. Ask the user before changing workflows, unless they asked for CI optimization.

### 1. Assess (read-only, before editing anything)
- **Project type** from manifests: `Cargo.toml` (Rust), `package.json` + lockfile (Node), `pyproject.toml`/`uv.lock` (Python), `go.mod`, `pom.xml`/`build.gradle` (JVM), `*.csproj` (.NET), `Package.swift`/`*.xcodeproj` (Apple), `Dockerfile` (image build), docs/static site, monorepo workspaces. Note: build/test commands, dependency cache location, whether multi-OS/version support is a real promise, and release/deploy steps.
- **Inventory**: `.github/workflows/*` triggers (`push`, `pull_request`, `schedule`, `workflow_dispatch`), matrices, runner types, repo visibility (public = free minutes; private = macOS x10, Windows x2 multipliers).
- **Measure**: `gh run list -L 100 --json workflowName,event,createdAt,updatedAt --jq 'group_by(.workflowName+"|"+.event)|.[]|[.[0].workflowName,.[0].event,length,((map((.updatedAt|fromdate)-(.createdAt|fromdate))|add)/length|floor)]|@tsv'` gives runs and average seconds per workflow and event. Use `gh run view <id> --json jobs` for per-job timing.
- **Look for waste**: same checks on `pull_request` and `push` to the default branch; no `concurrency`; no dependency cache; the same build repeated in several jobs; full-history scans on every PR; full OS matrix on every push; heavy jobs on docs-only changes; missing `timeout-minutes`.

### 2. Rules
- **PR vs push to default branch**: the PR run is the gate. With squash merge, the push run tests a *new* commit (different SHA), so it is only a post-merge safety net against semantic conflicts. Drop the duplicate gate only if the safeguard exists: merge queue (`merge_group` trigger) or required status checks with "require branches to be up to date". Otherwise keep a slim push run (one OS, fast tests, baseline scans) and keep release/deploy/baseline-analysis jobs there. Never remove it without the safeguard.
- **Concurrency**: `concurrency: { group: ${{ github.workflow }}-${{ github.ref }}, cancel-in-progress: ${{ github.event_name == 'pull_request' }} }`. Never cancel runs on the default branch, release or deploy.
- **Cache** dependencies keyed on the lockfile (`setup-*` cache inputs, `Swatinem/rust-cache`, uv cache, Docker buildx cache). Do not cache build output across toolchain versions blindly.
- **Build once**: share artifacts between jobs with `upload-artifact`/`download-artifact` instead of rebuilding.
- **Fail fast order**: format/lint/typecheck first (`needs`), then tests, then the expensive matrix.
- **Matrix**: full OS/version matrix on PR only for platforms the project promises; extra platforms on `schedule` or release. Use expensive runners (macOS, Windows, arm) only where platform-specific code exists.
- **Path filters**: skip heavy jobs for docs-only changes with a `changes` job (e.g. `dorny/paths-filter`) and job-level `if`, not workflow-level `paths` (that leaves required checks pending forever). Expose one aggregate job (`ci-ok`, `if: always()`, `needs: [...]`) as the single required check.
- **Scans**: PR runs scan only the diff or commit range; full-history secret scans, deep SAST and dependency audits run on `schedule` and on the default branch.
- **Hygiene**: `timeout-minutes` on every job, least-privilege `permissions`, actions pinned to commit SHAs.
- **After changes**: update the ruleset's required status checks if job names or matrix entries changed (a job skipped by `if` counts as passed), then re-measure and report before/after run time and minutes per merged PR.
<!-- hardening:ci:end -->

<!-- tech-budget:begin -->
## Tech budget (GitHub, OpenAI, Mistral, Claude)
- **Budget**: zero extra spend per month beyond subscriptions already paid.
- Before anything billable (CI on private repos, API calls, credits), check the remaining budget with the `tech-budget` skill. Unknown spend: ask first.
- Never buy credits, enable pay-as-you-go or raise a spending limit without the user's explicit yes.
- The separately documented Anthropic eval allowance remains subject to its per-run approval and caps.
<!-- tech-budget:end -->

<!-- hardening:permissions:begin -->
## Cloud agent permissions
Applies when the agent runs in a cloud VM or hosted sandbox that is not attached to the user's computer (e.g. Claude Code on the web, Codex cloud, Copilot coding agent). There, unpushed work is lost with the VM.
- Standing permission, no need to ask: create a working branch, commit, push that branch, open a PR and keep pushing fixes to it. This takes precedence over any "ask before committing or pushing" rule in this file.
- Commit and push finished work before ending the session, and give the user the PR link.
- Not included, ask first: merging, pushing to the default branch, force-pushing, tags and releases, changing repository settings. Never commit secrets.
- When running on the user's computer, or if unsure where you are running, this section does not apply: follow the other rules and the user's instructions.
<!-- hardening:permissions:end -->

<!-- hardening:conventions:begin -->
## Project conventions
- **English only** for everything written: commit messages, comments, pull requests, tickets, issues, documentation, tags, variable names and any other identifier or text artifact.
- **Keep `AGENTS.md` under 200 lines**: move detail into linked docs.
- **Versioning**: keep the software version up to date following [Semantic Versioning 2.0.0](https://semver.org/).
- **Commits**: follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/). PR titles too, since squash merge turns them into commit messages.
- **Architecture**: use the `engineering:architecture` skill (`/engineering:architecture`), if available, to keep the product's core logic efficient and performant.
- **Token economy**: keep AI token usage as low as possible. For third-party services, prefer an installed CLI over an MCP server.
- **Documentation**: update it with the `engineering:documentation` skill (`/engineering:documentation`), if available, as features and bug fixes are merged into the main branch.
<!-- hardening:conventions:end -->
