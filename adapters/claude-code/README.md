# Claude Code

macOS/Linux: `sh scripts/install.sh [--copy]`. Windows (PowerShell): `.\scripts\install.ps1 [-Copy]` (uses a junction, no admin needed).

Or: `npx skills add ifthenelse/designCompiler`. Agents in `agents/` are subagent definitions; to use them as native subagents also copy them to `~/.claude/agents/` (PowerShell: `Copy-Item agents\*.md $HOME\.claude\agents\`).
