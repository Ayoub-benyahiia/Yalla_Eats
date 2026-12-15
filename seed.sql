INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Dar Tajine Fes', 'karim_chef', 'marocaine', TRUE, '2026-01-15');


-- multi rows 
INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription) VALUES
('Napoli Forno', 'marco_pizzaiolo', 'italienne', TRUE, '2026-02-10'),
('Green Bowl Studio', 'salma_fit', 'healthy', FALSE, '2026-04-20');



-- insert with default 

INSERT INTO plats (nom, categorie, prix, temps_preparation, calories, restaurant_id)
VALUES ('Tajine poulet citron olives', 'tajine', 65.00, 50, 620, 1);