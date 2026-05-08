#!/usr/bin/env bash
# Refresh the route skill catalog with currently installed skills + agents.
# Run weekly or after installing/removing skills.
#
# Usage: bash ~/.claude/skills/route/refresh.sh

set -euo pipefail

SKILL_DIR="$HOME/.claude/skills"
AGENT_DIR="$HOME/.claude/agents"
INVENTORY="$HOME/.claude/skills/route/INVENTORY.md"

{
  echo "# Route Inventory (auto-generated)"
  echo ""
  echo "Last refresh: $(date +%Y-%m-%d)"
  echo ""
  echo "## Installed skills ($(ls "$SKILL_DIR" 2>/dev/null | wc -l | tr -d ' '))"
  echo ""
  for d in "$SKILL_DIR"/*/; do
    name=$(basename "$d")
    desc=""
    if [ -f "$d/SKILL.md" ]; then
      desc=$(awk '/^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' "$d/SKILL.md" | head -c 120)
    fi
    echo "- \`$name\` — ${desc:-(no description)}"
  done
  echo ""
  echo "## Installed agents ($(ls "$AGENT_DIR" 2>/dev/null | wc -l | tr -d ' '))"
  echo ""
  for f in "$AGENT_DIR"/*.md; do
    [ -f "$f" ] || continue
    name=$(basename "$f" .md)
    desc=$(awk '/^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' "$f" | head -c 120)
    echo "- \`$name\` — ${desc:-(no description)}"
  done
} > "$INVENTORY"

echo "Wrote $INVENTORY"
echo "Next: review CATALOG.md and update routing rules if new skills/agents need mapping."
