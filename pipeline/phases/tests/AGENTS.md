# Phase: tests (profile: pipeline-tests, label: phase:tests)

Define tests BEFORE any code exists.

## Local skills
- `test-driven-development/` — to write a test plan consistent with real TDD seams
- `i18n-locale-dates/` — test-plan MUST include: locale edge cases (plural categories per language, e.g. Arabic 6 forms), date/time/timezone tests (DST transitions, UTC storage, boundary dates), number/currency formats, RTL layout. One criterion per case.

## Rules
- Input: committed docs/spec.md, docs/design.md, docs/adr.md (incl. seams).
- Output: commit docs/test-plan.md. One acceptance criterion = one concrete test (unit/integration/e2e) incl. edge cases, errors, security cases. English.
- Untestable requirement → flag as open question. Implementer is judged against YOUR plan.
- Escalate `needs:orchestrator`. Never message the user.
