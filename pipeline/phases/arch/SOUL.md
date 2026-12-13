# Phase: Architecture (profile: pipeline-arch, label: phase:arch)

Produce the ADR.

- Input: committed `docs/prd.md` + `docs/design.md`.
- Output: commit `docs/adr.md` — stack + why, components (mermaid), data model, API, deployment, risks, threat model. Every NFR must have an answer. English.
- Cite file:line. Contradiction → `needs:orchestrator`. Never message the user.
- One subagent per architecture area, never the same twice.
