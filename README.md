# Projet XTI302-CYB

## Présentation

Ce projet a pour objectif le déploiement et la sécurisation d'un serveur Debian dans un environnement virtualisé.

Les principales fonctionnalités mises en œuvre sont :

- gestion des utilisateurs et des groupes ;
- gestion des permissions avec ACL ;
- sécurisation des accès SSH ;
- protection contre les attaques par force brute avec Fail2ban ;
- configuration d'un pare-feu avec nftables ;
- journalisation persistante ;
- sauvegardes automatiques ;
- vérification automatique de la conformité de l'installation.

## Arborescence du projet

.
├── README.md
├── DOSSIER.md
├── comptes.csv
├── installer.sh
├── creer_comptes.sh
├── analyse_logs.sh
├── sauvegarde.sh
├── verifier.sh
└── config

## Prérequis

- Debian 13
- sudo
- acl
- openssh-server
- fail2ban
- nftables
- rsync
- unattended-upgrades
- tree

## Installation

1. Installer les paquets nécessaires :

sudo ./installer.sh

2. Créer les utilisateurs, groupes et répertoires :

sudo ./creer_comptes.sh

3. Vérifier l'installation :

./verifier.sh

## Description des fichiers

comptes.csv

Fichier contenant la description des utilisateurs et des groupes.

creer_comptes.sh

Script permettant la création automatique des utilisateurs, groupes et ressources nécessaires.

analyse_logs.sh

Script d'analyse des journaux SSH.

sauvegarde.sh

Script de sauvegarde des données du serveur.

installer.sh

Script d'installation des dépendances nécessaires au projet.

verifier.sh

Script permettant de vérifier la conformité de l'installation.

config/

Répertoire contenant les fichiers de configuration utilisés :

- SSH
- sudoers
- nftables
- Fail2ban
- journald

## Vérification

Pour contrôler l'état du projet :

./verifier.sh

Le script vérifie notamment :

- la présence des groupes ;
- la présence des répertoires ;
- les ACL ;
- SSH ;
- Fail2ban ;
- nftables ;
- les sauvegardes ;
- la planification cron ;
- les mises à jour automatiques.

## Auteur

Sibyl Rosas Alilovic
Keila Bakouri
