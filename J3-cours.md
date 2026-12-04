# J3

## Sujets à aborder (fiche pédagogique) pour l'ensemble du module

- Historique / position sur le marché
- Concepts de base : file/user/data/processus/droits
- Commandes liées aux concepts de base
- Redirection des entrées / sorties

- Editeurs interactifs VI, VIM, NANO
- Présentation des streams editors wc, tr, sort, grep, cut, uniq
- Programmation du shell sh : variables, structures de contrôle if et while

## Partie 0 : Tab

La touche Tabulation est mon amie ! (une fois : complète ; deux fois : propose les possibilités)

Autres raccourcis qui font gagner du temps :

| Raccourci | Effet |
|---|---|
| `CTRL + R` | Rechercher dans l'historique (retapez `CTRL + R` pour remonter) |
| `CTRL + C` | Interrompre la commande en cours |
| `CTRL + L` | Nettoyer l'écran (comme `clear`) |
| `CTRL + A` / `CTRL + E` | Aller au début / à la fin de la ligne |
| `CTRL + D` | Fin d'entrée (EOF), ou quitter le terminal / la session SSH |

## Partie 1 : SSH et Clés SSH

### Qu'est-ce que SSH ?
SSH (Secure Shell) est un protocole qui permet de se connecter de manière sécurisée à un serveur distant. La connexion est chiffrée, ce qui signifie que toutes les données échangées sont protégées.

### Les clés SSH
- Une paire de clés SSH comprend :
    - Une clé privée (à garder secrète)
    - Une clé publique (à partager)
- Principe : on dépose la clé publique sur le serveur. À la connexion, votre clé privée **signe** un défi envoyé par le serveur, et le serveur **vérifie** cette signature avec la clé publique. La clé privée ne quitte jamais votre machine.
- Avantage : Plus sécurisé qu'un mot de passe (rien à deviner, rien qui transite sur le réseau)

### Générer une paire de clés
```bash
# Génération recommandée (algorithme moderne, clés courtes)
ssh-keygen -t ed25519 -C "votre_email@exemple.com"

# Alternative si ed25519 n'est pas supporté (vieux serveurs)
ssh-keygen -t rsa -b 4096 -C "votre_email@exemple.com"

# Afficher sa clé publique
cat ~/.ssh/id_ed25519.pub
```

### Utiliser les clés
```bash
# Copier la clé sur un serveur
ssh-copy-id user@serveur

# ou manuellement
cat ~/.ssh/id_ed25519.pub | ssh user@serveur "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
```

## Partie 2 : RÉVISION - Gestion des Droits

### Les Utilisateurs et Groupes

Sous Linux, la gestion des permissions repose sur les utilisateurs et les groupes :

- **Chaque fichier appartient à un utilisateur et un groupe**
- **Les utilisateurs peuvent appartenir à plusieurs groupes**
- Le fichier `/etc/passwd` contient les informations utilisateurs
- Le fichier `/etc/group` contient les informations groupes

### Commandes de Base

```bash
# Voir à qui appartient un fichier
ls -l fichier

# Voir les groupes auxquels appartient un utilisateur
groups utilisateur

# Changer le propriétaire d'un fichier
chown utilisateur fichier
chown utilisateur:groupe fichier

# Créer un groupe
sudo addgroup nouveau_groupe

# Ajouter un utilisateur à un groupe
sudo usermod -a -G nouveau_groupe utilisateur
# ⚠️ Le nouveau groupe n'est pris en compte qu'à la prochaine connexion
#    (se déconnecter / reconnecter, ou `newgrp nouveau_groupe`). Vérifier avec `id`.

# Changer le groupe d'un fichier
chgrp nouveau_groupe fichier
```

### Les Droits d'Accès
```bash
# Format : rwxrwxrwx
# r (4) : lecture
# w (2) : écriture
# x (1) : exécution
# Pour : user/group/others

# Exemples chmod
chmod 755 fichier  # rwxr-xr-x
chmod u+x fichier  # Ajoute exécution pour user
chmod g-w fichier  # Retire écriture pour groupe
```

