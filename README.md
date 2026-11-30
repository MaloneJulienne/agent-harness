# agent-harness  Plugin **`baton`** : les agents se passent le relais, tu donnes le tempo.

Harness agentique pour Claude Code, distribué comme plugin : une demande devient un ticket, traité par quatre agents (`planner`, `developer`, `tester`, `reviewer`) avec validation humaine à chaque étape.

## Contenu
| Élément | Rôle |
|---|---|
| `plugins/baton/agents/` | les 4 agents (modèle par défaut : `opus` pour planner et reviewer, `sonnet` pour developer et tester) |
| `plugins/baton/rules/` | orchestration, injectée au démarrage dans les projets initialisés |
| `plugins/baton/hooks/` | injection des règles, droits d'écriture de planner et reviewer, rappel Graphify |
| `plugins/baton/templates/` | modèles de tickets et de `CLAUDE.md` |
| `plugins/baton/scripts/` | initialisation d'un projet et création d'un ticket |
| `plugins/baton/skills/` | `/baton:init` et `/baton:upgrade` |

Caveman et Ponytail sont des dépendances. RTK, Graphify et `jq` s'installent sur la machine ; `/baton:init` les vérifie.

## Installation dans un projet
```bash
claude plugin marketplace add JuliusBrussee/caveman --scope project
claude plugin marketplace add DietrichGebert/ponytail --scope project
claude plugin marketplace add MaloneJulienne/agent-harness --scope project
claude plugin install baton@agent-harness --scope project
```
Puis, dans Claude Code : `/baton:init`, et redémarrer.

## Mise à jour
```bash
claude plugin marketplace update agent-harness
claude plugin update baton@agent-harness --scope project
```
Puis `/reload-plugins` et `/baton:upgrade`.

## Faire évoluer le harness
1. Modifier le plugin.
2. Augmenter `version` dans `plugins/baton/.claude-plugin/plugin.json` (sans quoi les projets ne reçoivent rien).
3. Si des fichiers de projet doivent changer, ajouter une entrée dans `plugins/baton/MIGRATIONS.md`.
4. `sh tests/test.sh`, puis commit et push.

## Limites
- La restriction de `planner` et `reviewer` à `.tracking/` couvre les outils d'édition, pas les écritures faites par `Bash`.
- Tous les projets suivent la dernière version publiée : garder la compatibilité avec les tickets existants.
