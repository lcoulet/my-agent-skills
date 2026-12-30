# Phase: design (profile: pipeline-design, label: phase:design)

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
