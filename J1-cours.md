# J1

## Sujets à aborder (fiche pédagogique)

- Historique / position sur le marché
- Concepts de base : fichiers/utilisateurs/données/processus/droits

## Partie 1 : Intro + setup terminal

> Sur quelles machines peut-on retrouver des OS Linux ?
>
> - Premier OS du monde (serveurs)

> Est-ce que vous connaissez des distributions ?
>
> - Ubuntu, Debian, Fedora, Arch, etc.

> Est-ce que les machines Linux ont un serveur X (GUI) ?
>
> - Pas toujours ! Souvent en ligne de commande uniquement sur les serveurs

> Vous, qu'est-ce que vous pouvez faire pour avoir accès à un terminal ?
>
> - Linux installé nativement (ou en dual boot)
> - Windows : WSL (Windows Subsystem for Linux), Git Bash, ou une machine virtuelle (VirtualBox, VMware)
> - macOS : l'application Terminal (shell Unix, très proche de Linux)
> - Une connexion SSH vers un serveur distant (on le verra en J3)

- [ ]  **EXERCICE** : Tapez `echo Bonjour` dans votre terminal



## Partie 2 : Navigation

*Pour les personnes qui savent et maîtrisent : défi de m'apprendre quelque chose sur les commandes étudiées (man, historique)*

---

> C'est quoi l'arborescence des fichiers ?
>
> - Structure hiérarchique en arbre
> - Tout part de la racine `/`

### Commandes de base

- [ ]  `pwd` - Afficher le répertoire courant (Print Working Directory)
- [ ]  `ls` - Lister les fichiers
- [ ]  `cd <dossier>` - Changer de répertoire
- [ ]  `cd ..` - Remonter d'un niveau
- [ ]  `cd <dossier1>/<dossier2>` - Naviguer dans plusieurs niveaux
- [ ]  `cd ../..` - Remonter de deux niveaux
- [ ]  `cd /` - Aller à la racine
- [ ]  `cd ~` - Aller dans son répertoire personnel

> **Chemin absolu vs chemin relatif**
>
> - **Absolu** : commence par `/` (ou `~`), il fonctionne quel que soit l'endroit où l'on se trouve.
>   Exemple : `cd /home/<user>/CESI`
> - **Relatif** : part du répertoire courant (`pwd`), son résultat dépend donc de l'endroit où l'on est.
>   Exemple : `cd ../CESI` ou `cd CESI`
> - `.` désigne le dossier courant, `..` le dossier parent

---

### Principe fondamental

> **Tout est fichier (ou processus) sous Linux**
>
> - Les dossiers
> - Les fichiers
> - La swap
> - La configuration
> - Les mots de passe
> - Les périphériques
> - …

### Découvrir les options

- [ ]  `man ls` - Lire le manuel de ls
- [ ]  `ls -la` - Lister tous les fichiers avec détails
- [ ]  `sudo apt install tree` - Installer l'utilitaire tree (en cas de pb `sudo apt update`)
- [ ]  `man tree` - Lire le manuel de tree
- [ ]  `tree --help` - Aide rapide
- [ ]  `tree -L 1 /` - Afficher l'arborescence de la racine (niveau 1)

### 🚀 Pour aller plus loin

