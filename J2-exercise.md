# Exercices J2 - Redirections et manipulation de fichiers

# Partie 1 : Révision du J1

## Questions de compréhension

⚠️ **ATTENTION** : Exécutez uniquement les commandes que vous comprenez !

Répondez aux questions suivantes dans un fichier texte :

* Que fait la commande `cd ..` ?
* Que fait la commande `cd -` ?
* Que fait la commande `ls /home` ?
* Que fait la commande `ls -R /` ?
* ⚠️ **Que fait la commande `rm -rf /` ?** (NE PAS EXÉCUTER !)

**Fichier de réponses** : `/home/<user>/CESI/2025-cmd-linux/exercices/J2/reponses`

**Question bonus** : Comment protéger votre fichier pour éviter qu'il soit modifié accidentellement ?

## Création d'un script

Créez le script `J2-P1-exercise.sh` pour réaliser les tâches suivantes :

Créez les fichiers et dossiers suivants :
* `/home/<user>/CESI/2025-cmd-linux/exercices/J2/instructions` (en tant que fichier)
* `/home/<user>/CESI/2025-cmd-linux/exercices/J2/my-list-of-cmd` (en tant que fichier)
* `/home/<user>/CESI/2025-cmd-linux/exercices/J2/data` (en tant que dossier)
* `/home/<user>/CESI/2025-cmd-linux/note-pad/cmd-utils-J2` (en tant que fichier, avec le contenu "Hello World!" et des droits d'écriture pour le propriétaire, le groupe, et les autres)
* `/home/<user>/CESI/2025-cmd-linux/note-pad/personal-notes.txt` (en tant que fichier)

## Bonus 1 : Sécuriser le script

**Défi** : Je vais essayer de tester votre script de manière inattendue.

Rendez votre script robuste !

> **Indice** : Pensez à la différence entre chemin absolu et chemin relatif
>
> Que se passe-t-il si quelqu'un exécute votre script depuis un autre répertoire ?

## Bonus 2 : Explorer des scripts existants

Clonez le dépôt git suivant et explorez les scripts de la J1 :

```bash
git clone https://github.com/giraud-d-edu/B1-Linux-essential-commands.git
```

Analysez les différentes approches utilisées par d'autres étudiants (dossiers `2024-J1-mini-projects/` et `2025-J1-mini-projects/`).

# Partie 2 : Les redirections

## Exercices pratiques

1. **Créer un fichier avec echo**
   * Créez un fichier `toto` contenant le texte `Hello World!`
   * Indice : utilisez `echo` et une redirection

2. **Ajouter du contenu**
   * Modifiez le fichier `toto` pour qu'il contienne `Hello World! Bonjour` **sans écrire explicitement "Hello World"** dans la commande
   * Indice : utilisez `>>` pour ajouter du contenu

3. **Lister le contenu système**
   * Créez un fichier `root_dir` listant tous les fichiers et dossiers à la racine du système

4. **Analyser l'historique**
   * Créez un fichier `history_mkdir` contenant le nombre de fois où vous avez utilisé la commande `mkdir`
   * Indice : combinez `history`, `grep` et `wc`

5. **Compter les caractères**
   * Combien de caractères contient le fichier `toto` ?
   * Utilisez le fichier en STDIN avec `<`

## Bonus 1 : Créativité avec les pipes

**Défi** : Impressionnez-moi !

* Utilisez des redirections et des pipes de manière créative
* Accomplissez une tâche complexe en une seule ligne
* Exemples d'inspiration :
  - Trouvez les 5 commandes que vous utilisez le plus
  - Créez un rapport système automatique
  - Filtrez et triez des données de manière élégante

> Exemple d'une étudiante de 2025 pour les 5 commandes les plus utilisées : voir `2025_J2/marion_5cmdHistory.sh`

## Bonus 2 : Personnaliser son terminal avec .bashrc

[Documentation sur le fichier .bashrc](https://ultahost.com/knowledge-base/bashrc-file-in-linux/)

**Tâches** :
* Créez l'alias `..` pour `cd ..`
* Créez l'alias `ll` pour `ls -la`
* Créez d'autres alias de votre choix (soyez créatifs !)

**Pour appliquer les changements** : `source ~/.bashrc`

# Partie 3 : Avec des fichiers de logs

Le fichier source est : `ressources/ssh-log`

> Commencez par observer le fichier (`head`, `less`) : de quel jour datent les entrées ? Quelles colonnes repérez-vous ?

## Niveau 1

1. Compter le nombre total de lignes
    - Objectif : Utiliser `wc` pour compter les lignes dans le fichier de log.
    - Commande :


2. Rechercher une date spécifique
    - Objectif : Utiliser `grep` pour trouver toutes les entrées correspondant à un moment précis, par exemple toutes celles de 7h du matin (`"Dec 10 07:"`).
    - Commande :


3. Extraire les premières lignes du fichier
    - Objectif : Utiliser `head` pour afficher les 10 premières lignes et observer la structure du fichier de log.
    - Commande :


## Niveau 2

1. Compter les occurrences d'une adresse IP
    - Objectif : Rechercher une adresse IP spécifique (par exemple "183.62.140.253") et utiliser `wc` pour compter le nombre d'occurrences.
    - Commande :


2. Lister les 5 dernières tentatives de connexion
    - Objectif : Utiliser `tail` pour afficher les 5 dernières lignes du log.
    - Commande :


3. Extraire les heures des tentatives de connexion
    - Objectif : Utiliser `awk` pour extraire l'heure de chaque tentative de connexion.
    - Commande :


## Niveau 3

1. Comptabiliser les lignes de log par heure
    - Objectif : Utiliser `awk` pour extraire l'heure (uniquement les 2 premiers caractères de la colonne de l'heure), puis `sort` et `uniq -c` pour compter les occurrences de chaque heure.
    - Indice : `substr(texte, début, longueur)` existe dans `awk`.
    - Commande :


2. Lister les adresses IP distinctes avec leurs occurrences
    - Objectif : Utiliser `grep` pour extraire les adresses IP, puis `sort` et `uniq -c` pour lister chaque adresse avec le nombre d'occurrences.
    - Indice : `grep -o` n'affiche que la partie qui correspond au motif.
    - Commande :


3. Trouver les lignes avec des erreurs spécifiques
    - Objectif : Utiliser `grep` avec une regex pour trouver les lignes contenant des erreurs comme "Failed password".
    - Commande :


4. Comparer les heures de connexion réussie et échouée
    - Objectif : Filtrer les lignes avec "Accepted password" et "Failed password", extraire l'heure, puis trier pour comparaison.
    - Question : combien de connexions réussies trouvez-vous ? Et combien d'échecs ? Qu'en concluez-vous sur ce serveur ?
    - Commandes :

## 🚀 Niveau 4 (pour aller plus loin)

1. Le top 5 des adresses IP qui apparaissent le plus dans le log
2. Le top 5 des noms d'utilisateurs **invalides** essayés par les attaquants (lignes `Invalid user ...`)
3. Le nombre de « Failed password » par tranche de 10 minutes (ex : `07:20`, `07:30`…). Repérez les pics d'attaque.
4. Les adresses IP qui ont plus de 50 « Failed password » (ce sont celles qu'un admin bloquerait)

## Bonus

[Comment trouver les fichiers volumineux sous Linux](https://www.malekal.com/comment-trouver-fichiers-volumineux-linux/) :

```bash
sudo du -a /home/ | sort -n | tail -10
```

# Partie 4 : Projets en binôme

**Organisation** : Formez des binômes

**Durée suggérée** : 2h

## Objectif

Créez un script avancé qui utilise les redirections, les pipes et les commandes vues aujourd'hui.

## Suggestions de projets

### Projet 1 : Analyseur de logs système
* Analyser `/var/log/syslog` ou un fichier de log
* Extraire les erreurs, warnings
* Générer un rapport HTML ou texte
* Trier par fréquence ou par date

### Projet 2 : Moniteur système
* Afficher les informations CPU, mémoire, disque
* Top 10 des processus par consommation
* Créer un dashboard texte avec mise à jour automatique
* Sauvegarder l'historique dans un fichier

### Projet 3 : Organisateur de fichiers
* Scanner un répertoire
* Trier les fichiers par type, taille, date
* Générer un rapport de l'espace utilisé
* Proposer des fichiers à nettoyer

### Projet 4 : Votre idée !
* Soyez créatifs !
* Utilisez ce que vous avez appris

## Présentation

Chaque binôme présente son script (5-10 min max) :
* Démonstration en live
* Explication des choix techniques
* Difficultés rencontrées et solutions

---

