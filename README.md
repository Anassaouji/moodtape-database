# 🎵 Moodtape — Music Playlist Database

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Database-orange)
![Git](https://img.shields.io/badge/Git-F05032?logo=git&logoColor=white)

## 📖 Présentation du projet

Moodtape est un projet Back-End de conception et de gestion d'une base de données relationnelle dédiée aux playlists musicales.

Le concept repose sur une expérience musicale basée sur les émotions et les activités de l'utilisateur, à travers cinq moods :

- 📚 Study
- 💪 Gym
- 🌿 Chill
- 🚗 Road Trip
- 🎉 Party

Ce projet est réalisé dans le cadre de la formation en développement web à YouCode.

## 🎯 Objectifs

- Concevoir une base de données relationnelle.
- Modéliser les entités, les relations et les cardinalités.
- Configurer un environnement MySQL avec Docker.
- Garantir l'intégrité et la cohérence des données.
- Manipuler les données à travers des opérations CRUD.
- Exploiter les données avec des requêtes SQL.
- Utiliser les fonctions d'agrégation et les jointures.
- Proposer une architecture de base de données évolutive.

## 🛠️ Technologies utilisées

| Technologie | Utilisation |
|---|---|
| MySQL 8.0 | Système de gestion de base de données |
| SQL | Création, manipulation et interrogation des données |
| Docker | Conteneurisation du serveur MySQL |
| DBdiagram.io | Modélisation des diagrammes ERD |
| Git | Gestion de versions |
| GitHub | Hébergement du code source |
| VS Code | Édition du code |
| Markdown | Documentation technique |

## 📂 Structure du projet

```text
moodtape-database/
├── captures/
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── bonus_jointures.sql
└── README.md
```

| Fichier | Description |
|---|---|
| `schema.sql` | Création des tables, relations et contraintes |
| `seed.sql` | Insertion des données de test |
| `crud.sql` | Opérations de manipulation des données |
| `queries.sql` | Requêtes SQL organisées par niveau |
| `bonus_jointures.sql` | Requêtes utilisant les jointures |
| `captures/` | Captures d'écran et documentation visuelle |
| `README.md` | Documentation du projet |

## 🗄️ Modélisation de la base de données

### ERD V1 — Relation One-to-Many (1:N)

![ERD V1](./captures/erd-v1.png)

La première version de la base de données repose sur deux entités principales : `playlists` et `morceaux`.

#### Table playlists

Cette table permet de stocker les informations relatives aux playlists, notamment leur nom, leur créateur, leur mood, leur visibilité et leur date de création.

#### Table morceaux

Cette table contient les informations relatives aux morceaux : titre, artiste, genre, durée, date de sortie, nombre d'écoutes, date d'ajout et playlist associée.

#### Relation et cardinalités

- Une playlist peut contenir zéro, un ou plusieurs morceaux.
- Un morceau appartient obligatoirement à une seule playlist.
- La clé étrangère `playlist_id` assure la liaison entre les deux tables.

### Contraintes d'intégrité

| Contrainte | Rôle |
|---|---|
| PRIMARY KEY | Identification unique des enregistrements |
| FOREIGN KEY | Intégrité référentielle entre les tables |
| AUTO_INCREMENT | Génération automatique des identifiants |
| NOT NULL | Obligation de renseigner certaines informations |
| DEFAULT | Attribution de valeurs par défaut |
| CHECK | Validation des valeurs |
| ENUM | Limitation des moods autorisés |
| ON DELETE CASCADE | Suppression automatique des morceaux associés à une playlist supprimée |

Les contraintes permettent notamment de garantir une durée strictement positive et un nombre d'écoutes non négatif.

## 🚀 Installation et configuration

### 1. Prérequis

- Docker installé et démarré.
- Git installé.
- Un terminal de commandes.

### 2. Cloner le repository

```bash
git clone https://github.com/Anassaouji/moodtape-database.git

cd moodtape-database
```

### 3. Créer le conteneur MySQL

```bash
docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -d mysql:8.0
```

Le conteneur utilise l'image officielle MySQL 8.0 et expose le port 3306.

Le mot de passe utilisé est destiné uniquement à un environnement local de développement.

### 4. Vérifier le conteneur

```bash
docker ps
```

Si le conteneur existe déjà mais est arrêté :

```bash
docker start moodtape-db
```

### 5. Se connecter à MySQL

```bash
docker exec -it moodtape-db mysql -u root -p
```

### 6. Créer la base de données

```sql
CREATE DATABASE IF NOT EXISTS moodtape;

USE moodtape;

SHOW DATABASES;
```

## ⚙️ Exécution des scripts SQL

Les scripts doivent être exécutés dans l'ordre suivant :

| Ordre | Script | Objectif |
|---|---|---|
| 1 | schema.sql | Créer la structure |
| 2 | seed.sql | Insérer les données |
| 3 | crud.sql | Manipuler les données |
| 4 | queries.sql | Interroger les données |
| 5 | bonus_jointures.sql | Exploiter les relations |

Depuis PowerShell, copier les scripts dans le conteneur :

```powershell
docker cp schema.sql moodtape-db:/schema.sql
docker cp seed.sql moodtape-db:/seed.sql
docker cp crud.sql moodtape-db:/crud.sql
docker cp queries.sql moodtape-db:/queries.sql
docker cp bonus_jointures.sql moodtape-db:/bonus_jointures.sql
```

Se connecter à MySQL :

```bash
docker exec -it moodtape-db mysql -u root -p
```

Puis exécuter les scripts depuis le client MySQL :

```sql
USE moodtape;

SOURCE /schema.sql;
SOURCE /seed.sql;
SOURCE /crud.sql;
SOURCE /queries.sql;
SOURCE /bonus_jointures.sql;
```

### Vérification des tables

```sql
SHOW TABLES;

DESCRIBE playlists;

DESCRIBE morceaux;
```

## 🔄 Opérations CRUD

Le projet permet de manipuler les données musicales à travers les quatre opérations fondamentales :

| Opération | Commande SQL | Description |
|---|---|---|
| Create | INSERT | Ajouter un morceau |
| Read | SELECT | Consulter les données |
| Update | UPDATE | Incrémenter le nombre d'écoutes |
| Delete | DELETE | Retirer un morceau |

Les opérations UPDATE et DELETE doivent être précédées d'une requête SELECT afin de vérifier les enregistrements concernés.

## 📊 Requêtes SQL

Le fichier `queries.sql` est organisé autour de cinq niveaux de difficulté.

### Niveau 1 — Lecture des données

- Consultation du catalogue musical.
- Affichage des titres et des artistes.
- Consultation des playlists et de leurs moods.
- Récupération des genres sans doublon.

**Concepts :** SELECT, DISTINCT.

### Niveau 2 — Filtrage des données

- Filtrage par genre et par artiste.
- Recherche par durée.
- Filtrage par période de sortie.
- Recherche textuelle dans les titres.
- Consultation des playlists privées.

**Concepts :** WHERE, AND, OR, IN, BETWEEN, LIKE.

### Niveau 3 — Tri et limitation

- Classement des morceaux par date.
- Top 5 des morceaux les plus écoutés.
- Identification des morceaux les plus courts.
- Consultation des derniers morceaux ajoutés.

**Concepts :** ORDER BY, ASC, DESC, LIMIT.

### Niveau 4 — Fonctions d'agrégation

- Nombre total de morceaux.
- Durée moyenne des morceaux.
- Durées minimale et maximale.
- Nombre total d'écoutes.
- Durée totale du catalogue.

**Concepts :** COUNT, SUM, AVG, MIN, MAX, ROUND.

### Niveau 5 — Regroupement des données

- Nombre de morceaux par genre.
- Classement des artistes par nombre d'écoutes.
- Identification des genres les plus représentés.
- Nombre de morceaux par playlist.
- Identification des playlists contenant au moins cinq morceaux.

**Concepts :** GROUP BY, HAVING.

## 🔗 Bonus — Jointures SQL

Le fichier `bonus_jointures.sql` permet d'exploiter les relations entre les playlists et les morceaux.

Les objectifs sont les suivants :

- Afficher les morceaux avec le nom et le mood de leur playlist.
- Calculer la durée totale de chaque playlist.
- Identifier les playlists vides.
- Calculer le nombre de morceaux par mood.

**Concepts :** INNER JOIN, LEFT JOIN, ON, GROUP BY et fonctions d'agrégation.

## 🧩 Bonus — Proposition d'un second ERD

### ERD V2 — Relation Many-to-Many (N:N)

![ERD V2](./captures/erd-v2.png)

### Problématique

Dans la première version, un morceau appartient à une seule playlist. Cette limitation peut entraîner une duplication des données lorsqu'un même morceau doit être ajouté à plusieurs playlists.

### Solution proposée

La deuxième version introduit une table associative `playlist_morceaux` afin de transformer la relation One-to-Many en une relation Many-to-Many.

La table associative contient :

- `playlist_id` : clé étrangère vers `playlists`.
- `morceau_id` : clé étrangère vers `morceaux`.
- `date_ajout` : date d'ajout du morceau à la playlist.

Les deux clés étrangères constituent ensemble une clé primaire composée. Cette contrainte empêche l'ajout du même morceau plusieurs fois dans une même playlist.

La relation Many-to-Many est ainsi représentée par deux relations One-to-Many.

### Comparaison des architectures

| Critère | Version 1 | Version 2 |
|---|---|---|
| Nombre de tables | 2 | 3 |
| Relation | One-to-Many | Many-to-Many |
| Morceau dans plusieurs playlists | Non | Oui |
| Table associative | Non | Oui |
| Clé primaire composée | Non | Oui |
| Duplication des morceaux | Possible | Non nécessaire |
| Évolutivité | Limitée | Plus flexible |

### Avantages de la V2

- Réduction de la redondance des données.
- Réutilisation des morceaux dans plusieurs playlists.
- Gestion indépendante des morceaux et des playlists.
- Suppression d'une playlist sans supprimer les morceaux du catalogue.
- Amélioration de la flexibilité du modèle relationnel.

**Note :** la version 2 est uniquement une proposition d'amélioration architecturale. La version 1 reste le modèle implémenté dans les scripts SQL du projet.

## 📸 Captures d'écran

Les captures d'écran relatives à la configuration Docker, à la création de la base de données, à la structure des tables et à l'exécution des requêtes sont disponibles dans le dossier :

[Consulter les captures d'écran](./captures/)

## 🧪 Tests et validation

Les vérifications portent sur :

- Le démarrage du conteneur MySQL.
- La création des tables.
- Le respect des contraintes d'intégrité.
- L'insertion des données.
- Les opérations CRUD.
- Les résultats des requêtes SQL.
- Le fonctionnement de la suppression en cascade.
- L'exécution des scripts dans l'ordre sur une base vide.

## 🎓 Compétences mobilisées

- Modélisation de bases de données relationnelles.
- Administration d'un environnement MySQL avec Docker.
- Manipulation et interrogation des données avec SQL.
- Gestion des contraintes et de l'intégrité référentielle.
- Fonctions d'agrégation et jointures SQL.
- Gestion de versions avec Git et GitHub.
- Documentation technique.

## 📝 Conclusion

Moodtape permet de mettre en pratique les fondamentaux du développement Back-End à travers la conception, la création et l'exploitation d'une base de données relationnelle.

La proposition d'une seconde architecture Many-to-Many illustre également l'importance de l'évolutivité et de la normalisation dans la conception des bases de données.

## 👨‍💻 Auteur

**Anass Aouji**

Développeur Full Stack Web — Apprenant à YouCode.

- GitHub : [Anassaouji](https://github.com/Anassaouji)

---

Projet pédagogique YouCode — Décembre 2026.
