Modélisation de la Base de Données : Restaurants & Plats

Ce projet présente l'évolution de la conception d'une base de données relationnelle gérant des restaurants et leurs plats, en passant d'une relation Un-à-Plusieurs (1:N) à une relation Plusieurs-à-Plusieurs (N:M).

1. Évolution du Modèle (ERD)

Modèle Initial : Relation Un-à-Plusieurs (1:N)

Dans la première version du schéma :

Un restaurant peut proposer plusieurs plats.

Un plat appartient à un seul restaurant (via la clé étrangère restaurant_id directement dans la table plats).

Limite de ce modèle : Si deux restaurants proposent le même plat (ex. Couscous ou Tajine), il faut dupliquer la ligne du plat dans la table plats, ce qui crée de la redondance et complique la maintenance des données.

Second Modèle : Relation Plusieurs-à-Plusieurs (N:M)

Pour permettre à un même plat d'être proposé par plusieurs restaurants tout en évitant la duplication des données, le modèle évolue vers une relation Many-to-Many (N:M).

Schéma Entité-Association (ERD)

(Remplacez ./erd_many_to_many.png par le chemin réel de votre image dans le dépôt).

2. Explication Technique de la Modélisation

Pourquoi ajouter une table intermédiaire (restaurant_plats) ?

Dans un SGBD relationnel (PostgreSQL, MySQL, SQL Server), il est impossible de relier directement deux tables par une relation N:M, car une clé étrangère ne peut stocker qu'une seule valeur atomique par ligne.

Pour résoudre ce problème tout en respectant les formes normales (1NF, 2NF, 3NF), on décompose la relation N:M en deux relations 1:N grâce à une table associative (table pivot) nommée restaurant_plats.

Structure des Tables

restaurants (Entité principale)

id (PK) : Identifiant unique du restaurant.

nom, pseudo_gerant, type_cuisine, ouvert, date_inscription.

plats (Catalogue des plats)

id (PK) : Identifiant unique du plat.

nom, categorie, temps_preparation, calories, nombre_commandes, date_ajout.

Note : La colonne restaurant_id a été supprimée de cette table.

restaurant_plats (Table de liaison / Pivot)

restaurant_id (PK, FK $\rightarrow$ restaurants.id)

plat_id (PK, FK $\rightarrow$ plats.id)

prix : Permet à chaque restaurant de fixer son propre tarif pour un même plat.

date_association : Date d'ajout du plat à la carte du restaurant.

3. Avantages de cette Architecture

Zéro redondance : Chaque plat est enregistré une seule fois dans la table plats.

Flexibilité métier : Deux restaurants peuvent proposer le même plat à des prix différents (prix stocké dans la table de liaison).

Intégrité référentielle : Les contraintes FOREIGN KEY garantissent qu'aucune association ne pointe vers un restaurant ou un plat inexistant, et la clé primaire composite (restaurant_id, plat_id) empêche les doublons sur la carte d'un même restaurant.

Compatibilité BI / Analytics : Cette structure sert directement de Bridge Table (ou table de faits) dans des outils comme Power BI, évitant les ambiguïtés de filtrage et les erreurs de double comptage liées aux relations *:* directes.