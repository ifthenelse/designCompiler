# AGENTS.md

Instructions for AI agents working in this repository.

## Workflow

- `main` is protected: work on a branch and open a pull request.
- Run `git pull` on the branch when starting or resuming a task.
- Write commit messages and PR text in English.
- Commits follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/); versions follow [SemVer 2.0.0](https://semver.org/). Lefthook validates commit messages.
- Node is pinned in `.node-version`.

## Pull requests

- Merge PRs with **Squash and merge**. Never use merge commits or rebase merges.
- Fix the PR until all its non-skipped checks pass. Do not merge while any non-skipped check is failing or pending.
- After a PR is merged, delete its branch, both remote and local (the repository setting "Automatically delete head branches" should do the remote one; verify it, and delete manually if it did not).
