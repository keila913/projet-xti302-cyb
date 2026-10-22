# DOSSIER TECHNIQUE - PROJET XTI302-CYB

## 1. Tableau de conformité

| Exigence | Ce que nous avons réalisé | Vérification |
|-----------|--------------------------|--------------|
| C1 | Création automatique des utilisateurs et groupes à partir de comptes.csv | verifier.sh |
| C2 | Création des répertoires et configuration des ACL | verifier.sh |
| C3 | Configuration des droits sudo pour admins et support | verifier.sh |
| C4 | Verrouillage du compte root et sécurisation des répertoires personnels | verifier.sh |
| S1 | Interdiction de connexion SSH pour root | verifier.sh |
| S2 | Connexion SSH par mot de passe désactivée | verifier.sh |
| S3 | Accès SSH limité au groupe acces_ssh | verifier.sh |
| S4 | Limitation des tentatives de connexion SSH | verifier.sh |
| S5 | Vérification de la configuration SSH avec sshd -t | verifier.sh |
| J1 | Protection SSH avec Fail2ban | verifier.sh |
| J2 | Pare-feu nftables configuré | verifier.sh |
| J3 | Journalisation persistante activée | verifier.sh |
| J4 | Analyse automatique des journaux SSH | verifier.sh |
| B1 | Sauvegarde des répertoires /srv et /etc | verifier.sh |
| B2 | Planification automatique des sauvegardes avec cron | verifier.sh |
| B3 | Protection du dossier de sauvegarde | verifier.sh |
| B4 | Test de restauration effectué | verifier.sh |
| D1 | Activation des mises à jour automatiques | verifier.sh |
| D2 | Vérification des services réseau ouverts | verifier.sh |
| D3 | Vérification des fichiers SUID et world writable | verifier.sh |

## 2. Choix techniques

### Debian

Nous avons choisi Debian 13 car il s'agit d'une distribution Linux stable, largement utilisée dans les environnements serveurs et bien documentée. Elle correspond parfaitement aux besoins du projet.

### SSH

Le protocole SSH permet l'administration distante du serveur de manière sécurisée. Afin de renforcer la sécurité, nous avons interdit les connexions root, limité les utilisateurs autorisés et désactivé l'authentification par mot de passe.

### ACL

Les ACL nous ont permis de gérer les droits d'accès de façon plus précise que les permissions Linux classiques. Grâce à elles, chaque groupe dispose uniquement des droits nécessaires à son activité.

### Fail2ban

Fail2ban a été mis en place afin de protéger le service SSH contre les attaques par force brute. Après plusieurs tentatives échouées, l'adresse IP de l'attaquant est automatiquement bloquée.

### nftables

Le pare-feu nftables filtre les connexions réseau afin de limiter l'exposition du serveur. Seules les connexions nécessaires sont autorisées.

### Sauvegardes

Les sauvegardes ont été automatisées afin de limiter les conséquences d'une erreur humaine ou d'un incident technique. Nous avons choisi d'utiliser rsync car il permet de conserver les droits et les ACL tout en évitant les copies inutiles.

## 3. Défense contre les attaques

### Attaque par force brute SSH

Une attaque par force brute consiste à essayer un grand nombre de mots de passe jusqu'à trouver le bon.

Pour nous protéger contre ce type d'attaque, nous avons configuré Fail2ban et limité les tentatives de connexion autorisées. Une adresse IP effectuant trop d'échecs est automatiquement bloquée.

### Vol de mot de passe

Si le mot de passe d'un utilisateur est compromis, un attaquant peut tenter d'accéder au serveur.

Pour limiter ce risque, nous avons désactivé l'authentification par mot de passe sur SSH et réservé l'accès à un groupe spécifique d'utilisateurs.

### Utilisateur curieux

Un utilisateur peut essayer d'accéder à des fichiers qui ne lui sont pas destinés.

Les ACL mises en place empêchent ce comportement en limitant précisément les droits accordés à chaque groupe.

### Compte compromis

Si un compte utilisateur est compromis, l'attaquant ne doit pas pouvoir obtenir immédiatement tous les privilèges du système.

La séparation des utilisateurs en groupes et les restrictions sudo permettent de limiter l'impact d'une compromission.

### Suppression accidentelle de données

Une erreur humaine peut entraîner la suppression ou la modification de fichiers importants.

Afin de réduire ce risque, nous avons mis en place des sauvegardes automatiques ainsi qu'une procédure de restauration testée pendant le projet.

### Limites de la solution

Cette configuration améliore la sécurité du serveur mais ne couvre pas tous les risques. Par exemple, elle ne protège pas contre les attaques physiques sur la machine, les vulnérabilités inconnues ou la compromission de l'hyperviseur.

## 4. Procédure de restauration d'une sauvegarde

La restauration a été testée pendant le projet afin de vérifier que les données sauvegardées peuvent être récupérées correctement.

Étape 1 : vérifier la présence des sauvegardes.

Commande :

sudo ls -R /backup

Étape 2 : identifier la version à restaurer.

Exemple :

/backup/2026-10-22

Étape 3 : restaurer le fichier souhaité.

Commande :

sudo cp /backup/2026-10-22/srv/projets/test.txt /srv/projets/

Étape 4 : vérifier la restauration.

Commande :

cat /srv/projets/test.txt

Le test réalisé a confirmé que les données étaient correctement restaurées à partir de la sauvegarde.

## 5. Conclusion

Ce projet nous a permis de mettre en pratique les notions vues dans le module XTI302-CYB. Nous avons configuré et sécurisé un serveur Debian en mettant en place la gestion des utilisateurs, les ACL, les accès SSH, Fail2ban, nftables ainsi qu'un système de sauvegarde automatisé.

Nous avons également développé plusieurs scripts permettant d'automatiser l'installation, la création des comptes, l'analyse des journaux, les sauvegardes et la vérification de conformité du système.

Enfin, les différents tests réalisés ont permis de valider le bon fonctionnement de l'ensemble de la configuration.
