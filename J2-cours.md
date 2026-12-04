# J2

## Sujets à aborder (fiche pédagogique)

- Commandes liées aux concepts de base
- Redirection des entrées/sorties

## Partie 1 : Révision du J1

Voir le fichier `J1-cours.md` pour les détails.

## Partie 2 : Les redirections

![Les redirections](assets/redirection-from-ryanstutorials.net.png)

*Source : [Piping and Redirection](https://ryanstutorials.net/linuxtutorial/piping.php)*

> Quand j'utilise la commande `ls` dans mon terminal,
>
> le résultat est envoyé vers la sortie standard (STDOUT), et mon terminal l'affiche.
>
> C'est le comportement par défaut, identique pour les erreurs (STDERR).

### STDOUT : Les redirections vers un fichier : `>` et `>>`

La redirection `>` permet de rediriger STDOUT vers un fichier.

> Lorsque j'exécute `ls > my_file` dans mon terminal,
>
> le résultat est envoyé vers STDOUT.
>
> Dans ce cas, le résultat de la commande est stocké dans `my_file` (je peux vérifier avec `cat my_file`).

La redirection de base va écraser le contenu de mon fichier.

Si je veux ajouter le résultat à la fin de mon fichier sans le remplacer, j'utilise `>>`.

### STDIN : Les redirections depuis un fichier : `<`

> La commande `wc` (acronyme de word count) permet de compter les mots, lignes, et caractères dans un fichier.
>
> ![WC input](assets/wc-stdin-input.png)
>
> Ici, j'ai tapé `wc`, puis appuyé sur ENTRÉE.
>
> Mon curseur attend une entrée (je peux taper du texte).
>
> Ce texte sera envoyé à STDIN (Standard Input) de la commande `wc`.
>
> Pour terminer l'entrée, j'utilise `CTRL + D` (signifiant la fin de fichier, EOF).
>
> ![WC res](assets/wc-stdin-res.png)

Je peux rediriger un fichier vers STDIN en utilisant `<`,
ou via certaines commandes qui acceptent la saisie de STDIN dans le terminal.

> Par exemple, `wc < my_file` produira (presque) le même résultat que `wc my_file`.
>
> Pourquoi « presque » ? Avec `<`, c'est le shell qui ouvre le fichier et `wc` reçoit seulement un flux de données : il ne connaît pas le nom du fichier, donc il ne l'affiche pas.

### Les pipes : `|`

Les pipes permettent de rediriger STDOUT d'une commande vers STDIN d'une autre commande.

> Quand j'exécute `ls | wc` dans mon terminal,
>
> le résultat de `ls` est envoyé vers STDOUT.
>
> Ce résultat est ensuite redirigé vers STDIN de la commande `wc`.
>
> `wc` va compter le nombre de lignes, de mots et de caractères.
>
> ![ls pipe wc](assets/ls-pipe-wc.png)

Les pipes peuvent être enchaînés.

> Que fait la commande suivante : `history | grep cd | wc -l` ?
>
> Et si on remplace `wc -l` par `wc -w`, que compte-t-on ?

### Bonus : Les autres redirections

#### Redirection des erreurs

- `2>` : Rediriger STDERR vers un fichier (écrase)
- `2>>` : Rediriger STDERR vers un fichier (append)
- `&>` : Rediriger STDOUT et STDERR vers un fichier (écrase)
- `&>>` : Rediriger STDOUT et STDERR vers un fichier (append)

> **Note** : "Append" signifie que le résultat est ajouté à la fin du fichier sans écraser le contenu existant.

#### Exemples pratiques

```bash
# Séparer les sorties normales et les erreurs
ls /home /nonexistent > output.txt 2> errors.txt

# Rediriger tout dans le même fichier
commande &> all_output.txt

# Ignorer les erreurs (rediriger vers /dev/null)
commande 2> /dev/null
```

## Partie 3 : Commandes utiles pour parcourir de gros fichiers

### Commandes de visualisation

- `tail` : Affiche les dernières lignes d'un fichier
  - `tail -n 20 fichier` : Affiche les 20 dernières lignes
  - `tail -f fichier` : Suit le fichier en temps réel (utile pour les logs)

- `head` : Affiche les premières lignes d'un fichier
  - `head -n 10 fichier` : Affiche les 10 premières lignes

- `less` : Affiche le contenu d'un fichier page par page (interactif)
  - Navigation : flèches, espace, `q` pour quitter
  - Recherche : `/motif` pour rechercher

### Commandes de recherche

- `grep` : Recherche des motifs dans un fichier
  - `grep "motif" fichier` : Recherche simple
  - `grep -i "motif" fichier` : Insensible à la casse
  - `grep -r "motif" dossier` : Recherche récursive

- `find` : Recherche des fichiers par nom, type, taille, etc.
  - `find /chemin -name "*.txt"` : Trouve tous les fichiers .txt

### Commandes de manipulation

- `sort` : Trie les lignes d'un fichier
  - `sort fichier` : Tri alphabétique
  - `sort -n fichier` : Tri numérique

- `uniq` : Supprime les doublons **consécutifs** (d'où la nécessité de trier avant avec `sort`)
  - `sort fichier | uniq` : Lignes uniques
  - `sort fichier | uniq -c` : Compte les occurrences

- `cut` : Découpe les lignes selon un délimiteur
  - `cut -d':' -f1 fichier` : Première colonne avec `:` comme délimiteur

- `awk` : Outil puissant de manipulation de colonnes
  - `awk '{print $1}' fichier` : Affiche la première colonne
  - `awk -F':' '{print $1}' fichier` : Avec délimiteur personnalisé

- `wc` : Compte les lignes, mots et caractères
  - `wc -l fichier` : Nombre de lignes
  - `wc -w fichier` : Nombre de mots

- `diff` : Compare deux fichiers
  - `diff fichier1 fichier2` : Affiche les différences

### Utilisation combinée

Toutes ces commandes peuvent être utilisées avec des arguments. Utilisez `man` pour lire la documentation complète.

Ces commandes sont particulièrement puissantes lorsqu'elles sont combinées avec les redirections et les pipes.

> **À retenir** : Maîtrisez au minimum `wc`, `grep`, `find` et `awk`.

### 🚀 Pour aller plus loin

- `grep -o "motif"` : n'affiche que la partie qui correspond, pas toute la ligne
- `grep -E "a|b"` : expressions régulières étendues (OU, `+`, `{n}`…)
- `grep -w cd` : ne cherche que le **mot entier**. Pourquoi `history | grep cd` trouve-t-il aussi les lignes contenant `abcd` ?
- `sort -k 2` : trier selon la 2e colonne ; `sort -nr` : tri numérique inversé
- `tee fichier` : afficher le résultat **et** l'écrire dans un fichier en même temps
  - `ls | tee liste.txt | wc -l`
- `tr` : remplacer ou supprimer des caractères
  - `echo "bonjour" | tr 'a-z' 'A-Z'` : passe en majuscules
  - `tr -d '\r' < fichier_windows > fichier_linux` : supprime les retours chariot Windows
- `xargs` : transformer une liste reçue sur STDIN en arguments d'une commande
  - `find . -name "*.tmp" | xargs rm` : supprimer tous les `.tmp` trouvés
