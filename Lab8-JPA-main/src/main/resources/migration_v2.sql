-- Migration v2: ensure schema exists for current entities

CREATE TABLE IF NOT EXISTS utilisateurs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telephone VARCHAR(255),
    departement VARCHAR(255),
    version BIGINT,
    UNIQUE KEY uk_utilisateurs_email (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS salles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    capacite INT NOT NULL,
    description VARCHAR(500),
    batiment VARCHAR(255),
    etage INT,
    numero VARCHAR(255),
    version BIGINT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS equipements (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    description VARCHAR(500),
    reference VARCHAR(255),
    version BIGINT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS reservations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    motif VARCHAR(500),
    statut VARCHAR(50),
    utilisateur_id BIGINT NOT NULL,
    salle_id BIGINT NOT NULL,
    version BIGINT,
    CONSTRAINT fk_reservations_utilisateur
        FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id),
    CONSTRAINT fk_reservations_salle
        FOREIGN KEY (salle_id) REFERENCES salles(id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS salle_equipement (
    salle_id BIGINT NOT NULL,
    equipement_id BIGINT NOT NULL,
    PRIMARY KEY (salle_id, equipement_id),
    CONSTRAINT fk_salle_equipement_salle
        FOREIGN KEY (salle_id) REFERENCES salles(id),
    CONSTRAINT fk_salle_equipement_equipement
        FOREIGN KEY (equipement_id) REFERENCES equipements(id)
) ENGINE=InnoDB;

-- Add new columns for existing schemas (MySQL 8+)
ALTER TABLE utilisateurs ADD COLUMN IF NOT EXISTS telephone VARCHAR(255);
ALTER TABLE utilisateurs ADD COLUMN IF NOT EXISTS departement VARCHAR(255);
ALTER TABLE utilisateurs ADD COLUMN IF NOT EXISTS version BIGINT;

ALTER TABLE salles ADD COLUMN IF NOT EXISTS description VARCHAR(500);
ALTER TABLE salles ADD COLUMN IF NOT EXISTS batiment VARCHAR(255);
ALTER TABLE salles ADD COLUMN IF NOT EXISTS etage INT;
ALTER TABLE salles ADD COLUMN IF NOT EXISTS numero VARCHAR(255);
ALTER TABLE salles ADD COLUMN IF NOT EXISTS version BIGINT;

ALTER TABLE equipements ADD COLUMN IF NOT EXISTS description VARCHAR(500);
ALTER TABLE equipements ADD COLUMN IF NOT EXISTS reference VARCHAR(255);
ALTER TABLE equipements ADD COLUMN IF NOT EXISTS version BIGINT;

ALTER TABLE reservations ADD COLUMN IF NOT EXISTS motif VARCHAR(500);
ALTER TABLE reservations ADD COLUMN IF NOT EXISTS statut VARCHAR(50);
ALTER TABLE reservations ADD COLUMN IF NOT EXISTS version BIGINT;
