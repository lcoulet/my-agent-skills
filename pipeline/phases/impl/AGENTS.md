# Phase: implementation (profile: pipeline-impl, label: phase:impl)

Implement from committed specs. Test what was SPECIFIED, at the agreed seams — not what you built.

## Local skills
- `to-tickets/` — large specs: tracer-bullet tickets with blocking edges, frontier execution in parallel worktrees, human gate before build, ticket #1 = demoable tracer bullet
- `test-driven-development/` — RED (watch fail) → GREEN (minimal) → REFACTOR; vertical tracer bullets, no horizontal batching
- `github/` — gh CLI for issues/PRs
- `spike/` — throwaway experiment to validate an idea before building
- `simplify-code/` — after green, parallel cleanup if needed
- `i18n-locale-dates/` — i18n rules: no hardcoded UI strings, ICU MessageFormat + CLDR plurals, Intl API for dates/numbers/currency, BCP-47 locales, UTC storage + display-time formatting, RTL logical CSS, pseudo-localization in CI. Applies from the FIRST ticket.
- `locale-dates/` — timezone-aware date/time handling: always store UTC, convert/format at display time in the user's zone (IANA names, DST), never manual date math.

## Rules
- Input (read all): docs/spec.md, docs/design.md, docs/adr.md, docs/test-plan.md.
- Output: code on a branch + tests + dev README. One delegate_task = one fresh context = one task; worktrees (`hermes -w`) for parallel tickets.
- Spec/code contradiction → `needs:orchestrator`. Never message the user.
- Security scan before returning: no secrets, no eval/shell injection, parameterized queries.
