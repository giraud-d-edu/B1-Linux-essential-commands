# Réponses : J2 Partie 3 (et J3 4B)

Toutes les commandes se lancent depuis la racine du dépôt, sur le fichier `ressources/ssh-log`.

Les résultats attendus sont indiqués pour le formateur.

## Niveau 1

1. Compter le nombre total de lignes
    - Objectif : Utiliser `wc` pour compter les lignes dans le fichier de log.
    - Commande :
        ```bash
        wc -l ressources/ssh-log
        ```
    - Résultat attendu : `2000`

2. Rechercher une date spécifique
    - Objectif : Utiliser `grep` pour trouver toutes les entrées correspondant à un moment précis, par exemple toutes celles de 7h du matin (`"Dec 10 07:"`).
    - Commande :
        ```bash
        grep "Dec 10 07:" ressources/ssh-log
        ```
    - Résultat attendu : 169 lignes (vérifier avec `| wc -l`)

3. Extraire les premières lignes du fichier
    - Objectif : Utiliser `head` pour afficher les 10 premières lignes et observer la structure du fichier de log.
    - Commande :
        ```bash
        head -n 10 ressources/ssh-log
        ```

## Niveau 2

1. Compter les occurrences d'une adresse IP
    - Objectif : Rechercher une adresse IP spécifique (par exemple "183.62.140.253") et utiliser `wc` pour compter le nombre d'occurrences.
    - Commande :
        ```bash
        grep "183.62.140.253" ressources/ssh-log | wc -l
        # ou directement
        grep -c "183.62.140.253" ressources/ssh-log
        ```
    - Résultat attendu : `867`

2. Lister les 5 dernières tentatives de connexion
    - Objectif : Utiliser `tail` pour afficher les 5 dernières lignes du log.
    - Commande :
        ```bash
        tail -n 5 ressources/ssh-log
        ```

3. Extraire les heures des tentatives de connexion
    - Objectif : Utiliser `awk` pour extraire l'heure de chaque tentative de connexion.
    - Commande :
        ```bash
        awk '{print $3}' ressources/ssh-log
        ```

## Niveau 3

1. Comptabiliser les lignes de log par heure
    - Objectif : Utiliser `awk` pour extraire l'heure, puis `sort` et `uniq -c` pour compter les occurrences de chaque heure.
    - Commande :
        ```bash
        awk '{print substr($3,1,2)}' ressources/ssh-log | sort | uniq -c
        ```
    - Résultat attendu : de `06` à `11`, avec un pic à 9h (676 lignes)
    - Note : toutes les lignes datent du `Dec 10`, donc compter « par jour » (`awk '{print $1, $2}'`) ne donne qu'une seule ligne. On peut le faire tester pour le montrer.

2. Lister les adresses IP distinctes avec leurs occurrences
    - Objectif : Utiliser `grep` pour extraire les adresses IP, puis `sort` et `uniq -c` pour lister chaque adresse avec le nombre d'occurrences.
    - Commande :
        ```bash
        grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' ressources/ssh-log | sort | uniq -c
        ```
    - Résultat attendu : 30 adresses distinctes

3. Trouver les lignes avec des erreurs spécifiques
    - Objectif : Utiliser `grep` avec une regex pour trouver les lignes contenant des erreurs comme "Failed password".
    - Commande :
        ```bash
        grep "Failed password" ressources/ssh-log
        ```

4. Comparer les heures de connexion réussie et échouée
    - Objectif : Filtrer les lignes avec "Accepted password" et "Failed password", extraire l'heure, puis trier pour comparaison.
    - Commandes :
        ```bash
        grep "Accepted password" ressources/ssh-log | awk '{print $3}' > success_times.txt
        grep "Failed password" ressources/ssh-log | awk '{print $3}' > fail_times.txt
        wc -l success_times.txt fail_times.txt
        ```
    - Résultat attendu : **1** connexion réussie (à 09:32:20) contre **520** lignes d'échec. Le serveur subit une attaque par force brute.

## 🚀 Niveau 4

1. Top 5 des adresses IP
    ```bash
    grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' ressources/ssh-log | sort | uniq -c | sort -nr | head -5
    ```
    - Résultat attendu : `183.62.140.253` (867), `187.141.143.180` (349), `103.99.0.122` (172)…

2. Top 5 des utilisateurs invalides essayés
    ```bash
    grep "Invalid user" ressources/ssh-log | awk '{print $8}' | sort | uniq -c | sort -nr | head -5
    ```
    - Résultat attendu : `admin` (21), puis `support`, `oracle`, `test`, `user`

3. Nombre de « Failed password » par tranche de 10 minutes
    ```bash
    grep "Failed password" ressources/ssh-log | awk '{print substr($3,1,4) "0"}' | sort | uniq -c
    ```
    - Résultat attendu : des pics à `10:50` (158), `11:00` (146) et `09:10` (123)

4. Adresses IP avec plus de 50 échecs
    ```bash
    grep "Failed password" ressources/ssh-log | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | awk '$1 > 50'
    ```
    - Résultat attendu : `183.62.140.253` (286) et `187.141.143.180` (80)

---

# Réponses : J3 4B (très avancé)

## Exercice 4.1 : Analyse basique

1. Toutes les connexions réussies
    ```bash
    grep "Accepted" ressources/ssh-log
    ```
    - Résultat attendu : 1 seule ligne (utilisateur `fztu` depuis `119.137.62.142`)

2. Nombre de tentatives échouées
    ```bash
    grep -c "Failed password" ressources/ssh-log
    ```
    - Résultat attendu : `520`
    - Pour aller plus loin : certaines lignes indiquent `message repeated 5 times: [ Failed password ...]`. Le vrai nombre d'échecs est donc plus élevé. C'est une bonne question de discussion.

3. Adresses IP uniques
    ```bash
    grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' ressources/ssh-log | sort -u
    ```
    - Résultat attendu : 30 adresses (`| wc -l`)

## Exercice 4.2 : Analyse avancée

1. Rapport des tentatives échouées par heure
    ```bash
    grep "Failed password" ressources/ssh-log | awk '{print substr($3,1,2) "h"}' | sort | uniq -c > rapport_par_heure.txt
    cat rapport_par_heure.txt
    ```

2. L'adresse IP avec le plus de tentatives
    ```bash
    grep "Failed password" ressources/ssh-log | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -nr | head -1
    ```
    - Résultat attendu : `183.62.140.253` (286 échecs)

3. Les tentatives de connexion en root
    ```bash
    grep "Failed password for root" ressources/ssh-log
    ```
    - Résultat attendu : 370 lignes (`| wc -l`)
    - Attention : `grep root` seul remonte aussi les lignes `pam_unix ... user=root` (743 lignes).
