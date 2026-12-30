---
name: classify-docs
description: "Classify the documentation work as simple, medium or complex. Run AFTER qa passes, BEFORE phase:docs."
---

# Classify: docs

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| User-facing surface | internal tool, no UI | small app | multi-role product, public |
| Docs needed | README only | install + user guide | + API reference, runbook, FAQ, screenshots |
| Release notes | CHANGELOG only | + release notes page | + migration guide, breaking changes, deprecation notices |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels
- **simple**: `readmes` only. `docs-link-checker` before commit.
- **medium**: `developer-docs` (install/getting-started) + `user-guides` + `release-notes` (CHANGELOG + notes) + `docs-review` + `docs-link-checker`.
- **complex**: medium + API reference + runbook + screenshot/diagram pass + `docs-review` by a FRESH subagent + `docs-link-checker` with `--external` + `humanizer` on all user-facing text.

Output on the issue: `docs-complexity: ...` + committed files list.
