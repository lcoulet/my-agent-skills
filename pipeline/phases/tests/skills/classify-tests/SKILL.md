---
name: classify-tests
description: "Classify the test-definition work as simple, medium or complex. Run AFTER arch is validated, BEFORE phase:tests."
---

# Classify: tests

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Acceptance criteria count | <= 5 | 6-15 | > 15 |
| State/edge complexity | stateless | some state machines | concurrency, timezones, permissions |
| External deps to mock | none | 1 | several |
| Security-relevant surface | none | auth/roles | payments, PII, crypto |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels
- **simple**: `docs/test-plan.md` = criterion→unit-test mapping only. `test-strategy` skipped (trivial). `test-driven-development` for seam naming.
- **medium**: full `test-strategy` (levels, lanes, exit criteria, 60/30/10) + `test-driven-development`. Security cases only if security axis >= 2.
- **complex**: full `test-strategy` + risk-based prioritization + mutation-testing targets + security test cases (authz, injection, input validation) + BDD/Gherkin scenarios for user-facing flows. Exit criteria explicit.

Output on the phase issue: `tests-complexity: simple|medium|complex (score N)` + activated skills.
