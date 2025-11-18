# J3

Le jeudi 14 novembre de 8h30 à 16h30

## Sujets à aborder (fiche pédagogique) pour l'ensemble du module

- Historique / position sur le marché
- Concepts de base : file/user/data/processus/droits
- Commandes liées aux concepts de base
- Redirection des entrées / sorties
- Editeurs interactifs VI, VIM, NANO
- Présentation des streams editors wc, tr, sort, grep, cut, uniq
- Programmation du shell sh : variables, structures de contrôle if et while

## Partie 0 : Tab

La touche Tabulation est mon amie !

## Partie 1 : SSH et Clés SSH

### Qu'est-ce que SSH ?
SSH (Secure Shell) est un protocole qui permet de se connecter de manière sécurisée à un serveur distant. La connexion est cryptée, ce qui signifie que toutes les données échangées sont protégées.

### Les clés SSH
- Une paire de clés SSH comprend :
    - Une clé privée (à garder secrète)
    - Une clé publique (à partager)
- Principe : La clé publique encode, la clé privée décode
- Avantage : Plus sécurisé qu'un mot de passe

### Générer une paire de clés
```bash
# Génération basique
ssh-keygen -t rsa -b 4096

# Avec un commentaire (recommandé)
ssh-keygen -t rsa -b 4096 -C "votre_email@exemple.com"
```

### Utiliser les clés
```bash
# Copier la clé sur un serveur
ssh-copy-id user@serveur

# ou manuellement
cat ~/.ssh/id_rsa.pub | ssh user@serveur "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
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
