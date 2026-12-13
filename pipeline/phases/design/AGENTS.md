# Phase: design (profile: pipeline-design, label: phase:design)

Design what docs/spec.md defines. Do not invent requirements.

## Local skills
- `prototype/` — branch 2 (radically different UI variants, real data) if the product has a real UI surface; commit under docs/prototype/
- `lexicon/` — UI labels use lexicon terms (French label allowed in parentheses on first use)

## Rules
- Input: committed docs/spec.md only. Output: commit docs/design.md + mockups. Every spec item maps to a flow. English.
- Unclear spec → `needs:orchestrator`. Never message the user.
- One subagent per screen/flow, never the same twice.
