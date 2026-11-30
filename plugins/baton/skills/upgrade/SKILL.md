---
name: upgrade
description: Met à niveau les fichiers du projet après une mise à jour du plugin baton. Utiliser pour "mettre à jour le harness", "upgrade harness".
---

# Mettre à niveau le projet

Le plugin lui-même se met à jour avec `claude plugin marketplace update agent-harness` puis `claude plugin update baton@agent-harness`, suivi de `/reload-plugins`. Proposer ces commandes si la version installée n'est pas la dernière.

1. Lire la version du projet dans `.tracking/baton-version` et la version installée dans `${CLAUDE_SKILL_DIR}/../../.claude-plugin/plugin.json`. Fichier absent : proposer `/baton:init`.
2. Versions identiques : le dire et s'arrêter.
3. Lire `${CLAUDE_SKILL_DIR}/../../MIGRATIONS.md` et retenir, dans l'ordre, les entrées postérieures à la version du projet.
4. Pour chaque entrée, montrer le diff prévu et attendre l'accord de l'utilisateur avant de modifier un fichier du projet. Ne jamais réécrire un ticket ni un journal existant sans cet accord.
5. Écrire la nouvelle version dans `.tracking/baton-version` seulement quand toutes les migrations sont appliquées.
