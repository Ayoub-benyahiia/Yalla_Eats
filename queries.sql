-- Niveau 1 — Lire

-- [ ] Afficher tous les plats.
SELECT * FROM plats;

-- [ ] Afficher le nom et le prix des plats.
SELECT nom,prix FROM plats;

-- [ ] Afficher les restaurants et leur type de cuisine.
SELECT nom,type_cuisine FROM restaurants;

-- [ ] Afficher les catégories sans doublons.
SELECT DISTINCT categorie FROM plats;


-- Niveau 2 — Filtrer

-- [ ] Afficher les desserts.
SELECT * FROM plats WHERE categorie = 'dessert';

-- [ ] Afficher les plats du restaurant n°2.
SELECT * FROM plats WHERE restaurant_id = 2;
-- [ ] Afficher les plats nécessitant plus de 45 minutes.
SELECT * FROM plats WHERE temps_preparation > 45;
-- [ ] Afficher les plats entre 30 et 80 DH.
SELECT * FROM plats WHERE prix>=30 AND prix<= 80;
-- [ ] Rechercher les plats contenant « poulet » dans leur nom.

SELECT * FROM plats WHERE nom ILIKE '%poulet%';
-- [ ] Afficher les Tajines, Couscous et Pastillas en une requête.
SELECT * FROM plats WHERE categorie LIKE 'tajine' OR categorie LIKE 'couscous' OR categorie LIKE 'Pastillas';

-- [ ] Afficher les restaurants fermés de type healthy.
SELECT * FROM restaurants WHERE ouvert = FALSE AND type_cuisine ='healthy';


-- Niveau 3 — Trier et limiter

-- [ ] Trier les plats du plus récent au plus ancien.
SELECT * FROM plats WHERE date_ajout < CURRENT_DATE;
-- [ ] Afficher le Top 5 des plats les plus commandés.
SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;
-- [ ] Afficher les 3 plats les moins chers.
SELECT * FROM plats ORDER BY prix DESC LIMIT 3;
-- [ ] Trier par catégorie, puis par nom.
SELECT * FROM plats ORDER BY categorie,nom;
-- [ ] Afficher les 10 derniers plats ajoutés.
SELECT * FROM plats WHERE date_ajout < CURRENT_DATE LIMIT 10;


-- Niveau 4 — Calculer

-- [ ] Compter le nombre total de plats.
SELECT COUNT(*) AS total_plats FROM plats;
-- [ ] Calculer le prix moyen avec 2 décimales.
SELECT ROUND(AVG(prix)::numeric,2) FROM plats;
-- [ ] Afficher le prix minimum et maximum.
SELECT MAX(prix) AS max , MIN(prix) AS min FROM plats;
-- [ ] Calculer le nombre total de commandes.
SELECT SUM(prix) AS chifre_df FROM plats;
-- [ ] Calculer le temps total de préparation en heures.
SELECT SUM(temps_preparation) * INTERVAL '1 minute' AS total_time FROM plats;
-- [ ] Compter les plats du restaurant n°1.
SELECT * FROM plats WHERE restaurant_id = 1;


-- Niveau 5 — Regrouper

-- [ ] Compter les plats par catégorie.
SELECT categorie, COUNT(*) AS total_plant FROM plats GROUP BY categorie;
-- [ ] Calculer les commandes par catégorie, de la plus à la moins commandée.
SELECT categorie, SUM(nombre_commandes) AS total_commande_by_ca FROM plats GROUP BY categorie ORDER BY  total_commande_by_ca DESC;
-- [ ] Afficher les catégories contenant au moins 3 plats.
SELECT categorie, COUNT(nom) AS total_plats FROM plats GROUP BY categorie ;
-- [ ] Compter les plats par restaurant.
SELECT restaurant_id,COUNT(nom) AS total_plat_by_restaurant FROM plats GROUP BY restaurant_id;
-- [ ] Afficher les restaurants proposant au moins 5 plats.
SELECT restaurant_id,COUNT(nom) AS total_plat_by_restaurant FROM plats  GROUP BY restaurant_id HAVING COUNT(nom) >= 5;



-- Étape 5 — Bonus : les jointures

Fichier : `bonus_jointures.sql`

-- [ ] Afficher les plats avec le nom et le type de cuisine de leur restaurant.

SELECT p.nom, r.nom, r.type_cuisine
FROM plats p
INNER JOIN restaurants r
ON p.restaurant_id = r.id;

-- [ ] Calculer le prix moyen des plats par restaurant avec son nom.

SELECT ROUND(AVG(p.prix),2) AS prix_moyen, r.nom
FROM plats p
INNER JOIN restaurants r
ON p.restaurant_id = r.id
GROUP BY r.id, r.nom;

-- [ ] Afficher les restaurants sans aucun plat.
SELECT r.nom
FROM restaurants r
LEFT JOIN plats p 
ON r.id = p.restaurant_id
GROUP BY r.nom
HAVING COUNT(p.id) = 0;

-- [ ] Compter les plats par type de cuisine.
SELECT r.type_cuisine,COUNT(p.id)
FROM plats p 
INNER JOIN restaurants r
ON r.id = p.restaurant_id
GROUP BY r.type_cuisine;

-- [ ] Proposer un second ERD où un plat peut être proposé par plusieurs restaurants et expliquer cette modélisation dans le README.