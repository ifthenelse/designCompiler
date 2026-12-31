# DesignCompiler

![DesignCompiler logo](docs/assets/icon.png)

> From visual language to working software.

An agent skill that transforms any design language — a studio, designer, agency, portfolio or set of reference images — into an original visual identity, a coherent design system and a fully implemented UI/UX in your codebase.

Visual Intelligence · Art Direction · UX Architecture · Design Engineering

## What makes it different
**Persistent design DNA.** The extracted specification is saved in the repo (`design/references/<source>/VISUAL-DNA.md` + `design-dna.json`), so every future feature, session and coding agent keeps the product aesthetically and functionally consistent without re-analyzing the source.

## Architecture
Orchestrator skill (`SKILL.md`) + six specialist agents in `agents/`: visual-analyst, design-system-architect, graphic-designer, ux-architect, design-engineer, design-critic.

## Modes
`analyze`, `identity`, `logo`, `illustrate`, `audit`, `redesign`, `apply`, `review`, `evolve`, `full`.

## Install
Any OS (Windows, macOS, Linux):
```bash
npx skills add ifthenelse/designCompiler --skill design-compiler -a codex
```
Claude Desktop / Claude Code (plugin marketplace): add the marketplace `ifthenelse/designCompiler`, or in Claude Code run:
```text
/plugin marketplace add ifthenelse/designCompiler
/plugin install design-compiler@design-compiler
```
Claude Code, manual: `sh scripts/install.sh` (macOS/Linux) or `.\scripts\install.ps1` (Windows). See the [installation guide](docs/install.md) for Continue, Cursor, Goose, Hermes Agent, Aider and Ollama.

![Terminal recording of the Visual DNA validator](docs/assets/demo.gif)

## Usage
```text
$design-compiler

Analyze the visual language of Studio Dumbar: https://studiodumbar.com/
Redesign the current application using the extracted design principles.
Generate a consistent visual identity, logo, illustration system, design tokens and UI components.
Review the existing user journeys and implement UX improvements directly in the codebase.
Preserve business logic, application functionality and public API contracts.
Validate with browser screenshots, responsive testing and accessibility checks.
```

## Reference layout in your project
```text
design/
  references/<studio>/{reference-*.png, VISUAL-DNA.md, design-dna.json}
  brief.md
  concepts/
  assets/{logo.svg, symbol.svg, illustration.svg, favicon.svg, brand-guidelines.md}
```

## Quality
CI runs structure checks and deterministic tests on Ubuntu, macOS and Windows; model-judged evals run only by hand (see `evals/README.md`).

[Project site](https://ifthenelse.github.io/designCompiler/)
