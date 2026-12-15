CREATE DATABASE yalla_eats;

CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_gerant VARCHAR(100) NOT NULL,
    type_cuisine VARCHAR(100) NOT NULL CHECK (
        type_cuisine IN ('marocaine', 'italienne', 'streetfood', 'healthy', 'dessert')
    ),
    ouvert BOOLEAN NOT NULL DEFAULT TRUE,
    date_inscription DATE NOT NULL DEFAULT CURRENT_DATE
);




CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    categorie VARCHAR(150) NOT NULL CHECK (categorie IN ('tajine', 'couscous', 'pastilla', 'pizza', 'burger', 'salade', 'dessert', 'boisson')),
    prix NUMERIC(6, 2) NOT NULL CHECK (prix > 0),
    temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
    calories INT CHECK (calories >= 0),
    nombre_commandes INT NOT NULL DEFAULT 0 CHECK (nombre_commandes >= 0),
    date_ajout DATE NOT NULL DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL,
    CONSTRAINT fk_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
);