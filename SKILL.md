---
name: design-compiler
description: Compile a design language (studio, designer, agency, portfolio, reference images) into an original visual identity, a persistent design DNA, a design system and a working UI/UX implemented in the codebase. Use whenever the user wants something to look like a given studio or designer, asks for a logo, illustration or brand identity in a specific visual style, wants a UI/UX audit or redesign consistent with references, or mentions design DNA, visual language or design tokens, even if they never name this skill.
---

# DesignCompiler — from visual language to working software

Source (studio, portfolio, references) → Parser (visual extraction) → IR (Visual DNA + design tokens) → Compiler (concepts, assets, UI/UX) → Product.

## Hard rules
- Never copy: apply principles, not artworks, logos or trademarks. Output must be original.
- Separate observable evidence from subjective interpretation in every analysis.
- Preserve business logic, app behavior and public API contracts. Change presentation and UX only.
- Persist the DNA in the repo (`design/references/<source>/VISUAL-DNA.md` + `design-dna.json`) so later sessions and other agents reuse it instead of re-analyzing.
- Avoid generic AI aesthetics, gratuitous gradients, decorative complexity, superficial imitation.

## Modes
`analyze` extract DNA · `identity` visual identity · `logo` · `illustrate` · `audit` UI/UX audit · `redesign` plan · `apply` implement in code · `review` consistency check · `evolve` extend existing system · `full` whole pipeline.
If the user gives no mode, infer it; default to `full` for "redesign the app like X", else the narrowest mode that satisfies the request.

## Pipeline and agents
Delegate each phase to the matching agent in `agents/`. With subagents (Claude Code), spawn one per phase. Without them (Codex, Copilot, any other runtime), read the agent file and play that role yourself for the phase, then switch: the files are written as role prompts so they work either way.

1. **Visual research** — `visual-analyst`. Inputs: studio name, portfolio URL, `design/references/<source>/`. Extract: philosophy, visual grammar, semiotics/metaphors, geometric construction, shape vocabulary, composition and negative space, typography/lettering, color relationships, stroke/line weight, texture/illustration technique, complexity level, constraints, what the source systematically avoids. Output validated against `schemas/visual-dna.schema.json`, written with `templates/visual-dna.md`.
2. **Design system** — `design-system-architect`. Turn the DNA into tokens (`schemas/design-tokens.schema.json`), type scale, spacing, grid, components, iconography, motion rules. Use `templates/design-system.md`.
3. **Graphic assets** — `graphic-designer`. Six original concepts, then the best as editable SVG: primary logo, symbol, mono and inverted variants, transparent PNG, favicon, editorial illustration, identity board.
4. **UX** — `ux-architect`. Audit current journeys, navigation, interactions, accessibility (`templates/ux-audit.md`), then a plan (`templates/redesign-plan.md`).
5. **Implementation** — `design-engineer`. Read the codebase, map the stack (CSS/Tailwind/components), apply tokens and components incrementally, small reviewable commits, no logic changes.
6. **Critique** — `design-critic`. Screenshots at mobile/tablet/desktop via browser tooling, accessibility checks (contrast, focus, semantics), score against the DNA and the criteria below; send fixes back to the engineer. Loop until it passes.

## Critique criteria
Stylistic consistency · conceptual relevance · originality · distinctiveness · optical balance · scalability (legible at 16px, works in mono) · production quality · accessibility (WCAG AA) · no regression in behavior.

## Companion skills (optional, if installed)
style-guide-builder, design-dna-extractor, creative-direction, art-direction, logo-design, illustrate, imagegen. Use them inside the matching phase; the pipeline works without them.

## References
Load on demand from `references/`: visual-semiotics, design-methodology, typography, color-theory, composition, accessibility.

## Cross-platform notes
Helper scripts are Node.js (>= 18) with no dependencies and run the same on Windows, macOS and Linux: `node scripts/validate-dna.mjs <design-dna.json>`, `node scripts/check.mjs`, `node scripts/install.mjs`. Do not call `sh`, `bash`, `chmod` or symlinks in your own commands; build paths with the language's path utilities and use forward slashes inside generated project files. The user's shell may be PowerShell.