> **Rappel : les droits sur un dossier**
>
> - `r` : lister le contenu
> - `w` : créer / supprimer des fichiers dedans
> - `x` : traverser le dossier (y entrer, accéder à ce qu'il contient)
>
> Pour atteindre `/home/alice/partage`, il faut le droit `x` sur `/home`, sur `/home/alice` **et** sur `partage`.

### 🚀 Pour aller plus loin : le dossier partagé parfait

Problème : dans un dossier de groupe, chaque nouveau fichier appartient au groupe principal de celui qui le crée, pas au groupe du dossier.

Solution : le bit **setgid** sur le dossier.

```bash
sudo chmod 2770 /srv/projet   # le "2" = setgid
ls -ld /srv/projet            # drwxrws--- : le "s" remplace le "x" du groupe
touch /srv/projet/test && ls -l /srv/projet/test   # le fichier hérite du groupe du dossier
```

## Partie 3 : RÉVISION - Redirections

### Types de Redirections

```bash
# Sortie standard (stdout)
commande > fichier     # Écrase le contenu
commande >> fichier    # Ajoute à la fin

# Entrée standard (stdin)
commande < fichier

# Erreur standard (stderr)
commande 2> fichier    # Redirige uniquement les erreurs
commande 2>> fichier   # Ajoute les erreurs

# Rediriger stdout et stderr ensemble
commande &> fichier    # Tout dans le même fichier
```

### Les Pipes

Les pipes permettent de chaîner les commandes :

```bash
# Enchaîner des commandes
commande1 | commande2

# Exemples pratiques
ps aux | grep nginx                    # Filtrer les processus
history | grep mkdir | wc -l           # Compter les utilisations de mkdir
cat fichier | sort | uniq -c | sort -nr  # Trier et compter les doublons
```

## Partie 4 : RÉVISION - Recherche dans les Fichiers

### Find - Rechercher des fichiers

```bash
# Recherche par nom
find /chemin -name "pattern"
find . -name "*.txt"              # Tous les .txt dans le répertoire courant

# Recherche par type
find /chemin -type f              # Fichiers uniquement
find /chemin -type d              # Dossiers uniquement

# Recherche par taille
find /chemin -size +10M           # Fichiers > 10 Mo

# Avec exécution d'une commande
find /chemin -name "*.txt" -exec cat {} \;
find /chemin -type f -empty -delete  # Supprimer fichiers vides
```

### Grep - Rechercher dans le contenu

```bash
# Recherche simple
grep "motif" fichier

# Options utiles
grep -i "motif" fichier           # Insensible à la casse
grep -r "motif" dossier           # Recherche récursive
grep -v "motif" fichier           # Inverse (lignes qui NE contiennent PAS le motif)
grep -n "motif" fichier           # Avec numéros de ligne
grep -c "motif" fichier           # Compter les occurrences

# Avec expressions régulières
grep -E "error|warning" fichier   # OU logique
```

### AWK - Manipuler des colonnes

```bash
# Format de base
awk 'pattern { action }' fichier

# Exemples
awk '{ print $1 }'                # Affiche la première colonne
awk '{ print $1, $3 }'            # Colonnes 1 et 3
awk -F: '{ print $1 }'            # Avec séparateur personnalisé (:)
awk '$3 > 100 { print }'          # Avec condition
awk 'NR > 1 { print }'            # Sauter la première ligne
awk '{ sum += $1 } END { print sum }'  # Somme de la première colonne
```

## Partie 5 : Scripting Bash

[La documentation complète](https://doc.ubuntu-fr.org/tutoriel/script_shell)

### Variables

```bash
# Définition (PAS d'espaces autour du =)
nom="valeur"
nombre=42
chemin="/home/user"

# Utilisation
echo $nom
echo ${nom}          # Notation recommandée pour éviter l'ambiguïté

# Variables spéciales
$0      # Nom du script
$1      # Premier argument
$2      # Deuxième argument
$#      # Nombre d'arguments
$@      # Tous les arguments
$?      # Code retour de la dernière commande (0 = succès)
$$      # PID du script

# Exemple
echo "Script: $0, Premier arg: $1, Nombre d'args: $#"
```

> **Bonne pratique** : mettez toujours vos variables entre guillemets (`"$nom"`).
> Sans guillemets, une valeur contenant un espace (`mon fichier.txt`) est découpée en plusieurs mots.

### Récupérer le résultat d'une commande et calculer

```bash
# $(commande) : remplacé par le résultat (STDOUT) de la commande
aujourdhui=$(date +%Y-%m-%d)
nb_fichiers=$(ls | wc -l)
echo "Le $aujourdhui, il y a $nb_fichiers fichiers ici"

# $(( calcul )) : calcul sur des nombres entiers
a=5
b=3
echo $((a + b))      # 8
echo $((a * b))      # 15
echo $((a / b))      # 1 (division entière)
echo $((a % b))      # 2 (reste de la division)
```

### Conditions

```bash
# Structure if
if [ condition ]; then
    commandes
elif [ autre_condition ]; then
    commandes
else
    commandes
fi

# Tests sur fichiers
[ -f fichier ]      # Existe et est un fichier
[ -d dossier ]      # Existe et est un dossier
[ -e chemin ]       # Existe (fichier ou dossier)
[ -r fichier ]      # Lisible
[ -w fichier ]      # Modifiable
[ -x fichier ]      # Exécutable

# Tests numériques
[ $a -eq $b ]       # Égal à (equal)
[ $a -ne $b ]       # Différent de (not equal)
[ $a -gt $b ]       # Plus grand que (greater than)
[ $a -lt $b ]       # Plus petit que (less than)

# Tests sur chaînes
[ "$a" = "$b" ]     # Égalité de chaînes
[ "$a" != "$b" ]    # Différence de chaînes
[ -z "$a" ]         # Chaîne vide
[ -n "$a" ]         # Chaîne non vide

# Opérateurs logiques
[ condition1 ] && [ condition2 ]  # ET
[ condition1 ] || [ condition2 ]  # OU
```

### Boucles

```bash
# Boucle for avec séquence
for i in {1..5}; do
    echo "Itération $i"
done

# Boucle for sur des fichiers
for fichier in *.txt; do
    echo "Traitement de $fichier"
done

# Boucle for sur des valeurs
for animal in chat chien oiseau; do
    echo "Animal: $animal"
done

# Boucle while
compteur=0
while [ $compteur -lt 5 ]; do
    echo "Compteur: $compteur"
    compteur=$((compteur + 1))
done

# Lecture ligne par ligne d'un fichier
while read ligne; do
    echo "Ligne: $ligne"
done < fichier.txt

# Lecture utilisateur
read -p "Entrez votre nom : " nom
echo "Bonjour $nom !"
```

### Fonctions

```bash
# Définir une fonction
ma_fonction() {
    echo "Arguments: $@"
    return 0
}

# Appeler une fonction
ma_fonction arg1 arg2

# Fonction avec valeur de retour
additionner() {
    result=$(($1 + $2))
    echo $result
}

somme=$(additionner 5 3)
echo "5 + 3 = $somme"
```

### 🚀 Pour aller plus loin

```bash
# case : alternative lisible à une suite de if/elif
case "$choix" in
    1) echo "Option 1" ;;
    2|3) echo "Option 2 ou 3" ;;
    q) exit 0 ;;
    *) echo "Choix invalide" ;;
esac

# Codes de sortie : 0 = succès, autre = erreur
if [ ! -f "$1" ]; then
    echo "Fichier introuvable" >&2   # message d'erreur sur STDERR
    exit 1
fi

# [[ ]] : version bash plus puissante que [ ]
[[ "$reponse" =~ ^[0-9]+$ ]] && echo "C'est un nombre"   # regex
[[ -f "$a" && -r "$a" ]]                                  # && à l'intérieur

# Mode strict : arrêter le script à la première erreur
set -euo pipefail
```

**ShellCheck** : un outil qui relit vos scripts et signale les erreurs classiques (guillemets oubliés, variables non définies…).

```bash
sudo apt install shellcheck
shellcheck mon_script.sh
```

## Partie 6 : Les processus

Chaque programme lancé est un **processus**, identifié par un numéro unique : le **PID**.

### Observer

```bash
ps aux                  # Tous les processus du système
ps aux | grep sshd      # Filtrer les processus sshd
ps -u $USER             # Uniquement mes processus
top                     # Vue en temps réel (q pour quitter)
htop                    # Version plus lisible de top (sudo apt install htop)
```

### Arrêter

```bash
kill <PID>              # Demande poliment au processus de s'arrêter (signal TERM)
kill -9 <PID>           # Force l'arrêt immédiat (signal KILL)
pkill <nom>             # Arrête les processus par leur nom
pkill -u $USER          # ⚠️ Arrête TOUS mes processus (y compris ma session SSH !)
```

### Premier plan / arrière-plan

```bash
sleep 100 &             # Lance en arrière-plan (le terminal reste disponible)
jobs                    # Liste les tâches lancées depuis ce terminal
fg %1                   # Ramène la tâche 1 au premier plan
# CTRL + C : arrête le processus au premier plan
# CTRL + Z : met en pause le processus au premier plan
bg %1                   # Relance en arrière-plan une tâche mise en pause
```

### Les limites du système

```bash
ulimit -a               # Affiche toutes les limites de ma session
ulimit -u               # Nombre maximum de processus que je peux lancer
```

> Question pour le défi de 16h : comment un administrateur peut-il empêcher un utilisateur de lancer des milliers de processus ?

## Partie 7 : Survivre dans vim

`vi` / `vim` est installé sur presque tous les serveurs, parfois sans `nano`. Certaines commandes (`git commit`, `crontab -e`, `visudo`) peuvent aussi l'ouvrir automatiquement.

vim a des **modes** : on ne tape pas du texte directement à l'ouverture.

| Touche | Effet |
|---|---|
| `i` | Passer en mode **insertion** (on peut taper du texte) |
| `Esc` | Revenir en mode **normal** |
| `:w` | Enregistrer |
| `:q` | Quitter |
| `:wq` | Enregistrer et quitter |
| `:q!` | Quitter **sans** enregistrer |
| `/motif` | Rechercher (`n` pour l'occurrence suivante) |
| `dd` | Supprimer (couper) la ligne |
| `p` | Coller |
| `u` | Annuler |

> **Coincé dans vim ?** `Esc` puis `:q!` puis `ENTRÉE`.

🚀 Pour aller plus loin : lancez `vimtutor`, un tutoriel interactif d'environ 30 minutes.
