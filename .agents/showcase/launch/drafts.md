# Draft posts (not published; edit before use)

## X
Asking a coding agent to "make it look like <studio>" works once, then the style is forgotten.

DesignCompiler extracts a studio's visual language into a Visual DNA saved in your repo, then six agents build an original identity and UI from it. Business logic stays untouched.

npx skills add ifthenelse/designCompiler
https://github.com/ifthenelse/designCompiler

## Reddit (r/ClaudeAI), feedback post
Title: I built a skill that turns a design studio's visual language into a persistent spec your agent reuses

I kept re-explaining a style to Claude Code every session, so I made DesignCompiler. It analyzes a studio or portfolio, writes a Visual DNA (palette, type, geometry, constraints; each rule tagged observed or interpreted) into the repo, and uses it for identity, design system, UX audit and redesign. It must not copy a studio's marks or change app logic.

Install: `npx skills add ifthenelse/designCompiler` or `/plugin marketplace add ifthenelse/designCompiler`.
What I'd like feedback on: is the observed/interpreted split useful, and which studios would you test it on? Repo: https://github.com/ifthenelse/designCompiler

## Show HN
Title: Show HN: DesignCompiler – persist a studio's visual language as a spec for coding agents
Body: same as the Reddit text, first line plus a link to the demo and the evals README. Mention current limits: Codex support is untested end to end; eval scores are early.
