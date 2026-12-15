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


-- Insertion des 22 plats
INSERT INTO plats (nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) VALUES
('Tajine poulet citron olives', 'tajine', 65.00, 50, 620, 42, '2026-01-20', 1),
('Tajine kefta aux oeufs', 'tajine', 55.00, 35, 580, 38, '2026-02-02', 1),
('Couscous royal sept legumes', 'couscous', 85.00, 60, 790, 51, '2026-02-14', 1),
('Couscous poulet tfaya', 'couscous', 75.00, 55, 710, 29, '2026-03-10', 1),
('Pastilla au poulet et amandes', 'pastilla', 95.00, 65, 840, 33, '2026-04-05', 1),
('The a la menthe maison', 'boisson', 15.00, 5, 45, 90, '2026-05-01', 1),
('Pizza Margherita', 'pizza', 50.00, 20, 680, 64, '2026-02-15', 2),
('Pizza Poulet Barbecue', 'pizza', 70.00, 25, 820, 47, '2026-03-18', 2),
('Pizza Quatre Fromages', 'pizza', 78.00, 22, 890, 31, '2026-04-22', 2),
('Tiramisu classique', 'dessert', 35.00, 15, 410, 28, '2026-05-30', 2),
('Classic Cheese Burger', 'burger', 48.00, 15, 650, 73, '2026-03-08', 3),
('Double Smash Burger', 'burger', 68.00, 18, 880, 59, '2026-04-11', 3),
('Crispy Poulet Burger', 'burger', 52.00, 16, 610, 44, '2026-05-19', 3),
('Salade Cesar au poulet', 'salade', 45.00, 12, 390, 21, '2026-06-14', 3),
('Limonade fraiche menthe', 'boisson', 20.00, 5, 80, 67, '2026-07-02', 3),
('Salade Quinoa Avocat', 'salade', 58.00, 15, 340, 19, '2026-04-25', 4),
('Salade Detox Mediterraneenne', 'salade', 42.00, 10, 280, 14, '2026-05-09', 4),
('Smoothie Vert Energie', 'boisson', 28.00, 5, 140, 25, '2026-06-21', 4),
('Fondant au chocolat noir', 'dessert', 38.00, 20, 490, 53, '2026-05-15', 5),
('Cheesecake fruits rouges', 'dessert', 40.00, 15, 460, 41, '2026-06-28', 5),
('Pastilla au lait et fleur d oranger', 'pastilla', 45.00, 30, 520, 27, '2026-07-18', 5),
('Jus d orange presse', 'boisson', 18.00, 5, 95, 82, '2026-08-04', 5);

