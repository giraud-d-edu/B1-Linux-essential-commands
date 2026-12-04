# Exercices J3 - Linux avancé

## 0. Échauffement (10 min, sans aide !)

Un mois s'est écoulé depuis la J2 : que vous reste-t-il ? Essayez **sans** regarder le cours, puis vérifiez.

1. Créez en **une seule commande** l'arborescence `~/CESI/J3/echauffement/a/b/c`
2. Créez le fichier `~/CESI/J3/echauffement/notes.txt` contenant `Bonjour J3` (sans éditeur)
3. Rendez ce fichier lisible et modifiable par vous uniquement, puis vérifiez ses droits
4. Ajoutez la liste des fichiers de `/etc` à la fin de `notes.txt`
5. Combien de lignes contient maintenant `notes.txt` ?

## 1. SSH et Connexion au Serveur

### Exercice 1.1 : Génération et Configuration SSH
1. Générez une paire de clés SSH avec votre email
2. Affichez votre clé publique
3. Envoyez la clé publique au formateur
4. Connectez-vous au serveur avec : `ssh <votre-prénom>@68.183.221.218` (exemple `ssh damien@68.183.221.218`)
5. Faire un `git clone https://github.com/giraud-d-edu/B1-Linux-essential-commands.git` dans votre répertoire

### Exercice 1.2 : Éditer sur le serveur avec vim

1. Ouvrez un nouveau fichier : `vim ~/presentation.txt`
2. Passez en mode insertion, écrivez votre prénom et une phrase sur vous
3. Enregistrez et quittez
4. Vérifiez le contenu avec `cat`
5. Rouvrez le fichier, supprimez la 2e ligne avec `dd`, puis quittez **sans** enregistrer. Vérifiez que le fichier n'a pas changé.

## 2. Gestion des Droits

### Exercice 2.1 : Utilisateurs et Groupes (en binôme)

**Organisation** : Travaillez en binôme sur le serveur

1. Créez un groupe (choisissez un nom pour votre binôme)
   ```bash
   sudo addgroup nom_binome
   ```

