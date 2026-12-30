#!/usr/bin/env bash
# Deploy the multi-agent pipeline profiles on a Hermes instance.
# Idempotent: safe to re-run. Copies SOUL.md, AGENTS.md and skills/ per profile.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"   # my-agent-skills root
PROFILES_DIR="${HERMES_HOME:-$HOME/.hermes}/profiles"

# Prerequisite: gh CLI authenticated (used by orchestrator + phase profiles for issues/PRs)
if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: gh CLI not found. Install it, then run: gh auth login" >&2
  exit 1
fi
if ! gh auth status >/dev/null 2>&1; then
  echo "ERROR: gh not authenticated. Run: gh auth login" >&2
  exit 1
fi
echo "==> gh CLI authenticated as: $(gh auth status 2>/dev/null | grep 'Logged in' | head -1)"

PHASES=(arch tests impl review security qa docs)
CRON_INTERVAL="${PIPELINE_CRON_INTERVAL:-every 15m}"   # override via env

deploy() {  # $1 = profile name, $2 = source dir (SOUL.md, AGENTS.md, skills/)
  local name="$1" src="$2" dst="$PROFILES_DIR/$1"
  echo "==> profile: $name"
  if ! hermes profile list 2>/dev/null | grep -qw "$name"; then
    hermes profile create "$name"
  fi
  mkdir -p "$dst/skills"
  cp "$src/SOUL.md" "$dst/SOUL.md"
  [ -f "$src/AGENTS.md" ] && cp "$src/AGENTS.md" "$dst/AGENTS.md"
  if [ -d "$src/skills" ]; then
    cp -r "$src/skills/." "$dst/skills/"
  fi
  echo "    SOUL.md + AGENTS.md + skills/ deployed"
}

add_cron() {  # $1 = phase label suffix
  local label="phase:$1" job="pipeline-poll-$1"
  if hermes cron list --profile "pipeline-$1" 2>/dev/null | grep -qw "$job"; then
    echo "==> cron $job already exists, skipped"
  else
    hermes cron create --profile "pipeline-$1" "$CRON_INTERVAL" \
      "Poll for an open assigned issue labeled \`$label\`: gh issue list --label $label --assignee @me --state open. If one exists, take it (assign to yourself if needed), do the phase work per your AGENTS.md/SOUL.md, commit the artifact, comment the result on the issue, close it. If none, do nothing. Never message the user directly; escalate with needs:orchestrator on the issue." \
      --name "$job"
    echo "==> cron $job created ($CRON_INTERVAL)"
  fi
}

deploy pipeline "$REPO_DIR/pipeline/orchestrator"
for p in "${PHASES[@]}"; do
  deploy "pipeline-$p" "$REPO_DIR/pipeline/phases/$p"
  add_cron "$p"
done

echo
echo "Done. Next steps:"
echo "  1. Create one Bot Mode room per EXECUTION phase (2-6 members: phase bot + subagents)."
echo "  2. The global orchestrator posts with: /group send <room> <message> (never joins)."
echo "  3. Crons pipeline-poll-<phase> were created (interval: \$PIPELINE_CRON_INTERVAL, default every 15m)."
echo "  Note: grill/specs/design need no profile — they are skills of the pipeline orchestrator."
