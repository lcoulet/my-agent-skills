# Multi-Agent Pipeline — Setup Guide

Two-level software development pipeline: one global orchestrator (profile `pipeline`)
supervises one phase orchestrator per phase (profiles `pipeline-<phase>`).
See `../multi-agent-pipeline/SKILL.md` for architecture, channels, guardrails, escalation.

## How it works

1. You talk ONLY to the global orchestrator. It GRILLS you first (eliminate all unknowns),
   then plans via a planner subagent, and asks whether you validate each phase or auto-run.
2. Specs and design are discussed WITH you by the orchestrator (decision phases).
   A fresh reviewer subagent challenges each artifact BEFORE it is shown to you.
   You validate the architecture before implementation starts.
3. Execution phases run as GitHub issues labeled `phase:<phase>`, picked up by cron
   on the matching phase profile. Inter-phase handoff = committed artifacts only,
   gated (security included) by the orchestrator.
4. Pipeline length depends on task type: feature/complex = full pipeline;
   spec change = coherence review + full pipeline; trivial change/bugfix/simple dep bump
   = impl + qa only.

## Phases

| # | Phase | Who runs it | Label | Artifact |
|---|---|---|---|---|
| 0 | grill | orchestrator, with you (`grill` skill) | — | sharpened idea (throwaway protos OK) |
| 1 | specs | orchestrator + you (`specs` skill), then reviewer subagent | `phase:specs` only for formalization | `docs/spec.md` |
| 2 | design | orchestrator + you (`design` skill), then reviewer subagent | `phase:design` only for formalization | `docs/design.md` + mockups + `docs/prototype/` |
| 3 | arch | `pipeline-arch` (+ arch-review subagent, then YOU validate) | `phase:arch` | `docs/adr.md` + `docs/threat-model.md` |
| 4 | tests | `pipeline-tests` | `phase:tests` | `docs/test-plan.md` |
| 5 | impl | `pipeline-impl` (TDD + refactor mandatory) | `phase:impl` | code + tests + dev README |
| 6 | review | `pipeline-review` (2 axes) | `phase:review` | review report on issue |
| 7 | security | `pipeline-security` (fail-closed) | `phase:security` | security report on issue |
| 8 | qa | `pipeline-qa` (6 gates + test execution) | `phase:qa` | gate results on issue |
| 9 | docs | `pipeline-docs` | `phase:docs` | `docs/install.md`, `docs/user-guide.md`, `CHANGELOG.md` |

## Install on a Hermes instance

```bash
git clone https://github.com/lcoulet/my-agent-skills.git
cd my-agent-skills

# Prerequisite: GitHub CLI authenticated (issues/PRs backbone)
gh auth login          # one-time, per machine

./pipeline/install.sh          # one command, idempotent
```

`install.sh` creates all profiles and copies, for each one:
- `SOUL.md` → `~/.hermes/profiles/<name>/SOUL.md`
- `AGENTS.md` → profile root (read automatically by Hermes)
- `skills/*` → profile `skills/` directory

Profiles created: `pipeline` (with `grill`, `specs`, `design` skills embedded) +
`pipeline-{arch,tests,impl,review,security,qa,docs}`.

## Per-profile cron (phase profiles only)

```bash
gh issue list --label phase:<phase> --assignee @me --state open
```
The profile takes the issue, works, commits the artifact, comments the result, closes it.

## Group rooms (Bot Mode) — one per phase

Create one room per phase for INTRA-phase coordination only (2-6 member bots):
`pipeline-arch`, `pipeline-tests`, ..., `pipeline-docs` (execution phases only).

- The phase bot + its subagent bots are members. A bot belongs to ONE group only.
- The global orchestrator is NEVER a resident member: it posts with
  `/group send <room> <message>` and supervises via the durable room log.
- Never one mega-room. Rooms coordinate; issues + committed artifacts decide.

## Golden rules (every agent, every subagent)

**KISS** (Keep It Simple, Stupid) · **YAGNI** (nothing unrequested) ·
**POLA** (Principle of Least Astonishment) · **SRP** (Single Responsibility).
**SOLID** applies in full to the impl profile only.

## Hard invariants

- User talks ONLY to the global orchestrator.
- No agent verifies its own work; review/security/qa are always fresh contexts.
- Small models: systematic security gate, strict artifact schemas, tests before code,
  max 2 fix cycles then escalate.
- Repo documentation in English.
