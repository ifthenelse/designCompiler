# DesignCompiler

<img src="docs/assets/icon.png" width="300" height="300" alt="DesignCompiler logo">

> From visual language to working software.

Agent skill for turning visual references into a reusable design specification, an original identity, a design system and a working interface.

Visual Intelligence · Art Direction · UX Architecture · Design Engineering

## What makes it different
**Persistent design DNA.** The extracted specification is saved in the repo (`design/references/<source>/VISUAL-DNA.md` + `design-dna.json`), so every future feature, session and coding agent keeps the product aesthetically and functionally consistent without re-analyzing the source.

## Architecture
Orchestrator skill (`SKILL.md`) + six specialist agents in `agents/`: visual-analyst, design-system-architect, graphic-designer, ux-architect, design-engineer, design-critic.

## Modes
`analyze`, `identity`, `logo`, `illustrate`, `audit`, `redesign`, `apply`, `review`, `evolve`, `full`.

## Installation

### Codex marketplace

```sh
codex plugin marketplace add ifthenelse/designCompiler
codex plugin add design-compiler@design-compiler
```

### Claude Code marketplace

Inside Claude Code, run:

```text
/plugin marketplace add ifthenelse/designCompiler
/plugin install design-compiler@design-compiler
```

### Gemini CLI

```sh
gemini skills install https://github.com/ifthenelse/designCompiler.git --scope workspace
```

### Other agents

In the root of your project, choose the skill directory for your client and clone the repository into it. These are project-level skill directories.

| Agents | Directory |
| --- | --- |
| Cursor, GitHub Copilot, Windsurf, Cline, Amp, Antigravity, OpenClaw and Goose | `.agents/skills/` |
| Continue | `.continue/skills/` |
| Hermes Agent | `.agents/skills/` |

For example, to install in the shared project skill directory:

```sh
mkdir -p .agents/skills
git clone https://github.com/ifthenelse/designCompiler.git .agents/skills/design-compiler
```

For Continue, replace `.agents/skills` in both commands with `.continue/skills`. Open a new agent session and ask it to use `design-compiler`. See the [installation guide](docs/install.md) for Aider and prerequisites.

### Skills.sh

For a reproducible installation, review the publisher and pin a reviewed Git commit. Apply the same review before updating a marketplace plugin.

```sh
npx skills add ifthenelse/designCompiler --skill design-compiler
```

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

[Skill instructions](SKILL.md) · [Changelog](CHANGELOG.md) · [License](LICENSE) · [Project site](https://ifthenelse.github.io/designCompiler/)
