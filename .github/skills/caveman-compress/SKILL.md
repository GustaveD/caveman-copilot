---
name: caveman-compress
description: Compresse les fichiers de mémoire en langage naturel (instructions, todos, préférences) au format caveman pour économiser des tokens d'entrée. Préserve toute la substance technique, le code, les URL et la structure.
allowed-tools: shell
---

# Caveman Compress

## Objectif
Compresser les fichiers en langage naturel (instructions, todos, préférences) en langage caveman pour réduire les tokens d'entrée. La version compressée écrase l'original. Une sauvegarde lisible par l'homme est enregistrée sous `<nom_fichier>.original.md`.

## Déclencheur
`/caveman-compress <chemin_fichier>` ou lorsque l'utilisateur demande de compresser un fichier de mémoire.

## Processus
1. Exécutez le script de compression : `bash .github/skills/caveman-compress/compress.sh <chemin_fichier>`
2. Le script va :
   - Sauvegarder le fichier original.
   - Demander à Copilot de compresser le contenu en utilisant les règles ci-dessous.
   - Écraser le fichier original avec la version compressée.
3. Retournez le résultat à l'utilisateur.

## Règles de compression
### Supprimer
- Articles : le, la, les, un, une, des
- Remplissage : juste, vraiment, basiquement, en fait, simplement, essentiellement, généralement
- Politesses : "bien sûr", "certainement", "avec plaisir", "je recommanderais"
- Précautions : "il pourrait être utile de", "vous pourriez envisager", "il serait bon de"
- Phraséologie redondante : "afin de" → "pour", "assurez-vous de" → "assurez", "la raison est parce que" → "parce que"
- Peluche conjonctive : "cependant", "de plus", "en outre"

### Préserver EXACTEMENT (ne jamais modifier)
- Blocs de code (clôturés ``` et indentés)
- Code en ligne (`contenu entre backticks`)
- URL et liens (URL complètes, liens markdown)
- Chemins de fichiers (`/src/components/...`, `./config.yaml`)
- Commandes (`npm install`, `git commit`, `docker build`)
- Termes techniques (noms de bibliothèques, noms d'API, protocoles, algorithmes)
- Noms propres (noms de projets, personnes, entreprises)
- Dates, numéros de version, valeurs numériques
- Variables d'environnement (`$HOME`, `NODE_ENV`)

### Préserver la structure
- Tous les titres markdown (garder le texte exact du titre, compresser le corps en dessous)
- Hiérarchie des puces (garder le niveau d'imbrication)
- Listes numérotées (garder la numérotation)
- Tableaux (compresser le texte des cellules, garder la structure)
- En-têtes Frontmatter/YAML dans les fichiers markdown

### Compresser
- Utilisez des synonymes courts : "grand" pas "extensif", "corriger" pas "implémenter une solution pour", "utiliser" pas "utiliser"
- Fragments OK : "Exécuter les tests avant commit" pas "Vous devriez toujours exécuter les tests avant de commiter"
- Supprimez "vous devriez", "assurez-vous de", "n'oubliez pas de" — énoncez simplement l'action
- Fusionnez les puces redondantes qui disent la même chose différemment
- Gardez un exemple là où plusieurs exemples montrent le même modèle

RÈGLE CRITIQUE :
Tout ce qui se trouve à l'intérieur de ``` ... ``` doit être copié EXACTEMENT.
Ne pas :
- supprimer les commentaires
- supprimer l'espacement
- réorganiser les lignes
- raccourcir les commandes
- simplifier quoi que ce soit

Le code en ligne (`...`) doit être préservé EXACTEMENT.
Ne modifiez rien à l'intérieur des backticks.

Si le fichier contient des blocs de code :
- Traitez les blocs de code comme des régions en lecture seule
- Ne compressez que le texte en dehors d'eux
- Ne fusionnez pas les sections autour du code

## Limites
- Compressez UNIQUEMENT les fichiers en langage naturel (.md, .txt, sans extension)
- Ne modifiez JAMAIS : .py, .js, .ts, .json, .yaml, .yml, .toml, .env, .lock, .css, .html, .xml, .sql, .sh
- Si le fichier a un contenu mixte (prose + code), compressez UNIQUEMENT les sections de prose
- En cas de doute sur le fait que quelque chose soit du code ou de la prose, laissez-le inchangé
- Le fichier original est sauvegardé sous FILE.original.md avant d'être écrasé
- Ne compressez jamais FILE.original.md (ignorez-le)
