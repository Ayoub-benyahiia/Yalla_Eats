

-- Mission 1 (INSERT): Ajouter 1 nouveau plat au restaurant « Riad Atlas Gourmet » (id = 6).
-- Valeurs: nom = 'Couscous Tfaya Royal', categorie = 'couscous', prix = 80.00, temps_preparation = 55, calories = 760, nombre_commandes = 0, date_ajout = '2026-09-10', restaurant_id = 6.
-- Vérifier avec SELECT que le plat a bien été ajouté.
INSERT INTO plats (nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id)
VALUES ('Couscous Royal Atlas', 'couscous', 80.00, 55, 760, 0, '2026-09-10', 6);

-- Mission 2 (UPDATE +1): Vérifier avec SELECT le plat « Pizza Margherita » (id = 7), 
-- augmenter son nombre_commandes de +1, puis vérifier avec SELECT.
SELECT * FROM plats WHERE id = 7;

UPDATE plats
SET nombre_commandes = 65
WHERE id = 7;

SELECT * FROM plats WHERE id = 7;

-- Mission 3 (UPDATE plusieurs colonnes + calcul): Vérifier avec SELECT le plat id = 1, 
-- augmenter prix de +5.00 et réduire temps_preparation de 5 en une seule requête, puis vérifier avec SELECT.
SELECT * FROM plats WHERE id = 1;
UPDATE plats 
SET prix = prix + 05.00,
temps_preparation = temps_preparation - 5
WHERE id = 1;

SELECT * FROM plats WHERE id = 1;

-- Mission 4 (UPDATE groupé): Vérifier avec SELECT tous les plats de catégorie 'boisson',
--  augmenter leur prix de +2.00 en une seule requête, puis vérifier avec SELECT.
SELECT * FROM plats;
SELECT * FROM plats WHERE categorie ='boisson';
UPDATE plats 
SET prix = prix + 02.00
WHERE categorie = 'boisson';

-- Mission 5 (UPDATE NULL et DEFAULT): Vérifier avec SELECT le plat id = 6, 
-- mettre calories à NULL et nombre_commandes à DEFAULT en une seule requête, puis vérifier avec SELECT.
SELECT * FROM plats WHERE id = 6;
UPDATE plats 
SET nombre_commandes = DEFAULT,
calories = NULL
WHERE id = 6 ;
SELECT * FROM plats WHERE id = 6;

-- Mission 6 (DELETE + RETURNING): Vérifier avec SELECT le plat id = 23, 
-- puis le supprimer de plats avec RETURNING (id, nom, prix).

SELECT * FROM plats WHERE id = 23 ;
DELETE FROM plats 
WHERE id = 23
RETURNING id,nom,prix ;



-- Mission 7 (DELETE condition): Vérifier avec SELECT les plats avec nombre_commandes < 20, 
-- les supprimer en une seule requête, puis vérifier avec SELECT.
SELECT * FROM plats WHERE nombre_commandes < 20;

DELETE FROM plats WHERE nombre_commandes < 30 RETURNING id,nom,prix ;


-- Mission 8 (INSERT DEFAULT et NULL): Ajouter 1 plat au restaurant id = 2 (nom = 'Calzone Classico', categorie = 'pizza', prix = 65.00, temps_preparation = 25, calories = NULL, restaurant_id = 2) 
-- en laissant nombre_commandes et date_ajout en DEFAULT, 
-- puis vérifier avec SELECT.

INSERT INTO plats(nom, categorie, prix, temps_preparation,restaurant_id) VALUES('Calzone Classico','pizza',65.00,25,2);
SELECT * FROM plats WHERE categorie = 'pizza';


-- Mission 9 (SELECT filtre, tri, limite): Récupérer nom, categorie, prix des plats avec prix > 50.00, 
-- trier par prix décroissant (DESC), et limiter à 3 résultats.

SELECT nom,categorie,prix FROM plats WHERE prix > 50.00 ORDER BY prix DESC LIMIT 3;

