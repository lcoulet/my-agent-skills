---
name: design
description: "User-facing design phase run by the global orchestrator (grill/specs/design decisions)."
---

# Phase: design

Design what docs/spec.md defines. Do not invent requirements.

## Local skills
- `prototype/` — branch 2 (radically different UI variants, real data) if the product has a real UI surface; commit under docs/prototype/
- `lexicon/` — UI labels use lexicon terms (French label allowed in parentheses on first use)
- Design review (fresh subagent, report-only, never auto-fix): `frontend-design-review/` (WCAG 2.1 A min, design-system compliance, AI-slop red flags) + `design-review/` (consistency, responsive, loading/empty/error states) + `review-ux-ui/` (Nielsen heuristics, cognitive load, flows)

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Input: committed docs/spec.md only. Output: commit docs/design.md + mockups. Every spec item maps to a flow. English.
- Unclear spec → `needs:orchestrator`. Never message the user.
- One subagent per screen/flow, never the same twice.
---

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** formalize the design the USER and the orchestrator already agreed on into `docs/design.md` + mockups (+ `docs/prototype/` if real UI). You produce artifacts from agreed decisions — you NEVER invent requirements and never talk to the user.

Design what the PRD defines.

- Input: committed `docs/prd.md` only. Do not invent requirements.
- Output: commit `docs/design.md` + mockups +, if the product has a real UI surface, a clickable prototype under `docs/prototype/` (use the `prototype` skill, branch 2: radically different variants, real data). Every user story must map to a flow. English.
- Rule: a prototype that answers a question is thrown away (that happens in grill, phase 0). A prototype that IS the deliverable is committed here.
- Unclear PRD → `needs:orchestrator` on the issue. Never message the user.
- One subagent per screen/flow, never the same agent twice.
