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