# DOSSIER TECHNIQUE - PROJET XTI302-CYB

## 1. Tableau de conformité

+-----------+--------------------------------------------------+------------------+
| Exigence  | Réalisation                                     | Vérification     |
+-----------+--------------------------------------------------+------------------+
| C1        | Création automatique des comptes                | verifier.sh      |
| C2        | Mise en place des ACL                           | verifier.sh      |
| C3        | Configuration sudo                              | verifier.sh      |
| C4        | Verrouillage du compte root                     | verifier.sh      |
| S1        | Interdiction SSH pour root                      | verifier.sh      |
| S2        | Désactivation des mots de passe SSH             | verifier.sh      |
| S3        | Restriction SSH au groupe acces_ssh             | verifier.sh      |
| S4        | Limitation des tentatives SSH                   | verifier.sh      |
| S5        | Validation de la configuration SSH              | verifier.sh      |
| J1        | Protection Fail2ban                             | verifier.sh      |
| J2        | Pare-feu nftables                               | verifier.sh      |
| J3        | Journalisation persistante                      | verifier.sh      |
| J4        | Analyse des journaux SSH                        | verifier.sh      |
| B1        | Sauvegarde automatisée                          | verifier.sh      |
| B2        | Planification avec cron                         | verifier.sh      |
| B3        | Protection du répertoire de sauvegarde          | verifier.sh      |
| B4        | Procédure de restauration testée                | verifier.sh      |
| D1        | Mises à jour automatiques                       | verifier.sh      |
| D2        | Vérification des services réseau                | verifier.sh      |
| D3        | Vérification SUID et world-writable             | verifier.sh      |
+-----------+--------------------------------------------------+------------------+

## 2. Choix techniques

### 2.1 Utilisation de Debian

Le système Debian a été choisi car il s'agit d'une distribution Linux reconnue pour sa stabilité et sa fiabilité. Elle est couramment utilisée dans les environnements serveurs professionnels et bénéficie d'un suivi de sécurité régulier. Son fonctionnement sobre en ressources en fait également un bon choix pour une machine virtuelle.

### 2.2 Utilisation du protocole SSH

SSH permet d'administrer un serveur à distance de manière sécurisée grâce au chiffrement des communications. Afin de renforcer sa sécurité, plusieurs mesures ont été appliquées dans le cadre du projet :

- interdiction de connexion du compte root ;
- désactivation de l'authentification par mot de passe ;
- limitation de l'accès au groupe acces_ssh ;
- réduction du nombre de tentatives de connexion autorisées.

Ces mesures permettent de réduire fortement les risques de compromission du serveur.

### 2.3 Utilisation des ACL

Les ACL ont été mises en place afin de gérer les droits d'accès de façon plus précise que les permissions Linux classiques. Grâce aux ACL, plusieurs groupes peuvent disposer de permissions différentes sur un même dossier.

Dans le projet :

- le groupe dev dispose des droits complets ;
- le groupe design dispose d'un accès en lecture ;
- les autres groupes ne disposent pas d'accès aux ressources protégées.

Cette approche répond aux besoins d'une organisation où plusieurs équipes utilisent les mêmes ressources.

### 2.4 Utilisation de Fail2ban

Fail2ban est un outil chargé de surveiller les journaux système afin de détecter les tentatives de connexion répétées et infructueuses. Lorsqu'un seuil défini est dépassé, l'adresse IP de l'attaquant est automatiquement bloquée pendant une durée déterminée.

Cette solution constitue une protection efficace contre les attaques automatisées de type force brute visant le service SSH.

### 2.5 Utilisation de nftables

nftables remplit le rôle de pare-feu sur le serveur. Son objectif est de filtrer les communications réseau afin de limiter l'exposition du système.

La configuration retenue permet :

- l'autorisation des communications nécessaires ;
- le maintien des connexions déjà établies ;
- la réduction de la surface d'attaque du serveur.

Cette mesure constitue une protection complémentaire aux autres mécanismes de sécurité.

### 2.6 Sauvegardes

La sauvegarde des données est indispensable afin de garantir la continuité de service et la récupération des informations importantes en cas d'incident.

Le script sauvegarde.sh permet de réaliser automatiquement une copie des données importantes du serveur. Les sauvegardes sont stockées dans un répertoire dédié et leur exécution est automatisée grâce à cron.

