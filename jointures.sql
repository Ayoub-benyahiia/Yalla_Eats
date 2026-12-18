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