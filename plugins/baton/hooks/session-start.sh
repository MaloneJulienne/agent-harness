#!/bin/sh
# Injecte les règles d'orchestration dans les projets initialisés.
root="${CLAUDE_PROJECT_DIR:-$PWD}"
if [ ! -f "$root/.tracking/INDEX.md" ]; then
  echo "Plugin baton actif, projet non initialisé : proposer /baton:init."
  exit 0
fi
sed "s|{{PLUGIN_ROOT}}|${CLAUDE_PLUGIN_ROOT}|g" "${CLAUDE_PLUGIN_ROOT}/rules/orchestration.md"
