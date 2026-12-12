# Market discovery and positioning (2026-12-12)

Evidence is from public listings found by web search on this date; claims are limited to what those pages state. Not verified by running the tools.

## Who needs it
Developers and designers using coding agents (Claude Code, Codex) who want an app to look like a specific studio's design language without re-explaining the style every session.

## Alternatives
| Alternative | What it does | Gap DesignCompiler fills |
| --- | --- | --- |
| [Anthropic frontend-design](https://claude.com/marketplace/plugins/frontend-design) | First-party plugin that adds a design process before UI code is written | A taste layer with no persisted, source-specific language; one tester reports it did not change whether the code worked |
| [jezweb design-system](https://skills.sh/jezweb/claude-skills/design-system) | Builds a DESIGN.md from a live site, HTML file or screenshot | Output is a style doc; no identity/logo, UX audit, redesign or critic loop |
| [arvindrk/extract-design-system](https://github.com/arvindrk/extract-design-system) | Pulls colors, type, spacing, radius, shadows from a URL into JSON/CSS tokens, plus an MCP server | Tokens only, from one page |
| [Google Stitch extract-design-md](https://tessl.io/registry/skills/github/google-labs-code/stitch-skills/stitch-extract-design-md) | Derives DESIGN.md from frontend source | Works from code, not from a studio's portfolio |
| Manual | Screenshots pasted into chat each session | Inconsistent, forgotten between sessions |

## Positioning
For people who ask an agent to restyle an app like a design studio, DesignCompiler extracts that studio's language once into a Visual DNA stored in the repo (every rule tagged observed or interpreted), then runs six specialist agents to produce an original identity and UI. Unlike token extractors it also audits UX, keeps business logic untouched, and refuses to copy a studio's marks.

Proof points to lead with (all in the repo): schema-validated `design-dna.json`, original-logo rule, preserve-logic rule with tests, CI on Linux/macOS/Windows, model-judged evals with a with/without-skill baseline (see `evals/README.md`; current scores are not yet a selling point).

## Evidence gaps
No usage or install numbers yet (skills.sh shows 0 installs). Competitor features are as listed on their public pages, not tested. Direct comparison claims should stay out of public copy until tested.
