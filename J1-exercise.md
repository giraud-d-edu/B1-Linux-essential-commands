# Exercices J1 - Linux Essentials

## Step 0 : Préparation

Ouvrez un terminal sur votre machine.

---

# Step 1 : Matinée - Navigation et création de fichiers

## A) Créer l'arborescence suivante

Créez les fichiers et dossiers suivants :

* `/home/<user>/CESI/2025-cmd-linux/exercices/J1/instructions` **(fichier)**
* `/home/<user>/CESI/2025-cmd-linux/exercices/J1/my-list-of-cmd` **(fichier)**
* `/home/<user>/CESI/2025-cmd-linux/exercices/J2` **(dossier)**
* `/home/<user>/CESI/2025-cmd-linux/exercices/J3` **(dossier)**
* `/home/<user>/CESI/2025-cmd-linux/note-pad` **(dossier)**
* `/home/<user>/CESI/2025-cmd-linux/note-pad/cmd-utils` **(fichier)**
* `/home/<user>/CESI/2025-cmd-linux/note-pad/personal-notes.txt` **(fichier)**

**Ensuite**, listez le contenu de chaque dossier avec **2 commandes différentes**.

### Astuces
* `man ls` - Manuel de la commande ls
* `man tree` - Manuel de la commande tree (à installer si nécessaire)


## B) Lister les commandes utilisées

Listez dans le fichier `my-list-of-cmd` toutes les commandes que vous avez utilisées pour compléter la tâche A.

Vous pouvez utiliser un éditeur de texte pour écrire dans un fichier (ex : `nano`).

### Astuces
* Utilisez la **flèche haut** pour retrouver les dernières commandes utilisées
* Il existe une commande qui liste l'historique de toutes vos commandes


## C) Copier le contenu dans le fichier instructions

Copiez le contenu de "Step 1" dans le fichier `instructions`.

Ensuite, affichez le contenu de ce fichier dans le terminal.


## D) Créer plusieurs dossiers avec des fichiers

Dans `/home/<user>/CESI/2025-cmd-linux/exercices/J1/`, créez les dossiers : `car`, `bike`, `train`

Dans chaque dossier, ajoutez deux fichiers : `speed` et `desc`


## E) Attention avec la commande `rm` !

* Supprimez le fichier `speed` dans le dossier `bike`
* Supprimez le dossier `car` (et tout son contenu)
* Ensuite, listez le contenu de `/home/<user>/CESI/2025-cmd-linux/exercices/J1/`

---

## §) Bonus (pour les plus rapides)

* Si vous avez terminé la section vous pouvez aider les autres
* Comment transformer `my-list-of-cmd` pour utiliser une seule commande et compléter la tâche A ? (indice : commande qui commence par "s")

---

# Step 2 : Après-midi - Droits et scripts

## A) Modifier les droits

**Exercice** : Pratiquez la commande `chmod`

1. Créez un fichier `test.txt`
2. Regardez ses permissions avec `ls -l test.txt`
3. Changez ses permissions avec `chmod 644 test.txt`
4. Vérifiez le changement avec `ls -l test.txt`
5. Essayez d'autres combinaisons (755, 777, 600, etc.)

### Objectif
Comprendre comment fonctionnent les permissions en notation octale.

### 🚀 Pour aller plus loin

1. **Prédire avant de vérifier** : quelle est la valeur octale de `-rw-r-----` ? Et de `-rwx--x--x` ? Vérifiez avec `chmod` puis `ls -l`.
2. Retirez le droit de lecture sur `test.txt` (`chmod u-r test.txt`), puis essayez `cat test.txt`. Que se passe-t-il ?
3. Créez un dossier `coffre`, mettez un fichier dedans, puis retirez le droit `x` sur le dossier (`chmod u-x coffre`). Essayez `cd coffre`, `ls coffre` et `cat coffre/<fichier>`. Qu'en déduisez-vous sur le rôle du `x` pour un dossier ?
4. Remettez les droits en place pour pouvoir supprimer vos fichiers de test.


## B) Scripts basiques

**Exercice** : Créez un script shell qui refait automatiquement toutes les commandes du Step 1.

1. Créez un fichier `setup.sh`
2. Ajoutez le shebang : `#!/bin/bash`
3. Ajoutez toutes vos commandes du Step 1
4. Rendez le script exécutable avec `chmod +x setup.sh`
5. Exécutez-le avec `./setup.sh`

### Ressources
* [Documentation avancée sur les scripts shell](https://doc.ubuntu-fr.org/tutoriel/script_shell)

### 🚀 Pour aller plus loin

1. Lancez votre script **deux fois de suite**. Affiche-t-il des erreurs la deuxième fois ? Rendez-le relançable sans erreur (indice : `mkdir -p`).
2. Faites en sorte que le script accepte en argument le dossier où créer l'arborescence : `./setup.sh /tmp/test` (indice : `$1` contient le premier argument).
3. Ajoutez des `echo` pour afficher ce que fait le script à chaque étape.


## C) Projet en binôme

**Organisation** : Formez des binômes

**Objectif** : Créer le meilleur script pour gagner des points bonus

### Suggestions de projets
1. Un script qui crée une structure de projet complète
2. Un script de sauvegarde automatique
3. Un script qui affiche des informations système
4. Un mini-jeu en ligne de commande
5. Votre propre idée créative !

### Critères d'évaluation
* Fonctionnalité
* Créativité
* Gestion des erreurs
* Clarté du code

**Temps suggéré** : 1h30 - 2h

**Présentation** : Chaque binôme présente son script (5 min max)

## D) Défis pour les plus avancés

1. Créer un alias pour `ls -la` appelé `ll`
2. Utiliser `history | grep cd` pour voir toutes les fois où vous avez utilisé `cd`
3. Créer un lien symbolique avec `ln -s`
