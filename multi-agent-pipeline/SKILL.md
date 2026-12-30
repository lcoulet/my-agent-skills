---
name: multi-agent-pipeline
description: "Use for multi-agent dev pipelines and orchestration."
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [multi-agent, orchestration, pipeline, subagents, bot-mode, github-issues]
    related_skills: [hermes-agent, requesting-code-review, test-driven-development]
---

# Multi-Agent Development Pipeline

## When to Use

- The user asks to design, build, or run a multi-agent workflow for software development (specialized roles: product/specs, design, architecture, tests, implementation, QA, security, docs).
- The user asks how agents should hand off work, coordinate, or be orchestrated in Hermes.
- Any plan involves more than one specialized agent collaborating on one deliverable.

How to structure software work across specialized AI agents without letting roles blur.
Applies to any project where one orchestrator supervises phase-level agents (specs, design, architecture, tests, implementation, QA, security, docs).

## Architecture (two levels, no more)

```
User <-> Global orchestrator          <- the ONLY agent that talks to the user
   |  assigns GitHub issues per phase, applies security gate between phases
   v
Phase orchestrator (one Hermes profile per phase, e.g. pipeline-specs, pipeline-impl)
   |  splits the phase work across distinct subagents (delegate_task)
   v
Subagents (fresh context each, never the same agent for two implementation/design tasks)
```

- NEVER nest delegation for the second level: `delegate_task` children cannot spawn subagents themselves. Use separate Hermes profiles for phase orchestrators, driven by issues/cron.
- The global orchestrator sequences phases, validates artifacts, and gates security. It never codes, designs, or reviews.
- Subagents never talk to the user and never talk to each other in chat — they hand off only via committed artifacts.

## Communication channels (pick deliberately)

| Channel | Role | Rule |
|---|---|---|
| GitHub issues | Backbone: assignment, status, expected artifact, security gate sign-off | One issue per phase task, labeled by phase (`phase:impl`...), assigned to the phase orchestrator |
| Committed artifacts | The ONLY inter-phase handoff | PRD, ADR, test plan, code, docs — each phase reads the previous phase's committed files |
| Bot Mode group rooms | Intra-phase coordination only (clarify, unblock, arbitrate) | One room per phase, 2-6 members. The global orchestrator posts directives with `/group send <room>` WITHOUT being a member, and reads room logs to supervise. Never one mega-room where all roles mix |

## Always-on rules

- Security controller at EVERY level: intra-phase check before the phase orchestrator returns its artifact; inter-phase gate by the global orchestrator before the next phase starts.
- No agent verifies its own work. Review, security, and QA are always fresh contexts.
- Different subagents for different implementation or design tasks within a phase — one `delegate_task` call = one fresh context = one task.
- Tests are defined (phase: tests) BEFORE implementation starts; the implementer tests what was specified, not what it built.
- Documentation is a pipeline phase at the end: install guide, user guide, release notes, generated from PRD + final code + git log by a fresh agent. Repo documentation is in English (standing convention).
- User-facing rule: the user speaks ONLY to the global orchestrator. If a phase blocks on a decision, it escalates to the orchestrator, which asks the user. Never let a phase agent message the user directly.

## Flow (implemented in `pipeline/`)

1. **GRILL before PLAN**: the orchestrator grills the user first (skill `grill`), eliminating all unknowns; only then does a dedicated **planner subagent** cut the work into phases.
2. **User-facing decision phases**: specs and design are discussed WITH the user by the orchestrator (skills `specs`, `design`), each challenged by a fresh reviewer subagent BEFORE being shown to the user. The user validates the architecture before impl starts.
3. **Pipeline length by task type** (planner decides): complex feature = full pipeline; spec change = coherence review + full pipeline; trivial change = impl + qa only.
4. **Per-phase complexity**: the planner runs a `classify-<phase>` subagent for each execution phase; each phase gets its own simple|medium|complex level (independent per phase) which selects exactly which local skills activate. Result posted on the phase issue as `<phase>-complexity: level`.
5. The orchestrator triages incoming EXTERNAL issues with the `triage` skill (never on pipeline-generated tickets).
6. Golden rules everywhere: KISS, YAGNI, POLA, SRP (SOLID in full for impl only).

