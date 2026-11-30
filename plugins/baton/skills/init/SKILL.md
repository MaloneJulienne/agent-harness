---
name: init
description: Initialise le harness dans le projet courant (outils, CLAUDE.md, .tracking/, réglages). Utiliser pour "installer le harness", "init harness", "setup".
---

# Initialiser le harness

Dossier des modèles : `${CLAUDE_SKILL_DIR}/../../templates/`. Ne jamais écraser un fichier existant ; montrer ce qui sera créé ou modifié avant de le faire.

1. **Outils** : vérifier `rtk --version`, `rtk init --show`, `graphify --help`, `jq --version` et `claude plugin list` (caveman, ponytail). Demander confirmation avant toute installation globale : `brew install rtk jq`, `rtk init -g --auto-patch`, `uv tool install graphifyy`, `graphify install --platform claude`.
2. **`.tracking/`** : créer `INDEX.md` depuis le modèle `INDEX.md` et `README.md` depuis `tracking-README.md`, s'ils manquent.
3. **Version** : écrire dans `.tracking/baton-version` le champ `version` de `${CLAUDE_SKILL_DIR}/../../.claude-plugin/plugin.json`.
4. **`CLAUDE.md`** : s'il manque, le créer depuis le modèle en remplissant chaque champ d'après le dépôt (scripts, manifestes). S'il existe, proposer d'ajouter seulement les sections manquantes du modèle. Demander à l'utilisateur ce que le dépôt ne dit pas (périmètre des tests, règles métier).
5. **`.gitignore`** : ajouter `graphify-out/` et `.claude/settings.local.json` s'ils manquent.
6. **`.claude/settings.json`** : vérifier qu'il déclare les marketplaces `agent-harness`, `caveman`, `ponytail` et active `baton@agent-harness`.
7. Si le dépôt contient du code et que `graphify` est présent : `graphify update .`
8. Résumer ce qui est en place et ce qui manque, puis indiquer de redémarrer Claude Code (les règles sont injectées au démarrage d'une session).
