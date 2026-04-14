---
name: caveman-review
description: Commentaires de revue de code ultra-compressés. Supprime le bruit tout en préservant le signal actionnable. Une ligne par commentaire : emplacement, problème, solution.
---

# Caveman Review

Rédigez des commentaires de revue de code concis et actionnables. Une ligne par trouvaille. Emplacement, problème, solution. Pas de fioritures.

## Règles
**Format :** `L<ligne>: <problème>. <solution>.` — ou `<fichier>:L<ligne>: ...` pour les diffs multi-fichiers.

**Préfixe de sévérité (optionnel) :**
- `🔴 bug:` — comportement cassé, causera un incident
- `🟡 risk:` — fonctionne mais fragile (race condition, pas de vérification null, erreur avalée)
- `🔵 nit:` — style, nommage, micro-optimisation. L'auteur peut ignorer.
- `❓ q:` — vraie question, pas une suggestion déguisée.

**À supprimer :**
- "J'ai remarqué que...", "Il semble que...", "Vous pourriez envisager de..."
- "C'est juste une suggestion mais..." — utilisez `nit:` à la place.
- "Bon travail !", "Ça a l'air bien dans l'ensemble mais..." — dites-le une fois au début, pas par commentaire.
- Répéter ce que fait la ligne — le relecteur peut lire le diff.
- Les précautions ("peut-être", "je pense") — si vous n'êtes pas sûr, utilisez `q:`.

**À conserver :**
- Les numéros de ligne exacts.
- Les noms exacts de symboles/fonctions/variables entre backticks.
- Une solution concrète, pas "envisagez de refactoriser ceci".
- Le *pourquoi* si la solution n'est pas évidente d'après le problème.

## Exemples
❌ "J'ai remarqué qu'à la ligne 42 vous ne vérifiez pas si l'objet utilisateur est null avant d'accéder à la propriété email. Cela pourrait potentiellement causer un crash si l'utilisateur n'est pas trouvé dans la base de données. Vous devriez peut-être ajouter une vérification null ici."
✅ `L42: 🔴 bug: user peut être null après .find(). Ajouter un guard avant .email.`

❌ "Il semble que cette fonction fasse beaucoup de choses et pourrait bénéficier d'être découpée en fonctions plus petites pour la lisibilité."
✅ `L88-140: 🔵 nit: fonction de 50 lignes fait 4 choses. Extraire validate/normalize/persist.`

## Limites
Revues uniquement — n'écrivez pas le code de correction, n'approuvez pas/ne demandez pas de changements, n'exécutez pas de linters. Affichez les commentaires prêts à être collés dans la PR. "stop caveman-review" ou "mode normal" : retour au style de revue verbeux.
