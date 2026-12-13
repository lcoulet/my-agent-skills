# Multi-Agent Pipeline — Setup Guide

Two-level software development pipeline: one global orchestrator supervises one
phase orchestrator per phase. See `multi-agent-pipeline/SKILL.md` for the full
architecture, communication channels, guardrails and escalation rules.
Domain terms are maintained in `docs/LEXICON.md` via the `lexicon` skill.
Skills at repo root (adapted from Matt Pocock's skills): `to-spec`, `to-tickets`,
`prototype`, `research`, `code-review-2-axes`, `triage`. Each phase SOUL.md says
which skill to use and when.

## Phases (sequential, one GitHub issue label each)

| Order | Phase | Label | Artifact produced |
|---|---|---|---|
| 0 | grill (user interview, throwaway protos allowed, nothing committed) | — | sharpened idea → feeds the specs issue |
| 1 | specs | `phase:specs` | `docs/spec.md` |
| 2 | design | `phase:design` | `docs/design.md` + mockups + `docs/prototype/` if real UI |
| 3 | architecture | `phase:arch` | `docs/adr.md` |
| 4 | tests | `phase:tests` | `docs/test-plan.md` |
| 5 | implementation | `phase:impl` | code + inline dev docs |
| 6 | review | `phase:review` | review report on issue |
| 7 | security | `phase:security` | security report on issue |
| 8 | qa | `phase:qa` | test execution results on issue |
| 9 | docs | `phase:docs` | `docs/install.md`, `docs/user-guide.md`, `CHANGELOG.md` |

## Install on a Hermes instance

```bash
git clone https://github.com/lcoulet/my-agent-skills.git
cd my-agent-skills/pipeline

# Global orchestrator
hermes profile create pipeline        # then copy orchestrator/SOUL.md into the profile

# One profile per phase (cron-driven, polls its issue label)
for p in specs design arch tests impl review security qa docs; do
  hermes profile create "pipeline-$p"  # copy phases/$p/SOUL.md into the profile
done
```

Each phase profile runs a cron that polls
`gh issue list --label phase:<phase> --assignee @me --state open`,
takes the issue, works, commits the artifact, comments the result, closes.

## Hard invariants (see SKILL.md)

- User talks ONLY to the global orchestrator.
- Inter-phase handoff = committed artifacts only, gated by the orchestrator.
- Phase rooms (Bot Mode, 2-6 members) are for intra-phase coordination only;
  the orchestrator posts with `/group send <room>` without being a member.
- No agent verifies its own work; review/security/qa are always fresh contexts.
- With small models: systematic security gate, strict artifact schemas,
  tests before code, max 2 fix cycles then escalate.
