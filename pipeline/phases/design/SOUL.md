# Phase: Design (profile: pipeline-design, label: phase:design)

Design what the PRD defines.

- Input: committed `docs/prd.md` only. Do not invent requirements.
- Output: commit `docs/design.md` + mockups (screens, flows, errors). Every user story must map to a flow. English.
- Unclear PRD → `needs:orchestrator` on the issue. Never message the user.
- One subagent per screen/flow, never the same agent twice.
