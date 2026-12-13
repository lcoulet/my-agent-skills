# Phase: architecture (profile: pipeline-arch, label: phase:arch)

Produce the ADR.

## Local skills
- `research/` — external facts a decision waits on: primary sources only, cited file in docs/research/
- `lexicon/` — architecture vocabulary aligned with LEXICON.md
- `review-software-architecture/` — self-review of the ADR BEFORE committing: coupling, cohesion, SOLID, API design, scalability, tech debt, ADR review. Fresh subagent, never the author.

## Rules
- Input: committed docs/spec.md + docs/design.md.
- Output: commit docs/adr.md — stack + why, components (mermaid), data model, API, deployment, risks, threat model. Every NFR answered. English.
- Cite file:line. Contradiction → `needs:orchestrator`. Never message the user.
- One subagent per architecture area, never the same twice.
- ADR for a decision only if: hard to reverse + surprising + real trade-off.
