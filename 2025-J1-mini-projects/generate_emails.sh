#!/bin/bash

# Nombre d'emails à générer
COUNT=20

# Domaine utilisé
DOMAIN="example.com"

# Fonction pour générer une chaîne aléatoire
generate_string() {
    tr -dc 'a-z0-9' </dev/urandom | head -c 12
}

# Boucle de génération d'emails
for ((i=1; i<=COUNT; i++)); do
    username=$(generate_string)
    echo "${username}@${DOMAIN}"
done
