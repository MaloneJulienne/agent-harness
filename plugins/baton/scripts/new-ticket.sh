#!/bin/sh
# Usage : new-ticket.sh T-0001-slug
id=$1
root="${CLAUDE_PROJECT_DIR:-$PWD}"
plugin=$(cd "$(dirname "$0")/.." && pwd)
printf '%s\n' "$id" | grep -qxE 'T-[0-9]{4}-[a-z0-9-]+' || { echo "identifiant invalide : $id (attendu T-0001-slug)" >&2; exit 1; }
[ -d "$root/.tracking" ] || { echo "projet non initialisé : /baton:init" >&2; exit 1; }
mkdir "$root/.tracking/$id" || exit 1
cp "$plugin/templates/ticket.md" "$plugin/templates/journal.md" "$root/.tracking/$id/" && echo ".tracking/$id/"
