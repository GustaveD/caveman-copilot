---
name: caveman-help
description: Carte de référence rapide pour tous les modes, skills et commandes caveman. Affichage unique, pas un mode persistant.
---

# Caveman Help

Affichez cette carte de référence lorsque vous êtes invoqué. Affichage unique — ne changez PAS de mode, n'écrivez pas de fichiers de configuration, ne persistez rien. Sortie en style caveman.

## Modes
| Mode | Déclencheur | Ce que ça change |
|------|---------|-------------|
| **Lite** | `caveman lite` | Supprime le remplissage. Garde la structure des phrases. |
| **Full** | `caveman` | Supprime les articles, le remplissage, les politesses. Fragments acceptés. Défaut. |
| **Ultra** | `caveman ultra` | Compression extrême. Fragments nus. Tableaux au lieu de prose. |

Le mode reste actif jusqu'à changement ou fin de session.

## Skills
| Skill | Déclencheur | Ce que ça fait |
|-------|---------|-----------|
| **caveman-commit** | `/caveman-commit` | Messages de commit concis. Conventional Commits. Sujet ≤50 car. |
| **caveman-review** | `/caveman-review` | Commentaires de PR sur une ligne : `L42: bug: user null. Ajouter guard.` |
| **caveman-compress** | `/caveman-compress <fichier>` | Compresse les fichiers .md en prose caveman. Économise ~46% de tokens d'entrée. |
| **caveman-help** | `/caveman-help` | Cette carte. |

## Désactiver
Dites "stop caveman" ou "mode normal". Reprenez à tout moment avec `caveman`.
