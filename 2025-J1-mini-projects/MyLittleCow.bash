#!/bin/bash

MainTitle() {
    echo "Bienvenue dans ce mini-jeu My Little Cow (Garanti sans IA Générative)"
    sleep 1
    echo "Pour jouer à ce jeu avec toutes ses fonctionnalités, vous aurez besoin de télécharger les éléments suivants:"
    sleep 1
    echo "lolcat"
    sleep 1
    echo "cowsay"
    sleep 1
    echo "Sans ceux-là, le jeu peut être instable et la partie peut planter."
    sleep 1
    echo "Souhaitez-vous poursuivre avec les installations?"
    select strictreply in "Oui" "Non"; do
        relaxedreply=${strictreply:-$REPLY}
        case $relaxedreply in
            Yes | yes | YES | y | O | o | Oui | oui | OUI)
                sudo apt install lolcat
                sudo apt install cowsay
                echo "Installations terminées."
                break
                ;;
            No | no | n | N | Non | NON | non)
                echo "Installations des éléments nécessaires non-effectuées : le jeu peut être instable."
                break
                ;;
        esac
    done
    sleep 1
}

CommencerAventure() {
    echo "Commencer l'aventure?"
    select strictreply in "Oui" "Non"; do
        relaxedreply=${strictreply:-$REPLY}
        case $relaxedreply in
            Yes | yes | YES | y | O | o | Oui | oui | OUI)
                echo "Alors c'est parti!"; PetitSpeechDeFinDExo
                break
                ;;
            No | no | n | N | Non | NON | non)
                echo "Êtes-vous sûrs de vouloir quitter le jeu?"
                select strictreply in "Oui" "Non"; do
                    relaxedreply=${strictreply:-$REPLY}
                    case $relaxedreply in
                        Yes | yes | YES | y | O | o | Oui | oui | OUI)
                            echo "La petite vache espère vous revoir bientôt!"
                            exit
                            ;;
                        No | no | n | N | Non | NON | non)
                            CommencerAventure
                            ;;
                    esac
                done
                ;;
        esac
    done
}

PetitSpeechDeFinDExo() {
    cowsay "Hello! Merci d'être arrivé.e jusque là!" | lolcat
    cowsay "C'est le tout premier code un peu plus complexe de mon créateur qui n'a malheureusement pas encore eu le temps d'écrire l'aventure, mais a bien travaillé malgré tout!" |lolcat
    cowsay "Son cerveau a fondu quelque peu mais ce fût un moment riche d'enseignement et de satisfaction!" |lolcat
    cowsay "Peut-être à bientôt?" |lolcat
}

#Lancement
MainTitle
CommencerAventure