#!/bin/bash
# Script pour déplacer une fenêtre vers un space adjacent

DIRECTION=$1

# Obtenir le space actuel
CURRENT_SPACE=$(yabai -m query --spaces --space | jq '.index')

# Déterminer le space cible
if [ "$DIRECTION" = "left" ]; then
    TARGET_SPACE=$((CURRENT_SPACE - 1))
    if [ $TARGET_SPACE -lt 1 ]; then
        exit 0  # Pas de space à gauche
    fi
elif [ "$DIRECTION" = "right" ]; then
    TARGET_SPACE=$((CURRENT_SPACE + 1))
    # Vérifier si le space existe
    SPACES=$(yabai -m query --spaces)
    MAX_SPACE=$(echo "$SPACES" | jq 'max(.index)')
    if [ $TARGET_SPACE -gt $MAX_SPACE ]; then
        # Créer le space s'il n'existe pas
        yabai -m space --create
    fi
else
    exit 1
fi

# Déplacer la fenêtre vers le space cible
yabai -m window --space "$TARGET_SPACE"
