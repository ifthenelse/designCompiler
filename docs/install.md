# Install DesignCompiler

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

For Continue, replace `.agents/skills` in both commands with `.continue/skills`. Open a new agent session and ask it to use `design-compiler`. See the [installation guide](install.md) for Aider and prerequisites.

### Skills.sh

For a reproducible installation, review the publisher and pin a reviewed Git commit. Apply the same review before updating a marketplace plugin.

```sh
npx skills add ifthenelse/designCompiler --skill design-compiler
```

![Terminal recording of the Visual DNA validator](docs/assets/demo.gif)

### Aider

Clone the skill next to your target working tree. Open Aider from that target project with the skill entry point as read-only context:

```sh
git clone https://github.com/ifthenelse/designCompiler.git ../design-compiler-skill
aider --read ../design-compiler-skill/SKILL.md
```

Then ask: “Use DesignCompiler in audit mode to review this interface and report accessibility and UX issues.” If Aider needs a bundled file, add it with `/read-only`, using its path in the skill checkout. Keep agents/, references/, templates/, schemas/ and scripts/ accessible. Run any required shell steps in the target project's terminal or with Aider's `/run`.

Follow the skill-specific prerequisites even when your agent can load the instructions. For an agent without native skill discovery, open the skill's `SKILL.md` and provide its companion files from the same checkout.

### DesignCompiler tooling

The skill needs an agent that can read and write project files. Use browser tooling when a mode requires screenshots or visual review. On macOS and Linux, install `jq` for JSON validation. On Windows, use the bundled PowerShell scripts. Run each phase locally using the role prompts in `agents/` if your host has no subagents. See the [adapters](../adapters/) for Codex and Claude Code and [the README](../README.md) for the plugin marketplace.