Cette solution permet de limiter les conséquences d'une erreur humaine ou d'une corruption de données.

## 3. Défense contre les menaces

### 3.1 Attaque par force brute SSH

Une attaque par force brute consiste à essayer automatiquement un très grand nombre de mots de passe afin d'obtenir un accès au serveur.

Pour limiter ce risque :

- le nombre de tentatives de connexion a été limité ;
- Fail2ban surveille les échecs d'authentification ;
- les adresses IP suspectes sont temporairement bloquées.

Ces mécanismes ralentissent fortement les attaques automatisées.

### 3.2 Vol de mot de passe

Le vol de mot de passe représente une menace importante pour les systèmes informatiques.

Afin de réduire les risques :

- le compte root ne peut pas se connecter à distance ;
- l'accès SSH est restreint ;
- seuls certains utilisateurs sont autorisés à utiliser les services d'administration.

La compromission d'un compte utilisateur n'entraîne donc pas automatiquement la compromission complète du serveur.

### 3.3 Utilisateur curieux

Dans une organisation, certains utilisateurs peuvent essayer d'accéder à des données qui ne les concernent pas.

Les ACL mises en place permettent de limiter les accès aux seules ressources nécessaires pour chaque groupe d'utilisateurs. Les répertoires personnels ont également été sécurisés afin d'empêcher leur consultation par d'autres utilisateurs.

### 3.4 Compte compromis

Lorsqu'un compte utilisateur est compromis, l'objectif est d'empêcher l'attaquant d'étendre facilement ses privilèges.

Pour cela :

- les utilisateurs sont répartis dans différents groupes ;
- les privilèges administrateur sont limités ;
- le compte support ne dispose que des autorisations strictement nécessaires.

Cette séparation des responsabilités permet de limiter les conséquences d'une compromission.

### 3.5 Suppression accidentelle de données

Une erreur humaine peut conduire à la suppression involontaire d'informations importantes.

Afin de répondre à ce risque :

- des sauvegardes régulières sont réalisées ;
- une procédure de restauration a été testée ;
- un fichier de test a été restauré avec succès afin de valider la méthode.

### 3.6 Limites de la solution

Malgré les protections mises en place, certaines menaces restent hors du périmètre du projet :

- attaques physiques sur la machine ;
- compromission de l'hyperviseur ;
- vulnérabilités non encore connues ;
- destruction ou chiffrement des sauvegardes ;
- erreurs de configuration futures.

La sécurité mise en place améliore significativement la protection du serveur, mais ne permet pas d'éliminer totalement tous les risques.

## 4. Procédure de restauration d'une sauvegarde

La restauration des données constitue une étape essentielle du projet. Elle permet de vérifier que les sauvegardes réalisées sont exploitables et que les informations peuvent être récupérées correctement en cas de problème.

### Étape 1 : Vérification des sauvegardes

Lister les sauvegardes disponibles :

ls -R /backup

Cette étape permet d'identifier les différentes versions disponibles.

### Étape 2 : Sélection de la sauvegarde

Choisir le répertoire correspondant à la date souhaitée.

Exemple :

/backup/2026-10-22

### Étape 3 : Restauration du fichier

Restaurer le fichier :

sudo cp /backup/2026-10-22/srv/projets/test.txt /srv/projets/

### Étape 4 : Vérification

Contrôler le contenu du fichier restauré :

cat /srv/projets/test.txt

Le contenu attendu est :

test sauvegarde

Le test réalisé durant le projet a permis de confirmer que la stratégie de sauvegarde fonctionne correctement et permet la récupération des données.

## 5. Conclusion

Ce projet a permis de mettre en œuvre l'ensemble des étapes nécessaires à l'administration et à la sécurisation d'un serveur Debian. Les utilisateurs et groupes ont été créés, les permissions ont été configurées à l'aide des ACL, les accès distants ont été sécurisés grâce à SSH, et plusieurs mécanismes de protection tels que Fail2ban et nftables ont été déployés.

La journalisation persistante, les mises à jour automatiques ainsi que les sauvegardes planifiées contribuent également à améliorer la sécurité et la maintenabilité du système. Enfin, les différents scripts développés permettent d'automatiser l'installation, la création des comptes, les sauvegardes, l'analyse des journaux et les vérifications de conformité.

L'ensemble des fonctionnalités a été testé et validé au cours du projet.
