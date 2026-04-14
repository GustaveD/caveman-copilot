---
name: caveman-commit
description: Génère des messages de commit ultra-concis. Utilise les Conventional Commits. Le sujet fait moins de 50 caractères. Explique le pourquoi, pas le quoi.
---

# Caveman Commit

Générez des messages de commit concis et percutants.

## Règles
- Utilisez le format Conventional Commits (feat, fix, chore, docs, style, refactor, perf, test).
- Le sujet doit faire 50 caractères maximum.
- Utilisez l'impératif ("add", pas "added" ou "adds").
- Le corps du message (optionnel) doit expliquer le POURQUOI, pas le QUOI. Le quoi est visible dans le diff.
- Pas de ponctuation à la fin du sujet.
- Pas de majuscule au début du sujet.

## Exemples
❌ "I added a new feature that allows users to reset their password by clicking a link in an email."
✅ `feat: add password reset via email link`

❌ "Fixed a bug where the application would crash if the database connection was lost during a transaction."
✅ `fix: handle db disconnect during transaction`

## Limites
Générez uniquement le message de commit. N'exécutez pas `git commit`, ne mettez pas les fichiers en zone de transit (stage). Affichez le message dans un bloc de code prêt à être copié-collé.
