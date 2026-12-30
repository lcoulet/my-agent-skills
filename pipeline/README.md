# Multi-Agent Pipeline — Setup Guide

Two-level software development pipeline: one global orchestrator supervises one
phase orchestrator per phase. See `../multi-agent-pipeline/SKILL.md` for the full
architecture, communication channels, guardrails and escalation rules.
Domain terms are maintained in `docs/LEXICON.md` via the `lexicon` skill.
Skills at repo root (adapted from Matt Pocock's skills): `to-spec`, `to-tickets`,
`prototype`, `research`, `code-review-2-axes`, `triage`. Each phase AGENTS.md lists
its local `skills/`.

## Phases (sequential, one GitHub issue label each)

| Order | Phase | Label | Artifact produced |
|---|---|---|---|
| 0 | grill — RUN BY THE ORCHESTRATOR with the user (throwaway protos allowed) | — | sharpened idea → feeds specs |
| 1 | specs — DISCUSSION with user by orchestrator, then `phase:specs` formalizes | `phase:specs` | `docs/spec.md` |
| 2 | design — DISCUSSION with user by orchestrator, then `phase:design` formalizes | `phase:design` | `docs/design.md` + mockups + `docs/prototype/` if real UI |
| 3 | architecture | `phase:arch` | `docs/adr.md` + `docs/threat-model.md` |
| 4 | tests | `phase:tests` | `docs/test-plan.md` |
| 5 | implementation | `phase:impl` | code + inline dev docs |
| 6 | review | `phase:review` | review report on issue |
| 7 | security | `phase:security` | security report on issue |
| 8 | qa | `phase:qa` | gate + test execution results on issue |
| 9 | docs | `phase:docs` | `docs/install.md`, `docs/user-guide.md`, `CHANGELOG.md` |

## Install on a Hermes instance

```bash
git clone https://github.com/lcoulet/my-agent-skills.git
cd my-agent-skills

# One command deploys all profiles: SOUL.md + AGENTS.md + skills/ per phase
./pipeline/install.sh
```

`install.sh` does, for the global orchestrator and each phase:
1. `hermes profile create <name>` (idempotent)
2. copy `orchestrator/SOUL.md` or `phases/<phase>/SOUL.md` into `~/.hermes/profiles/<name>/SOUL.md`
3. copy `phases/<phase>/AGENTS.md` into the profile root (Hermes reads it automatically)
4. copy `phases/<phase>/skills/*` into the profile `skills/` directory

Each phase profile then runs a cron polling its issue label:
```bash
gh issue list --label phase:<phase> --assignee @me --state open
```
It takes the issue, works, commits the artifact, comments the result, closes the issue.

## Group rooms (Bot Mode) — one per phase

Create one room per phase for INTRA-phase coordination only (2-6 member bots):
`pipeline-specs`, `pipeline-design`, `pipeline-arch`, `pipeline-tests`,
`pipeline-impl`, `pipeline-review`, `pipeline-security`, `pipeline-qa`, `pipeline-docs`.

Rules:
- Add the phase orchestrator bot + its subagent bots as members. A bot belongs to ONE group only.
- The global orchestrator is NEVER a resident member: it posts directives with
  `/group send <room> <message>` and supervises by reading the durable room log.
- Never one mega-room where all roles mix. Rooms coordinate; issues and committed
  artifacts decide.

## Hard invariants (see SKILL.md)

- User talks ONLY to the global orchestrator.
- Inter-phase handoff = committed artifacts only, gated by the orchestrator.
- No agent verifies its own work; review/security/qa are always fresh contexts.
- With small models: systematic security gate, strict artifact schemas,
  tests before code, max 2 fix cycles then escalate.
