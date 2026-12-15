INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Dar Tajine Fes', 'karim_chef', 'marocaine', TRUE, '2026-01-15');


-- multi rows 
INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription) VALUES
('Napoli Forno', 'marco_pizzaiolo', 'italienne', TRUE, '2026-02-10'),
('Green Bowl Studio', 'salma_fit', 'healthy', FALSE, '2026-04-20');



-- insert with default 

INSERT INTO plats (nom, categorie, prix, temps_preparation, calories, restaurant_id)
VALUES ('Tajine poulet citron olives', 'tajine', 65.00, 50, 620, 1);

-- insert with NULL
INSERT INTO plats (nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id)
VALUES ('The a la menthe maison', 'boisson', 15.00, 5, NULL, 90, '2026-05-01', 1);

-- insert names with apostrophe
INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Sucre d''Or Patisserie', 'nadia_sweet', 'dessert', TRUE, '2026-05-12');

-- resianiliser cet tables 
TRUNCATE TABLE plats, restaurants RESTART IDENTITY CASCADE;

-- insert in restaurant table 
INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription) VALUES
('Dar Tajine Fes', 'karim_chef', 'marocaine', TRUE, '2026-01-15'),
('Napoli Forno', 'marco_pizzaiolo', 'italienne', TRUE, '2026-02-10'),
('Casa Smash Burger', 'yassine_grill', 'streetfood', TRUE, '2026-03-05'),
('Green Bowl Studio', 'salma_fit', 'healthy', FALSE, '2026-04-20'),
('Sucre d Or Patisserie', 'nadia_sweet', 'dessert', TRUE, '2026-05-12'),
('Riad Atlas Gourmet', 'omar_atlas', 'marocaine', TRUE, '2026-06-01');