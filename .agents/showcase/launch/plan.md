# Launch plan (draft; nothing here has been published)

## Gates before any traffic
1. Claude Desktop marketplace install works (PR "plugin marketplace manifests" merged; maintainer confirms the skill appears).
2. LLM evals re-run on the new fixtures and the table in the README/CHANGELOG claims only what they show.
3. A real agent-session demo (Claude Code analyzing a studio) replaces or complements the terminal validator GIF.
4. Pages site is live and the social preview exists.

## Calendar (relative to gate 3 passing, "L")
| When | Channel | Action | Owner approval |
| --- | --- | --- | --- |
| L-3d | GitHub repo | About text and topics (`claude-code`, `agent-skills`, `design-system`, `design-tokens`, `ui-design`) | maintainer |
| L-3d | skills.sh | Confirm listing at skills.sh/ifthenelse/designcompiler | none (automatic) |
| L | Claude plugin directories / community lists | Submit per each list's current rules (verify eligibility first) | maintainer |
| L | X | One post with demo GIF | maintainer |
| L+1d | Reddit (r/ClaudeAI, r/ClaudeCode) | Feedback post, follow each sub's self-promotion rules | maintainer |
| L+2d | Hacker News "Show HN" | Only if gate 3 demo is strong; weekday morning US time | maintainer |
| L+7d | Follow-up | Share what changed after feedback; update CHANGELOG | maintainer |

Product Hunt is skipped: the audience for an agent skill is on GitHub, skills.sh and Reddit.

## Metrics
Stars, `npx skills add` installs on skills.sh, issues opened, marketplace installs if exposed.
