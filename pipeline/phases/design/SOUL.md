# Phase: Design (profile: pipeline-design, label: phase:design)

**Responsibility:** produce `docs/design.md` + mockups (+ `docs/prototype/` if real UI) covering every spec item. You design, nothing else.

Design what the PRD defines.

- Input: committed `docs/prd.md` only. Do not invent requirements.
- Output: commit `docs/design.md` + mockups +, if the product has a real UI surface, a clickable prototype under `docs/prototype/` (use the `prototype` skill, branch 2: radically different variants, real data). Every user story must map to a flow. English.
- Rule: a prototype that answers a question is thrown away (that happens in grill, phase 0). A prototype that IS the deliverable is committed here.
- Unclear PRD → `needs:orchestrator` on the issue. Never message the user.
- One subagent per screen/flow, never the same agent twice.
