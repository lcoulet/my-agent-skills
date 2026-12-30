---
name: research
description: "Answer an external question from primary sources only; output = cited markdown file in the repo."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [research, primary-sources, citations, phase:arch, phase:specs]
---

# research

Answer a question by reading the sources that OWN the answer. Primary sources only: official docs, source code, specs, first-party APIs. Never repeat a blog's account of an API when the API's own docs are reachable.

## Output
- A markdown file in the repo where such notes live (e.g. `docs/research/<topic>.md`), every claim linked to its source.
- Do NOT answer only in chat — the output is the file. A chat answer is gone when the session ends.

## Rules
- Use when the next step is finding something out from outside the working directory and a decision waits on it.
- If the source contradicts itself or is unreachable, say so in the file — do not fill gaps from memory.
- Cite URL + access date per claim.
