#!/bin/bash

LOGDIR="./logs"
LOGFILE="$LOGDIR/script.log"

mkdir -p "$LOGDIR"
echo "$(date '+%Y-%m-%d %H:%M:%S') Début du script"

if ! command -v git &> /dev/null
then
    echo "Git n'est pas installé. Installation en cours..."
    sudo apt update
    sudo apt install git -y
fi

if ! command -v python3 &> /dev/null
then
    echo "Python3 n'est pas installé. Installation en cours..."
    sudo apt update
    sudo apt install python3 -y
fi

if [ ! -d "ASCIIStarWars" ]; then
    echo "Clonage du dépôt ASCIIStarWars..."
    git clone https://github.com/mgracanin/ASCIIStarWars.git
fi

cd ASCIIStarWars || { echo "Erreur: dossier non trouvé"; exit 1; }

echo "Lancement de Star Wars ASCII..."
python3 __init__.py >> ../$LOGFILE 2>&1
