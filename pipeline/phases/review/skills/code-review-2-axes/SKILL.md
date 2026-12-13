---
name: code-review-2-axes
description: "Review a diff on two independent axes in separate subagents: Standards (repo conventions) vs Spec (does it do what the issue asked). Verdicts stay separate."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [code-review, phase:review, two-axes, subagents]
---

# code-review (two axes)

Review the diff (vs main / named ref) on TWO axes, each in its own fresh subagent so neither sees the other's reasoning:

1. **Standards** — does the code follow how THIS repo writes code (conventions, patterns, file layout)?
2. **Spec** — does the code do what the originating issue/spec asked (docs/spec.md, docs/test-plan.md)?

## Verdict rules
- Each axis gets its OWN verdict: pass / fail, with worst issue per axis.
- NEVER merge or re-rank the axes into one blended verdict — a change can pass Standards and fail Spec (or reverse); blending hides it.
- Final report: axis-Standards verdict + axis-Spec verdict + per-axis findings with file:line.

## Then map to pipeline verdict
- Both pass → approve. Any fail → request changes (list per axis). Unresolvable disagreement → escalate `needs:orchestrator`.
