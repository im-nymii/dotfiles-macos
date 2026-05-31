#!/bin/bash
# Script pour focus un space et le créer s'il n'existe pas

SPACE_INDEX=$1

# Obtenir la liste des spaces
SPACES=$(yabai -m query --spaces)

# Vérifier si le space existe
if echo "$SPACES" | jq -e ".[] | select(.index == $SPACE_INDEX)" > /dev/null 2>&1; then
    # Le space existe, focus dessus
    yabai -m space --focus "$SPACE_INDEX"
else
    # Le space n'existe pas, le créer d'abord
    # Créer autant de spaces que nécessaire
    CURRENT_COUNT=$(echo "$SPACES" | jq 'length')
    for ((i = CURRENT_COUNT + 1; i <= SPACE_INDEX; i++)); do
        yabai -m space --create
    done
    # Puis focus sur le space
    yabai -m space --focus "$SPACE_INDEX"
fi
