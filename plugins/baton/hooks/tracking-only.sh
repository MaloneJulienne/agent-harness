#!/bin/sh
# PreToolUse : planner et reviewer ne peuvent écrire que dans .tracking/.
input=$(cat)
case "$input" in
  *baton:planner* | *baton:reviewer*) ;;
  *) exit 0 ;;
esac
deny() {
  echo "Écriture refusée : $1" >&2
  exit 2
}
agent=$(printf '%s' "$input" | jq -r '.agent_type // empty') || deny "jq indisponible ou entrée illisible"
case "$agent" in
  baton:planner | baton:reviewer) ;;
  *) exit 0 ;;
esac
path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.notebook_path // empty')
root="${CLAUDE_PROJECT_DIR:-$PWD}"
case "$path" in
  *..*) deny "chemin avec .. : $path" ;;
  "$root"/.tracking/* | .tracking/*) exit 0 ;;
esac
deny "cet agent n'écrit que dans .tracking/ : $path"
