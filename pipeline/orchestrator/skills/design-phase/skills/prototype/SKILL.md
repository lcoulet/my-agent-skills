---
name: prototype
description: "Throwaway code that answers one question. Two branches: logic question vs UI question."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [prototype, throwaway, grill, design]
---

# prototype

Build throwaway code to answer ONE question. The question comes first and decides what to build. No tests, no error handling beyond running, no abstractions, no persistence. The moment you start hardening it, you stopped prototyping.

## Branch 1 — "Does this logic/state model feel right?"
One self-contained HTML file: labelled state panel re-rendering after every click, free-play buttons, tabbed guided walkthroughs (one scenario per tab). Logic in a small pure module (reducer/functions, no DOM) so the validated version moves straight into real code. Hand it to a designer/PM/domain expert as-is.

## Branch 2 — "What should this look like?"
Several RADICALLY different UI variants on one route, switchable via floating bar + `?variant=` param. Variants must disagree on structure, not colour. Render against real data and density, not an empty page.

## Rules
- In phase 0 (grill): the answer goes into the conversation; the proto is deleted, never committed.
- In phase design: the proto IS the deliverable → commit under `docs/prototype/`.
- Both branches: in-memory state, zero setup, full state visible after each step.
