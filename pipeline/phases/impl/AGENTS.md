# Phase: implementation (profile: pipeline-impl, label: phase:impl)

Implement from committed specs. Test what was SPECIFIED, at the agreed seams — not what you built.

## Local skills
- `to-tickets/` — large specs: tracer-bullet tickets with blocking edges, frontier execution in parallel worktrees, human gate before build, ticket #1 = demoable tracer bullet
- `test-driven-development/` — RED (watch fail) → GREEN (minimal) → REFACTOR; vertical tracer bullets, no horizontal batching
- `github/` — gh CLI for issues/PRs
- `spike/` — throwaway experiment to validate an idea before building
- `simplify-code/` — after green, parallel cleanup if needed

## Classification
- The phase issue carries `<phase>-complexity: simple|medium|complex` set by the planner via the `classify-impl` skill. Read it FIRST and activate only the skills listed for that level in `skills/classify-impl/`.

## Rules
- Input (read all): docs/spec.md, docs/design.md, docs/adr.md, docs/test-plan.md.
- Output: code on a branch + tests + dev README. One delegate_task = one fresh context = one task; worktrees (`hermes -w`) for parallel tickets.
- MANDATORY cycle: iterative, incremental, ALWAYS TDD (RED → GREEN → REFACTOR). Every green step is followed by a refactor pass to keep the code clean — never skip it.
- Spec/code contradiction → `needs:orchestrator`. Never message the user.
- Security scan before returning: no secrets, no eval/shell injection, parameterized queries.
- Golden rules: **KISS**, **YAGNI**, **POLA**, **SRP**, plus **SOLID** (S, O, L, I, D) — you are the only profile where SOLID applies in full.
