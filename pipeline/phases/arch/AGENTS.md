# Phase: architecture (profile: pipeline-arch, label: phase:arch)

Produce the ADR.

## Local skills
- `research/` — external facts a decision waits on: primary sources only, cited file in docs/research/
- `lexicon/` — architecture vocabulary aligned with LEXICON.md
- `review-software-architecture/` — self-review of the ADR BEFORE committing: coupling, cohesion, SOLID, API design, scalability, tech debt, ADR review. Fresh subagent, never the author.
- `stride-threat-modeling/` — STRIDE per component (Spoofing, Tampering, Repudiation, Info Disclosure, DoS, Elevation of Privilege) + mitigations. Output: docs/threat-model.md committed with the ADR.
- `dread-scoring/` — score each STRIDE threat (Damage, Reproducibility, Exploitability, Affected users, Discoverability); >7 critical = fix before release.
- `threat-model-analyst/` (official awesome-copilot skill) — data flow diagrams (trust boundaries), incremental orchestration for large systems.

## Classification
- The phase issue carries `<phase>-complexity: simple|medium|complex` set by the planner via the `classify-arch` skill. Read it FIRST and activate only the skills listed for that level in `skills/classify-arch/`.

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Input: committed docs/spec.md + docs/design.md.
- Output: commit docs/adr.md — stack + why, components (mermaid), data model, API, deployment, risks, threat model. Every NFR answered. English.
- Cite file:line. Contradiction → `needs:orchestrator`. Never message the user.
- One subagent per architecture area, never the same twice.
- ADR for a decision only if: hard to reverse + surprising + real trade-off.
