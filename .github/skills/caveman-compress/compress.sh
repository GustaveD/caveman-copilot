#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <fichier>"
  exit 1
fi

FILE="$1"
ORIGINAL="${FILE%.*}.original.${FILE##*.}"

if [ ! -f "$FILE" ]; then
  echo "Erreur: Fichier '$FILE' introuvable."
  exit 1
fi

if [ -f "$ORIGINAL" ]; then
  echo "Erreur: Le fichier original '$ORIGINAL' existe déjà. Abandon."
  exit 1
fi

cp "$FILE" "$ORIGINAL"
echo "Sauvegarde créée: $ORIGINAL"

# Le reste de la compression est géré par Copilot en lisant le fichier original
# et en écrivant la version compressée dans le fichier cible.
echo "Prêt pour la compression par Copilot. Veuillez demander à Copilot de réécrire '$FILE' en utilisant les règles de caveman-compress."
