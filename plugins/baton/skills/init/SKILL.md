---
name: init
description: Initialise le harness dans le projet courant (outils, CLAUDE.md, .tracking/, réglages). Utiliser pour "installer le harness", "init harness", "setup".
---

# Initialiser le harness

Ne jamais écraser un fichier existant ; annoncer ce qui sera créé ou modifié avant de le faire.

1. **Outils** : vérifier `rtk --version`, `rtk init --show`, `graphify --help`, `jq --version` et `claude plugin list` (caveman, ponytail). Demander confirmation avant toute installation globale : `brew install rtk jq`, `rtk init -g --auto-patch`, `uv tool install graphifyy`, `graphify install --platform claude`.
2. **Fichiers** : lancer `sh "${CLAUDE_SKILL_DIR}/../../scripts/scaffold.sh"`. Il crée `.tracking/` (index, README, version) et complète `.gitignore` sans rien écraser. Ne pas lire ni recopier les modèles à la main. Si la commande échoue ou est refusée, le dire et s'arrêter.
3. **`CLAUDE.md`** : s'il manque, le créer depuis le modèle affiché par le script en remplissant chaque champ d'après le dépôt (scripts, manifestes). S'il existe, proposer d'ajouter seulement les sections qui manquent (Commandes, Tests, Conventions, Règles métier). Demander à l'utilisateur ce que le dépôt ne dit pas (périmètre des tests, règles métier).
4. **`.claude/settings.json`** : vérifier qu'il déclare les marketplaces `agent-harness`, `caveman`, `ponytail` et active `baton@agent-harness`.
5. Si le dépôt contient du code et que `graphify` est présent : `graphify update .`
6. Résumer ce qui est en place et ce qui manque, puis indiquer de redémarrer Claude Code (les règles sont injectées au démarrage d'une session).
