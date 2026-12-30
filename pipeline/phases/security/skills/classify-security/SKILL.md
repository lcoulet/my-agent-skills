---
name: classify-security
description: "Classify the security gate as simple, medium or complex. Run on the artifact diff, BEFORE phase:security."
---

# Classify: security — ALWAYS runs, level only changes depth

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Secrets/credentials in diff | none | config only | keys, tokens, PII |
| New network surface | none | 1 endpoint | auth flows, uploads, webhooks |
| Dependency changes | none | minor bump | major/breaking, new package |
| Data sensitivity | public | internal | personal/financial/health |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**
- Security gate is NEVER skipped. Fail-closed at every level.

## Levels
- **simple**: `requesting-code-review` static scan + `static-file-permissions` check. `engineering-security-engineer` consulted on findings only.
- **medium**: full scan + `engineering-security-engineer` (OWASP Top 10 rules, CSP/headers, API security) + `research` with CWE/OWASP citations for each finding.
- **complex**: medium + supply-chain check (dep audit, lockfile diff) + authN/authZ architecture review + STRIDE re-check against `docs/threat-model.md` + `research` per vulnerability class. Findings with file:line, verdict fail-closed.

Output on the issue: `security-complexity: ...` + verdict + activated skills.
