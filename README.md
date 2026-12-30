# my-agent-skills

Reusable Hermes Agent skills and a multi-agent software development pipeline,
maintained by Loic Coulet. MIT licensed.

## What's here

| Path | What it is |
|---|---|
| `multi-agent-pipeline/` | Core skill: two-level orchestration, channels (issues/artifacts/rooms), guardrails for small models, escalation rules. Start here. |
| `pipeline/` | Deployable pipeline: orchestrator profile + 7 execution-phase profiles, per-phase `AGENTS.md` + local `skills/`, `install.sh`, README with full flow. |
| `lexicon/` | Maintain `docs/LEXICON.md`: one canonical term per concept, updated inline during grilling. |
| `to-spec/` | Turn a grilled conversation into a committed `docs/spec.md` (adapted from Matt Pocock). |
| `to-tickets/` | Split a spec into tracer-bullet tickets with blocking edges, 6 slicing lenses, human gate (adapted from Pocock + itisparas + Atlassian). |
| `prototype/` | Throwaway code that answers one question: logic (single HTML) vs UI (variant switcher). |
| `research/` | Answer external questions from primary sources only; output = cited file in the repo. |
| `code-review-2-axes/` | Review on two independent axes (Standards vs Spec), verdicts never blended. |
| `triage/` | Process incoming external issues into agent-ready briefs; recommend only. |

## Quick start

```bash
git clone https://github.com/lcoulet/my-agent-skills.git
cd my-agent-skills
./pipeline/install.sh     # deploys all Hermes profiles (idempotent)
```

See `pipeline/README.md` for the full flow (grill → plan → user-validated specs/design/arch → execution phases → gates).

## Conventions

- All documentation in this repo is in English.
- Skills are plain `SKILL.md` files with YAML frontmatter; phase profiles also carry `AGENTS.md` + `SOUL.md`.
- Golden rules everywhere: KISS, YAGNI, POLA, SRP (SOLID in full for the impl profile).
