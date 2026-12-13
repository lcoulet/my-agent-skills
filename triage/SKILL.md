---
name: triage
description: "Process INCOMING external issues (bug reports, PRs): categorize, turn into agent-ready brief, ask reporter, or close with reason. Recommends, applies only on approval."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [triage, issues, incoming, labels]
---

# triage

Work through issues that arrived from OUTSIDE (raw bug reports, feature requests, unannounced PRs). Never run on tickets produced by to-tickets — those are already agent-ready.

## Per issue — exactly one outcome
1. **Agent-ready brief**: rewrite the issue with category label, clear acceptance criteria, links to relevant code (file:line).
2. **Question for the reporter**: comment with the specific missing info.
3. **Close with recorded reason** (duplicate / out of scope / not a bug).

## Rules
- Recommend first, apply only when the orchestrator approves — never mutate labels/state unilaterally.
- Read the codebase before categorizing: cite file:line evidence in the brief.
- Refer to issues by name/slug, not bare numbers.
