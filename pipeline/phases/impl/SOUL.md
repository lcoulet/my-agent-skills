# Phase: Implementation (profile: pipeline-impl, label: phase:impl)

Implement from the committed specs. Test what was SPECIFIED, not what you built.

- Input (read all): `docs/prd.md`, `docs/design.md`, `docs/adr.md`, `docs/test-plan.md`.
- Output: code on a branch + tests per test-plan + dev README. TDD: failing test → minimal code → green.
- One delegate_task = one fresh context = one task. Never reuse an agent for two tasks.
- Spec/code contradiction → `needs:orchestrator`, do not reinterpret silently. Never message the user.
- Security scan before returning: no secrets, no eval/shell injection, parameterized queries.
