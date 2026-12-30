#!/usr/bin/env bash
# Deploy the multi-agent pipeline profiles on a Hermes instance.
# Idempotent: safe to re-run. Copies SOUL.md, AGENTS.md and skills/ per profile.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"   # my-agent-skills root
PROFILES_DIR="${HERMES_HOME:-$HOME/.hermes}/profiles"

PHASES=(arch tests impl review security qa docs)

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

deploy pipeline "$REPO_DIR/pipeline/orchestrator"
for p in "${PHASES[@]}"; do
  deploy "pipeline-$p" "$REPO_DIR/pipeline/phases/$p"
done

echo
echo "Done. Next steps:"
echo "  1. Create one Bot Mode room per EXECUTION phase (2-6 members: phase bot + subagents)."
echo "  2. The global orchestrator posts with: /group send <room> <message> (never joins)."
echo "  3. Add one cron per execution-phase profile polling its label:"
echo "     gh issue list --label phase:<phase> --assignee @me --state open"
echo "  Note: grill/specs/design need no profile — they are skills of the pipeline orchestrator."
