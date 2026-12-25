
Je propose une présentation adaptée à un TP de développement informatique pour les stagiaires TSDI.

# TP – Page de contrôle Delphi / Lazarus

## Présentation du projet

Ce mini-projet pédagogique a pour objectif de mettre en pratique les notions fondamentales de programmation avec **Delphi / Lazarus et Free Pascal**.

Il consiste à développer une interface graphique de contrôle permettant de manipuler différents composants visuels, de gérer les événements et de découvrir les mécanismes de programmation événementielle.

Ce TP s'adresse principalement aux stagiaires en **Technicien Spécialisé en Développement Informatique (TSDI)**.

## Objectifs pédagogiques

À travers ce TP, le stagiaire sera capable de :

- Créer une application graphique avec Lazarus IDE.
- Concevoir une interface utilisateur à l'aide des composants visuels.
- Manipuler les propriétés des composants.
- Programmer les événements associés aux contrôles.
- Exploiter les variables et les structures de contrôle.
- Organiser le code source d'une application.
- Compiler et exécuter une application avec Lazarus.

## Technologies utilisées

| Technologie | Description |
|---|---|
| Lazarus IDE | Environnement de développement |
| Free Pascal | Langage de programmation |
| Object Pascal | Paradigme de programmation |
| LCL | Bibliothèque de composants graphiques |
| Git | Gestion des versions |
| GitHub | Hébergement du projet |

## Structure du projet

```text
TP-PageControle-Delphi-Lazarus/
│
├── README.md
├── .gitignore
│
├── TP-PageControle.lpi
├── TP-PageControle.lpr
│
├── Unit1.pas
├── Unit1.lfm
│
└── ...
```

*La structure exacte dépend des unités et des composants créés dans Lazarus.*

## Ecran Principale  : TabParent : Espace de consultation
 <img width="1027" height="564" alt="image" src="https://github.com/user-attachments/assets/1d6c6850-b376-454c-a8bb-0183ad21d944" />
 Voici une proposition de fichier `README.md` pour votre mini-projet pédagogique **TP-PageControle-Delphi-Lazarus**, à publier sur GitHub.
  
## Description Ecran Principale
Cet espace constitue l'interface principale de l'application. Il affiche la liste des clients sous forme de tableau et permet d'effectuer des recherches, de supprimer des enregistrements et de sélectionner un client pour consulter sa fiche détaillée.

TabChild : Espace de gestion
## Ecran Secondaire  : TabChild : Espace de gestion
<img width="1027" height="564" alt="image" src="https://github.com/user-attachments/assets/0f8ad39a-9a90-4e03-9839-543000091992" />
 
 ## Description Ecran Secondaire
 Cet espace présente un formulaire détaillé permettant de consulter, créer et modifier les informations d'un client. Il intègre également les fonctionnalités de gestion de la   photographie associée au client.

## Communication entre les deux espaces
La navigation entre les deux espaces est assurée par les boutons Suivant et Retour.
Lors du passage de TabParent vers TabChild, les informations de l'enregistrement sélectionné sont transmises au formulaire.
Après validation des opérations, l'utilisateur peut retourner à TabParent pour consulter la liste actualisée des clients.
Cette organisation permet de séparer les opérations de consultation et de gestion tout en proposant une interface utilisateur simple et structurée.

## Installation et exécution

### 1. Prérequis

- Ubuntu ou Windows.
- Lazarus IDE installé.
- Free Pascal Compiler (FPC).

### 2. Récupération du projet

Cloner le dépôt :

```bash
git clone https://github.com/VOTRE-COMPTE/TP-PageControle-Delphi-Lazarus.git
```

Accéder au répertoire :

```bash
cd TP-PageControle-Delphi-Lazarus
```

### 3. Ouverture dans Lazarus

1. Lancer Lazarus IDE.
2. Ouvrir le fichier `.lpi`.
3. Examiner les unités du projet.
4. Compiler avec `Run > Build`.
5. Exécuter avec `Run > Run`.

## Environnement pédagogique

**Formation :** Technicien Spécialisé en Développement Informatique (TSDI)

**Module :** Développement d'applications avec Delphi / Lazarus

**Type de travail :** Travaux pratiques (TP)

**Public cible :** Stagiaires en développement informatique.

## Gestion des versions

Ce projet utilise Git pour assurer le suivi des modifications.

Pour consulter l'historique :

```bash
git log --oneline
```

Pour enregistrer une nouvelle version :

```bash
git add .
git commit -m "Mise à jour du TP"
git push
```

## Auteur

**Formateur Ait Laraik Hassan **
**En Faveur  Des Stagiaires TSDI du IPCPIG – Institut Central d'Informatique et de Gestion**

Formation en développement informatique.

## Licence

Projet pédagogique destiné à l'apprentissage et à la formation en développement informatique.