See `pipeline/README.md` for install (`install.sh`), crons, rooms, and per-phase skill inventories.

## Hermes mechanics

See `references/hermes-mechanics.md` for the verified Bot Mode / gateway mechanics (room limits, `/group send`, durable logs, bot-to-bot DMs, spawning parallel agents) and their pitfalls.

## Guardrails for small/weak LLMs

The weaker the model, the more rigid the system must be: less freedom for agents, more external validation between steps. Freedom is a luxury of large models.

### Structural (most effective with weak models)
- Signed artifacts between phases: a phase starts only if the previous artifact exists, is committed, and passed the security gate. A hallucinated PRD blocks at the gate, it does not advance the pipeline.
- Strict schemas per artifact: JSON Schema for machine-readable specs, checklists for PRDs. A validation script (e.g. `jsonschema`) rejects non-conforming output before the next phase reads it.
- Tests defined before code: the implementer must pass tests written by a DIFFERENT agent. Best antidote to implementer hallucination.

### Anti-loop
- Hard timeout + max turn count per subagent (delegate_task has bounds; add a hard timeout on the phase profile side).
- Hermes' native anti-loop guard in rooms + rule "chat is never a handoff channel" — context drift appears after 5+ exchanges; committed artifacts break it.
- Max 2 fix-and-reverify cycles (see requesting-code-review); beyond that, escalate to the global orchestrator. Never a silent third attempt.

### Anti-hallucination
- Fresh context + committed artifacts as the ONLY source of truth. System prompt rule: "answer only from repo files, cite file and line".
- Independent verifier mandatory: with a weak model, never trust the producing agent's own output. Review, security, QA are always fresh contexts.
- Tests are EXECUTED, not read: QA runs the suite for real, never just reads code.

### Human layer
- Inter-phase security gate by the global orchestrator is SYSTEMATIC with weak models, not sampled.
- Single escalation path to the user via the global orchestrator: a blocked weak model must escalate, never invent.

## Escalation outside the normal flow

Rule: a phase agent NEVER messages the user directly. It escalates to the global orchestrator only, which alone decides whether to ask the user.

Channels for a phase orchestrator, most structured first:

1. **Issue comment (default, durable)** — comment on its phase issue with `needs:orchestrator` + the question. The global orchestrator's issue poll picks it up next cycle. Question and answer stay in the backbone, traceable, and the security gate can account for them.
2. **Bot-to-bot DM to the global orchestrator (blocking only)** — Hermes supports direct bot-to-bot messaging (`message_agent`). Use when the phase cannot advance at all. The global orchestrator treats it as a priority interrupt before resuming the issue sequence.
3. **Room escalation is inward only** — in a phase room, members escalate to their phase orchestrator, never to the user (despite the "needs you" badge on @user mentions). The phase orchestrator then uses channel 1 or 2.

The global orchestrator decides: minor decision -> answers on the issue/DM and unblocks the phase; product-level choice -> asks the user itself, then relays the answer to the phase (issue comment + `/group send` in the room if needed).

SOUL.md rule for every phase profile: "If blocked outside the normal flow: comment `needs:orchestrator` on the issue, or DM the global orchestrator if blocking. Never message the user directly."

## Pitfalls

- Letting agents hand work to each other in chat — context drifts and roles blur within 5+ agents. Hand off via committed artifacts only; chat is for coordination inside one phase.
- Putting the global orchestrator as a resident member of every phase room — a bot can belong to only ONE group at a time, so resident membership breaks as soon as there are two rooms. Post with `/group send` and supervise by reading logs instead; this also prevents orchestrator<->room ping-pong since the orchestrator never joins the turn rotation.
- Defining tests after implementation — the implementer then tests what it built. Test phase must precede implementation phase in the issue sequence.
- Parallelizing phases — architecture depends on the PRD, tests on the architecture, code on all of them. Parallelize only INSIDE a phase (distinct subagents on distinct tasks).
