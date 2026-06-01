-- Création de la base de données avec encodage universel UTF-8
CREATE DATABASE IF NOT EXISTS tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Création de l'utilisateur 'tifosi' avec privilèges d'administration sur sa base
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'motdepasse123!';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

-- Sélection de la base pour la création des tables
USE tifosi;



-- Désactivation temporaire des clés étrangères pour exécuter le script sans conflit de dépendance
SET FOREIGN_KEY_CHECKS = 0;

-- Drop des tables existantes pour repartir à neuf lors des tests
DROP TABLE IF EXISTS contient;
DROP TABLE IF EXISTS appartient;
DROP TABLE IF EXISTS achete;
DROP TABLE IF EXISTS comprend;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS boisson;
DROP TABLE IF EXISTS marque;
DROP TABLE IF EXISTS Client;
DROP TABLE IF EXISTS focaccia;
DROP TABLE IF EXISTS ingredient;

-- =========================================================================
-- TABLES PRINCIPALES (Entités fortes)
-- =========================================================================

CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_ingredient)
) ENGINE=InnoDB;

CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_focaccia)
) ENGINE=InnoDB;

CREATE TABLE Client (
    id_client INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    code_postal INT NOT NULL,
    PRIMARY KEY (id_client)
) ENGINE=InnoDB;

CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (id_marque)
) ENGINE=InnoDB;

CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_boisson)
) ENGINE=InnoDB;

CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_menu)
) ENGINE=InnoDB;

-- =========================================================================
-- TABLES D'ASSOCIATION (Liaisons & Relations)
-- =========================================================================

-- Association "comprend" entre ingredient et focaccia (Relation n..n)
CREATE TABLE comprend (
    id_focaccia INT,
    id_ingredient INT,
    quantite INT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_focaccia, id_ingredient),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia) ON DELETE CASCADE,
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Association "est constitué" cachée : Un menu possède obligatoirement 1 focaccia (Relation 1..1 côté menu)
ALTER TABLE menu 
ADD id_focaccia INT NOT NULL,
ADD FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia);

-- Association "appartient" entre boisson et marque (Relation 1..1 côté boisson)
CREATE TABLE appartient (
    id_boisson INT,
    id_marque INT NOT NULL,
    PRIMARY KEY (id_boisson),
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson) ON DELETE CASCADE,
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Association "contient" entre menu et boisson (Relation n..n)
CREATE TABLE contient (
    id_menu INT,
    id_boisson INT,
    PRIMARY KEY (id_menu, id_boisson),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE,
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Association "achete" entre Client et menu (Relation n..n)
CREATE TABLE achete (
    id_client INT,
    id_menu INT,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_client, id_menu, date_achat),
    FOREIGN KEY (id_client) REFERENCES Client(id_client) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Réactivation des clés étrangères
SET FOREIGN_KEY_CHECKS = 1;



