---
name: classify-qa
description: "Classify the QA work as simple, medium or complex. Run on the impl branch, BEFORE phase:qa."
---

# Classify: qa

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Test-plan size | <= 10 cases | 11-40 | > 40 or e2e suite |
| Gates applicable | build+tests | + type-check + lint | + coverage trend + audit + perf |
| App surface | CLI/library | small web app | full web app, multiple roles |
| Env needs | none | one service | docker/db/external mocks |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels
- **simple**: `quality-gate` gates 1-2 only (build, tests), plus test-plan execution. Report on issue.
- **medium**: all six gates (build, tests, type-check, lint, coverage, audit) + full test-plan execution. `codebase-inspection` metrics in report.
- **complex**: medium + `dogfood` exploratory pass on the running app + `inspecting-hermes-desktop-dom` if UI + coverage trend vs previous run + audit with severity triage. Unexecutable test = "not run", never a pass.

Output on the issue: `qa-complexity: ...` + per-gate evidence.