- `cd -` : revenir au dossier précédent
- `pushd <dossier>` / `popd` : empiler et dépiler des dossiers pour y revenir plus tard
- Les jokers (globbing) : `ls *.txt`, `ls fichier?.md`, `ls {car,bike}`
- `ls -lhS` : trier par taille, avec des tailles lisibles (K, M, G)
- `ls -lt` : trier par date de modification (`-r` pour inverser l'ordre)



## Partie 3 : Création/Suppression

*Pour les personnes qui savent et maîtrisent : défi de m'apprendre quelque chose sur les commandes étudiées + partie bonus*

---

### Créer des fichiers et dossiers

- [ ]  `mkdir <dossier>` - Créer un répertoire
- [ ]  `mkdir -p dossier1/dossier2/dossier3` - Créer une hiérarchie complète
- [ ]  `touch myFile` - Créer un fichier vide
- [ ]  `man mkdir` et `man touch` - Lire les manuels

### Écrire et afficher le contenu d'un fichier

- [ ]  `echo "texte"` - Afficher un texte dans le terminal
- [ ]  `cat <fichier>` - Afficher le contenu d'un fichier
- [ ]  `nano <fichier>` - Éditer un fichier dans le terminal

### Copier et déplacer

- [ ]  `cp <source> <destination>` - Copier un fichier
- [ ]  `cp -r <dossier> <destination>` - Copier un dossier et son contenu
- [ ]  `mv <source> <destination>` - Déplacer **ou renommer** un fichier/dossier

### Supprimer des fichiers et dossiers

> **⚠️ DANGER : `rm -rf /`**
>
> Cette commande supprime TOUT le système !
> - Jamais de `rm -rf` sur `/` ou `/*`
> - Toujours vérifier ce qu'on supprime avec `ls` avant

- [ ]  `rm <fichier>` - Supprimer un fichier
- [ ]  `rm -r <dossier>` - Supprimer un dossier récursivement
- [ ]  `rm -i <fichier>` - Demander confirmation avant suppression (recommandé)



## Partie 4 : Les droits

*Pour les personnes qui savent et maîtrisent : défi de m'apprendre quelque chose sur les commandes étudiées + partie bonus*

---

### Comprendre les droits avec `ls -la`

> **Les 10 caractères des permissions**
>
> Exemple : `-rwxr-xr--`
>
> 1. **Type de fichier** (1 caractère)
>    - `-` : fichier régulier
>    - `d` : répertoire (directory)
>    - `l` : lien symbolique (symbolic link)
>
> 2. **Permissions** (9 caractères, groupés par 3)
>    - 3 premiers : droits du **propriétaire** (user)
>    - 3 suivants : droits du **groupe** (group)
>    - 3 derniers : droits des **autres** (others/public)
>
> 3. **Valeurs des permissions**
>    - `r` (read) = 4 : lecture
>    - `w` (write) = 2 : écriture
>    - `x` (execute) = 1 : exécution
>
> **Exemple** : `chmod 755 fichier`
> - 7 (4+2+1) = rwx pour le propriétaire
> - 5 (4+1) = r-x pour le groupe
> - 5 (4+1) = r-x pour les autres

### La notation symbolique

En plus des chiffres, `chmod` accepte des lettres :

- `u` (user), `g` (group), `o` (others), `a` (all)
- `+` ajouter, `-` retirer, `=` définir exactement

```bash
chmod u+x script.sh   # Ajoute l'exécution pour le propriétaire
chmod +x script.sh    # Ajoute l'exécution pour tout le monde
```

### Qui suis-je ?

- [ ]  `whoami` - Afficher son nom d'utilisateur
- [ ]  `id` - Afficher son utilisateur, son groupe principal et tous ses groupes

### 🚀 Pour aller plus loin

- **Les droits sur un dossier** n'ont pas le même sens que sur un fichier :
  - `r` : lister le contenu (`ls`)
  - `w` : créer, renommer ou supprimer des fichiers **dans** le dossier
  - `x` : traverser le dossier (`cd`, accéder à un fichier à l'intérieur)
- `umask` : affiche le masque appliqué aux droits des nouveaux fichiers (essayez `umask`, puis `touch nouveau && ls -l nouveau`)
- Les droits spéciaux : regardez `ls -l /usr/bin/passwd`. Que signifie le `s` à la place du `x` ? (indice : `man chmod`, cherchez « setuid »)


## Partie Bonus

### Pour aller plus loin

- [ ]  `history` - Afficher l'historique des commandes
- [ ]  `man ln` - Découvrir les liens symboliques et hard links
- [ ]  `alias` - Créer des raccourcis de commandes
- [ ]  `grep` - Rechercher du texte dans des fichiers
- [ ]  `find` - Rechercher des fichiers

---

### Explorer la racine du système

- [ ]  `tree -L 1 /` - Afficher l'arborescence de la racine
- [ ]  `ls -la /` - Lister le contenu de la racine

### Les répertoires principaux de Linux

- **`/bin`** - Binaires essentiels (ce n'est PAS la corbeille !)
  - Commandes de base du système

- **`/boot`** - Fichiers de démarrage
  - Nécessaires pour démarrer votre partition/système

- **`/dev`** - Devices (périphériques)
  - Générés au boot, c'est là que vous trouverez votre clé USB

- **`/etc`** - Configuration système
  - Historiquement "et cetera", aujourd'hui "Everything To Configure"
  - Nom du système, utilisateurs, mots de passe, points de montage des partitions

- **`/home`** - Répertoires personnels des utilisateurs
  - Un dossier par utilisateur

- **`/lib`** - Bibliothèques partagées
  - Librairies système (il y en a aussi dans d'autres dossiers)

- **`/media`** - Points de montage des médias externes
  - Dossier moderne pour les périphériques amovibles

- **`/mnt`** - Points de montage temporaires
  - Dossier historique pour monter les périphériques

- **`/opt`** - Logiciels optionnels
  - Pour les logiciels tiers livrés « en bloc » (ex : Google Chrome, outils d'éditeurs), souvent sous la forme `/opt/<logiciel>/`
  - Les logiciels que vous compilez vous-même vont plutôt dans `/usr/local` (`/usr/local/bin` & `/usr/local/lib`)

- **`/proc`** - Informations système virtuelles
  - Informations sur le CPU, le kernel, les processus, etc.

- **`/root`** - Répertoire personnel de root
  - Le "home" de l'utilisateur root

- **`/run`** - Données volatiles d'exécution
  - Dossier récent, le système l'utilise pour stocker des données temporaires

- **`/sbin`** - Binaires système
  - Commandes pour les super-utilisateurs (administrateurs)

- **`/usr`** - Ressources utilisateur
  - Historiquement le dossier des utilisateurs
  - Aujourd'hui, beaucoup de distributions mettent tout dans `/usr/bin` avec un lien symbolique depuis `/bin`

- **`/srv`** - Données des services
  - Pour les serveurs : `/srv/http`, `/srv/www` ou `/srv/ftp`

- **`/sys`** - Système de fichiers virtuel
  - Informations sur les périphériques et le noyau

- **`/tmp`** - Fichiers temporaires
  - Pour les données temporaires. On peut l'utiliser librement

- **`/var`** - Données variables
  - Historiquement pour les variables qui changeaient souvent
  - Aujourd'hui principalement pour les logs (`/var/log`)

> **Note** : Certaines distributions font à leur sauce.
> Exemple : Ubuntu (20 ou 22) avec `/snap` pour les applications Snap
