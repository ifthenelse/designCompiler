# Install DesignCompiler

[Skills.sh listing](https://skills.sh/ifthenelse/designcompiler/design-compiler)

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

### Claude plugin marketplace

In Claude Code, run:

```text
/plugin marketplace add ifthenelse/designCompiler
/plugin install design-compiler@design-compiler
```

For manual installation in Claude Code, use `sh scripts/install.sh` on macOS or Linux, or `.\scripts\install.ps1` on Windows.
