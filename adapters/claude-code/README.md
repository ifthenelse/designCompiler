# Claude Code

Any OS (Node >= 18):
```bash
node scripts/install.mjs          # link (junction on Windows)
node scripts/install.mjs --copy   # or copy
```
Or: `npx skills add ifthenelse/designCompiler`. Agents in `agents/` are subagent definitions; to use them as native subagents also copy them to `~/.claude/agents/` (PowerShell: `Copy-Item agents\*.md $HOME\.claude\agents\`).
