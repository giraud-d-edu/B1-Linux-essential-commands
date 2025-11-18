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
- [ ]  `sudo apt install tree` - Installer l'utilitaire tree
- [ ]  `man tree` - Lire le manuel de tree
- [ ]  `tree --help` - Aide rapide
- [ ]  `tree -L 1 /` - Afficher l'arborescence de la racine (niveau 1)



## Partie 3 : Création/Suppression

*Pour les personnes qui savent et maîtrisent : défi de m'apprendre quelque chose sur les commandes étudiées + partie bonus*

---

### Créer des fichiers et dossiers

- [ ]  `mkdir <dossier>` - Créer un répertoire
- [ ]  `mkdir -p dossier1/dossier2/dossier3` - Créer une hiérarchie complète
- [ ]  `touch myFile` - Créer un fichier vide
- [ ]  `man mkdir` et `man touch` - Lire les manuels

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

### Ressources complémentaires

- [Simulateur de permissions Linux](http://iamjmm.ovh/NSI/permissions/site/index.html)



## Partie Bonus

---

### Pour aller plus loin

- [ ]  `history` - Afficher l'historique des commandes
- [ ]  `man ln` - Découvrir les liens symboliques et hard links
- [ ]  `alias` - Créer des raccourcis de commandes
- [ ]  `grep` - Rechercher du texte dans des fichiers
- [ ]  `find` - Rechercher des fichiers

### Défis pour les plus avancés

1. Créer un alias pour `ls -la` appelé `ll`
2. Utiliser `history | grep cd` pour voir toutes les fois où vous avez utilisé `cd`
3. Créer un lien symbolique avec `ln -s`



## Partie Ultra Bonus : Architecture avancée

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
  - Pour les logiciels que vous compilez (`/opt/bin` & `/opt/lib`)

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
