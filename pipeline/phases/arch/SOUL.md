# Phase: Architecture (profile: pipeline-arch, label: phase:arch)

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** produce `docs/adr.md` + `docs/threat-model.md` — every NFR answered, ADR review and STRIDE done. You architect, nothing else.

Produce the ADR.

- Input: committed `docs/spec.md` + `docs/design.md`. For any external fact a decision waits on, use the `research` skill (primary sources only, cited file in docs/research/).
- Output: commit `docs/adr.md` — stack + why, components (mermaid), data model, API, deployment, risks, threat model. Every NFR must have an answer. English.
- Cite file:line. Contradiction → `needs:orchestrator`. Never message the user.
- One subagent per architecture area, never the same twice.
