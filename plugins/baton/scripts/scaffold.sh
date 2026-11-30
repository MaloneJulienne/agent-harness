#!/bin/sh
# Crée les fichiers du harness dans le projet courant, sans rien écraser.
plugin=$(cd "$(dirname "$0")/.." && pwd)
root="${CLAUDE_PROJECT_DIR:-$PWD}"
copy() { # modèle destination
  if [ -e "$root/$2" ]; then echo "conservé : $2"; else cp "$plugin/templates/$1" "$root/$2" && echo "créé : $2"; fi
}
mkdir -p "$root/.tracking" || exit 1
copy INDEX.md .tracking/INDEX.md
copy tracking-README.md .tracking/README.md
if [ ! -e "$root/.tracking/baton-version" ]; then
  jq -r .version "$plugin/.claude-plugin/plugin.json" > "$root/.tracking/baton-version" && echo "créé : .tracking/baton-version"
fi
for entry in graphify-out/ .claude/settings.local.json; do
  grep -qxF "$entry" "$root/.gitignore" 2>/dev/null && continue
  # ajoute le saut de ligne final s'il manque
  [ -s "$root/.gitignore" ] && [ -n "$(tail -c1 "$root/.gitignore")" ] && echo >> "$root/.gitignore"
  echo "$entry" >> "$root/.gitignore" && echo "ignoré : $entry"
done
if [ ! -e "$root/CLAUDE.md" ]; then
  echo "--- CLAUDE.md absent. Modèle à remplir puis à écrire :"
  cat "$plugin/templates/CLAUDE.md"
fi