2. Ajoutez **les deux membres** du binôme au groupe (le créateur du groupe n'en fait pas partie automatiquement)
   ```bash
   sudo usermod -a -G nom_binome $USER
   sudo usermod -a -G nom_binome votre_partenaire
   ```

3. **Déconnectez-vous et reconnectez-vous** (tous les deux), puis vérifiez avec `id` que le groupe apparaît
   > Les groupes d'un utilisateur sont lus à la connexion : sans reconnexion, le nouveau groupe n'est pas pris en compte.

4. Créez un dossier partagé dans `/srv`
   ```bash
   sudo mkdir /srv/nom_binome
   ```
   > Pourquoi pas dans `~` ? Votre répertoire personnel est souvent en `750` (ou `700`) : votre partenaire n'a pas le droit `x` pour le **traverser**, il ne pourra donc pas atteindre le dossier partagé, même s'il est en `770`. Vérifiez avec `ls -ld ~`.

5. Donnez les droits au groupe sur ce dossier
   ```bash
   sudo chgrp nom_binome /srv/nom_binome
   sudo chmod 770 /srv/nom_binome
   ```

6. Vérifiez que votre partenaire peut écrire dans ce dossier

🚀 **Pour aller plus loin** : créez chacun un fichier dans le dossier, puis regardez `ls -l`. À quel groupe appartiennent les fichiers ? Corrigez ça avec le bit setgid (`chmod 2770`, voir le cours, Partie 2).

### Exercice 2.2 : Permissions

1. Créez trois fichiers : `secret.txt`, `groupe.txt`, `public.txt` dans `/srv/nom_binome`, puis attribuez `groupe.txt` au groupe du binôme (`chgrp nom_binome groupe.txt`)

2. Configurez les droits pour que :
   - `secret.txt` soit lisible uniquement par vous (permissions : 600)
   - `groupe.txt` soit modifiable par le groupe (permissions : 660)
   - `public.txt` soit lisible par tous mais modifiable que par vous (permissions : 644)

3. Vérifiez avec `ls -l` que les permissions sont correctes
4. Demandez à votre partenaire d'essayer de lire puis de modifier chacun des trois fichiers : le résultat est-il celui attendu ?

## 3. Redirections

### Exercice 3.1 : Manipulations Basiques
1. Créez un fichier hello.txt contenant "Hello World"
2. Ajoutez une nouvelle ligne sans écraser le contenu
3. Redirigez la sortie de 'ls -la' vers un fichier
4. Comptez le nombre de fichiers dans votre dossier

### Exercice 3.2 : Pipes
1. Trouvez tous les processus sshd
2. Comptez combien de fois vous avez utilisé la commande cd
3. Listez uniquement les fichiers .txt de votre dossier

## 4A. Recherche dans les Fichiers - Simple

Réessayer les exercices dans `J2-exercise.md` > Partie 3
Regarder dans `J2-exercice-P3-reponses.md` pour les solutions

## 4B. Recherche dans les Fichiers - Très avancé (optionnel)

Utilisez le fichier de log fourni dans `ressources/ssh-log`

### Exercice 4.1 : Analyse Basique
1. Trouvez toutes les connexions réussies
2. Comptez le nombre de tentatives échouées
3. Listez les adresses IP uniques

### Exercice 4.2 : Analyse Avancée
1. Créez un rapport des connexions par heure
2. Identifiez l'adresse IP avec le plus de tentatives
3. Trouvez les tentatives de connexion root

## 5. Scripting

### Projet A : Jeu du Nombre Mystérieux

**Objectif** : Créez un script de jeu de devinette

**Fonctionnalités** :
1. Génère un nombre aléatoire entre 1 et 100
2. Demande à l'utilisateur de deviner
3. Indique si c'est plus grand ou plus petit
4. Compte le nombre d'essais
5. Affiche un message de victoire avec le score

**Structure de base** :
```bash
#!/bin/bash

# Générer un nombre aléatoire
nombre=$((RANDOM % 100 + 1))
essais=0
trouve=false

echo "=== Jeu du Nombre Mystérieux ==="
echo "Devinez le nombre entre 1 et 100"

while [ "$trouve" = false ]; do
    read -p "Votre proposition : " reponse
    essais=$((essais + 1))

    if [ $reponse -eq $nombre ]; then
        trouve=true
        echo "Bravo ! Trouvé en $essais essais !"
    elif [ $reponse -lt $nombre ]; then
        echo "C'est plus grand !"
    else
        echo "C'est plus petit !"
    fi
done
```

**🚀 Pour aller plus loin** :
1. Tapez `abc` comme proposition : que se passe-t-il ? Validez la saisie avant de comparer (indice : `[[ "$reponse" =~ ^[0-9]+$ ]]`)
2. Limitez le nombre d'essais (ex : 7) et affichez « Perdu ! Le nombre était ... »
3. Proposez des niveaux de difficulté (1-10, 1-100, 1-1000) avec un `case`
4. Sauvegardez le meilleur score dans un fichier `~/.meilleur_score` et affichez-le au démarrage

### Projet B : Surveillance de Répertoire

**Objectif** : Créez un script de monitoring de fichiers

**Fonctionnalités** :
1. Surveille un répertoire donné (passé en argument)
2. Détecte les nouveaux fichiers
3. Log les changements dans un fichier
4. Peut être arrêté proprement avec CTRL+C
5. Affiche des statistiques à la fin

**Structure de base** :
```bash
#!/bin/bash

# Vérifier les arguments
if [ $# -eq 0 ]; then
    echo "Usage: $0 <répertoire>"
    exit 1
fi

repertoire="$1"
log_file="surveillance.log"
compteur=0

# Vérifier que le répertoire existe
if [ ! -d "$repertoire" ]; then
    echo "Erreur: Le répertoire '$repertoire' n'existe pas"
    exit 1
fi

# Fonction de nettoyage appelée lors de CTRL+C
cleanup() {
    echo ""
    echo "=== Statistiques ==="
    echo "Changements détectés : $compteur"
    echo "Log sauvegardé dans : $log_file"
    exit 0
}

# Intercepter CTRL+C
trap cleanup SIGINT

echo "Surveillance de $repertoire (CTRL+C pour arrêter)"

# État initial
ls "$repertoire" > /tmp/etat_precedent.txt

while true; do
    sleep 5
    ls "$repertoire" > /tmp/etat_actuel.txt

    # Détecter les changements
    if ! diff /tmp/etat_precedent.txt /tmp/etat_actuel.txt > /dev/null; then
        timestamp=$(date "+%Y-%m-%d %H:%M:%S")
        echo "[$timestamp] Changement détecté" | tee -a "$log_file"
        compteur=$((compteur + 1))
        mv /tmp/etat_actuel.txt /tmp/etat_precedent.txt
    fi
done
```

**🚀 Pour aller plus loin** :
1. Affichez **quels** fichiers ont été ajoutés ou supprimés (indice : `comm -13` et `comm -23` sur deux listes triées, voir `man comm`)
2. Rendez l'intervalle de surveillance configurable avec un 2e argument (`$2`, 5 secondes par défaut)
3. Passez votre script dans `shellcheck` et corrigez les avertissements

### Projet C : Créez votre propre projet !

**Si vous avez terminé les deux premiers projets**, créez votre propre script créatif.

**Quelques idées** :
- Un gestionnaire de tâches en CLI
- Un analyseur de fichiers système
- Un générateur de rapports automatique
- Un mini-shell interactif
- Un jeu d'aventure textuel
- Votre idée originale !

## 6. Défi final : Stress Test du Serveur

**Horaire** : À 16h uniquement !

**Objectif** : Tester collectivement la résilience du serveur

### Règles importantes
⚠️ **NE PAS COMMENCER AVANT 16H**
⚠️ **NE PAS toucher aux données des autres utilisateurs**
⚠️ **C'est un exercice contrôlé, pas une vraie attaque**

> Avant 16h, relisez la **Partie 6 du cours (processus)** : vous devez savoir retrouver et arrêter vos propres processus (`ps -u $USER`, `kill`, `pkill`).

### Idées de tests de charge (à 16h)
- Créer des processus qui consomment beaucoup de CPU
- Remplir l'espace disque (dans votre home uniquement !)
- Créer des milliers de fichiers
- Lancer des boucles infinies
- Utiliser `fork bomb` de manière contrôlée

### Après l'exercice
On analysera ensemble :
- Quelles protections du système ont fonctionné ?
- Qu'est-ce qui a causé le plus de problèmes ?
- Comment un administrateur système peut-il se protéger ?

**C'est un exercice pédagogique** pour comprendre :
- Les limites du système
- L'importance de la sécurité
- Le rôle d'un administrateur système

---

**Bonne chance et amusez-vous bien !** 🚀
