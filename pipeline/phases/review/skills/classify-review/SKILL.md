---
name: classify-review
description: "Classify the review work as simple, medium or complex. Run on the impl diff, BEFORE phase:review."
---

# Classify: review

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Diff size | <= 100 lines | 100-500 | > 500 or generated code |
| Spec compliance risk | obvious | needs checking | multi-file behavior change |
| Security surface in diff | none | auth/input handling | secrets, crypto, permissions |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels
- **simple**: `code-review-2-axes` with a SINGLE subagent reviewing both axes sequentially (small diff, no isolation needed). `requesting-code-review` static scan only.
- **medium**: `code-review-2-axes` with TWO fresh subagents (Standards vs Spec), separate verdicts + `requesting-code-review` full (scan, baseline tests, auto-fix max 2 cycles).
- **complex**: 2-axes review + `systematic-debugging` on any reported bug + `requesting-code-review` full + re-review by ANOTHER fresh subagent after fixes. Verdicts never blended.

Output on the issue: `review-complexity: ...` + activated skills.
