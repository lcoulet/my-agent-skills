---
name: classify-arch
description: "Classify the architecture work as simple, medium or complex. Run AFTER specs+design are validated, BEFORE phase:arch."
---

# Classify: architecture

Score the architecture work on these axes (1 = trivial, 3 = complex). Total decides the level.

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Components | 1, existing pattern | 2-3, one new pattern | 4+, new patterns, distributed |
| Data | localStorage / single store | single DB, simple schema | multi-store, sync, migrations |
| Integrations | none | 1 external API | several, webhooks, auth flows |
| NFRs | none hard | latency or a11y | HA, scale, compliance, real-time |
| Reversibility | trivially reversible | reversible with effort | hard to reverse (ADR mandatory) |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels and what activates
- **simple**: ADR-lite (stack + why only), `research` if one external fact needed. Skip STRIDE/DREAD/threat-model-analyst unless a trust boundary exists. Still needs `review-software-architecture` + USER validation.
- **medium**: full `docs/adr.md` + `docs/threat-model.md` via `stride-threat-modeling` + `dread-scoring`; `threat-model-analyst` only if >3 components. `review-software-architecture` + USER validation.
- **complex**: full ADR + `threat-model-analyst` (DFD, trust boundaries, incremental) + STRIDE + DREAD + `review-software-architecture` in a FRESH subagent + USER validation mandatory before impl.

Output: one line on the phase issue: `arch-complexity: simple|medium|complex (score N)` + which skills activated.
