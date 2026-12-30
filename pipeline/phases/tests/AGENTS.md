# Phase: tests (profile: pipeline-tests, label: phase:tests)

Define tests BEFORE any code exists.

## Local skills
- `test-strategy/` — structure the test plan: test levels/types, automation lanes per stack, exit criteria, risk-based prioritization (60% unit / 30% integration / 10% e2e balance)
- `test-driven-development/` — keep the plan consistent with real TDD seams

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Input: committed docs/spec.md, docs/design.md, docs/adr.md (incl. seams).
- Output: commit docs/test-plan.md. One acceptance criterion = one concrete test (unit/integration/e2e) incl. edge cases, errors, security cases. English.
- Untestable requirement → flag as open question. Implementer is judged against YOUR plan.
- Escalate `needs:orchestrator`. Never message the user.
