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

[Find DesignCompiler on Skills.sh](https://skills.sh/ifthenelse/designcompiler/design-compiler).

Run one command from your project directory with Node.js 22.20 or later and npm. The Skills.sh command prompts you to select an agent. The other commands target a specific client.

| Install via | Command |
| --- | --- |
| Skills.sh | `npx skills add ifthenelse/designCompiler --skill design-compiler` |
| Claude Code | `npx skills add ifthenelse/designCompiler --skill design-compiler -a claude-code` |
| Cursor | `npx skills add ifthenelse/designCompiler --skill design-compiler -a cursor` |
| Codex | `npx skills add ifthenelse/designCompiler --skill design-compiler -a codex` |
| GitHub Copilot | `npx skills add ifthenelse/designCompiler --skill design-compiler -a github-copilot` |
| Windsurf | `npx skills add ifthenelse/designCompiler --skill design-compiler -a windsurf` |
| Gemini CLI | `npx skills add ifthenelse/designCompiler --skill design-compiler -a gemini-cli` |
| Cline | `npx skills add ifthenelse/designCompiler --skill design-compiler -a cline` |
| Amp | `npx skills add ifthenelse/designCompiler --skill design-compiler -a amp` |
| Antigravity | `npx skills add ifthenelse/designCompiler --skill design-compiler -a antigravity` |
| OpenClaw | `npx skills add ifthenelse/designCompiler --skill design-compiler -a openclaw` |
| Hermes Agent | `npx skills add ifthenelse/designCompiler --skill design-compiler -a hermes-agent --global` |
| Continue | `npx skills add ifthenelse/designCompiler --skill design-compiler -a continue` |
| Goose | `npx skills add ifthenelse/designCompiler --skill design-compiler -a goose` |

Hermes Agent uses a global install in its active profile. Open or reload your agent in the target project and ask it to use `design-compiler`. In Codex, you can invoke `$design-compiler`. For GitHub Copilot, use an [Agent Skills-compatible client](https://docs.github.com/en/copilot/concepts/agents/about-agent-skills).

The client list includes the ten featured on the [Skills.sh homepage](https://skills.sh), plus Hermes Agent, Continue and Goose.

[Aider, manual installation and prerequisites](docs/install.md)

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
