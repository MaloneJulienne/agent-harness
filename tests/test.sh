#!/bin/sh
# Auto-test des hooks et validation des manifestes.
cd "$(dirname "$0")/.." || exit 1
G="$PWD/plugins/baton"
fail=0
check() { # description attendu obtenu
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1 (attendu $2, obtenu $3)"; fail=1; fi
}
guard() { # agent chemin
  printf '{"agent_type":"%s","tool_input":{"file_path":"%s"}}' "$1" "$2" |
    CLAUDE_PROJECT_DIR=/p "$G/hooks/tracking-only.sh" >/dev/null 2>&1
  echo $?
}
check "planner écrit dans .tracking" 0 "$(guard baton:planner /p/.tracking/T-0001/ticket.md)"
check "planner bloqué hors .tracking" 2 "$(guard baton:planner /p/src/a.ts)"
check "reviewer bloqué hors .tracking" 2 "$(guard baton:reviewer /p/src/a.ts)"
check "traversée avec .. bloquée" 2 "$(guard baton:planner /p/.tracking/../src/a.ts)"
check "developer libre" 0 "$(guard baton:developer /p/src/a.ts)"
check "session principale libre" 0 "$(guard '' /p/src/baton:planner.md)"
out=$(CLAUDE_PROJECT_DIR=/nonexistent CLAUDE_PLUGIN_ROOT="$G" "$G/hooks/session-start.sh")
case "$out" in *"/baton:init"*) r=0 ;; *) r=1 ;; esac
check "projet non initialisé : propose init" 0 "$r"
tmp=$(mktemp -d) && mkdir "$tmp/.tracking" && touch "$tmp/.tracking/INDEX.md"
out=$(CLAUDE_PROJECT_DIR="$tmp" CLAUDE_PLUGIN_ROOT="$G" "$G/hooks/session-start.sh")
case "$out" in *"{{PLUGIN_ROOT}}"*) r=1 ;; *"$G/scripts/new-ticket.sh"*) r=0 ;; *) r=1 ;; esac
check "projet initialisé : règles injectées, chemin résolu" 0 "$r"
# marge sous le seuil supposé de 10 000 caractères d'un contexte de hook (chemin du plugin compris)
check "règles injectées sous 10 000 caractères" 0 "$([ "$(printf %s "$out" | wc -m)" -lt 10000 ]; echo $?)"
(cd "$tmp" && rm -rf .tracking && printf 'node_modules' > .gitignore && CLAUDE_PROJECT_DIR="$tmp" sh "$G/scripts/scaffold.sh" >/dev/null)
check "scaffold : fichiers créés" 0 "$([ -f "$tmp/.tracking/INDEX.md" ] && [ -f "$tmp/.tracking/README.md" ] && [ -s "$tmp/.tracking/baton-version" ]; echo $?)"
check "scaffold : .gitignore complété sans coller les lignes" 0 "$(grep -qx node_modules "$tmp/.gitignore" && grep -qx graphify-out/ "$tmp/.gitignore"; echo $?)"
echo perso > "$tmp/.tracking/INDEX.md"; CLAUDE_PROJECT_DIR="$tmp" sh "$G/scripts/scaffold.sh" >/dev/null
check "scaffold : n'écrase rien, sans doublon" "perso 1" "$(cat "$tmp/.tracking/INDEX.md") $(grep -cx graphify-out/ "$tmp/.gitignore")"
CLAUDE_PROJECT_DIR="$tmp" sh "$G/scripts/new-ticket.sh" T-0001-essai >/dev/null
check "ticket créé" 0 "$([ -f "$tmp/.tracking/T-0001-essai/ticket.md" ] && [ -f "$tmp/.tracking/T-0001-essai/journal.md" ]; echo $?)"
CLAUDE_PROJECT_DIR="$tmp" sh "$G/scripts/new-ticket.sh" T-0001-essai >/dev/null 2>&1; check "ticket existant refusé" 1 "$?"
CLAUDE_PROJECT_DIR="$tmp" sh "$G/scripts/new-ticket.sh" ../evasion >/dev/null 2>&1; check "identifiant invalide refusé" 1 "$?"
rm -rf "$tmp"
claude plugin validate . >/dev/null 2>&1; check "marketplace valide" 0 $?
claude plugin validate plugins/baton >/dev/null 2>&1; check "plugin valide" 0 $?
exit $fail
