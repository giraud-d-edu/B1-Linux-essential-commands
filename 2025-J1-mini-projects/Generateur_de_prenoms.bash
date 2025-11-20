#!/bin/bash

# Listes de prénoms
fille=("Emma" "Léa" "Chloé" "Manon" "Thaïs" "Zoé" "Sarah" "Julia" "Élise" "Anna" "Mila" "Camille" "Nina" "Lina" "Eva" "Louise" "Jade" "Ambre" "Alba" "Emma" "Romy" "Rose" "Lilas" "Azeline" "Lou" "Mia")
garcon=("Lucas" "Nathan" "Enzo" "Louis" "Hugo" "Gabriel" "Noah" "Tom" "Nolan" "Ethan" "Léo" "Mathis" "Maxime" "Adam" "Jules")

clear
echo "=== Générateur de prénoms ==="

while true; do
    # Demande du sexe
    read -p "Souhaites-tu des prénoms (fille/garçon) ? " choix

    # Normalisation
    choix=$(echo "$choix" | tr '[:upper:]' '[:lower:]')

    if [[ "$choix" == "fille" ]]; then
        liste=("${fille[@]}")
    elif [[ "$choix" == "garçon" || "$choix" == "garcon" ]]; then
        liste=("${garcon[@]}")
    else
        echo "Choix non reconnu. Tape 'fille' ou 'garçon'."
        continue
    fi

    # Génération de 5 prénoms aléatoires
    echo
    echo "Voici 5 prénoms $choix :"
    echo "----------------------------"
    shuf -e "${liste[@]}" | head -n 5
    echo "----------------------------"
    echo

    # Vouloir recommencer ?
    read -p "Souhaites-tu une nouvelle liste ? (oui/non) : " again
    again=$(echo "$again" | tr '[:upper:]' '[:lower:]')

    if [[ "$again" != "oui" ]]; then
        echo "Au revoir ! "
        exit 0
    fi

    clear
done
