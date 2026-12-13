# Hermes mechanics for multi-agent pipelines

Verified against Hermes Agent docs and source (bot-mode user guide, gateway commands, Bot Mode issues). Use these facts when wiring a pipeline; do not assume more than what is listed.

## Group rooms (Bot Mode)

- Rooms hold 2 to 6 member bots. Each bot has its own role, model, memory, skills.
- **A bot can belong to only ONE group at a time** — joining another group moves it out of the first. Consequence: an orchestrator cannot be a resident member of several phase rooms. It must post from outside and supervise by reading logs.
- **Posting without membership:** `/group send <room> <message>` (gateway command) adds a durable turn to a hosted room from any messaging chat. `/group list` shows rooms and their state.
- **Supervision:** every room has a durable append-only log; member sessions are ordinary Hermes sessions (titled `Group: · ...`) resumable from the CLI. Plugins can watch live member activity via the `on_room_member_activity` hook.
- Members can @mention each other; escalation to the human shows a "needs you" badge. Bots can also DM each other directly (bot-to-bot messaging).
- An anti-loop guard exists for agent-to-agent messages in rooms.

## Delegation vs profiles vs processes

- `delegate_task` spawns a subagent in a separate conversation but the SAME process — children cannot call `delegate_task` themselves. Never use nested delegation for a second orchestration level.
- Phase orchestrators = separate Hermes profiles under `~/.hermes/profiles/<name>/`, run one-shot (`hermes chat -q`) or on cron, driven by GitHub issues (one label per phase, e.g. `gh issue list --label phase:impl`).
- For parallel independent long tasks inside a phase, spawn separate `hermes` processes (tmux or background PTY), optionally with `-w` worktree mode to avoid git conflicts.

## Pitfalls

- Assuming a resident orchestrator in every room works — it silently leaves rooms when moved. Use `/group send` plus log reading.
- Relying on chat as the inter-phase handoff — use committed artifacts and issues instead.
