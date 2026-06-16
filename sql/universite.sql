-- ============================================================
-- Base de donnees : Gestion d'une Universite
-- Projet 7 - Java Avancee L2 DAWM - ENASTIC
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_universite
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE db_universite;

CREATE TABLE IF NOT EXISTS filiere (
    id_filiere    INT AUTO_INCREMENT PRIMARY KEY,
    nom_filiere   VARCHAR(100) NOT NULL,
    code_filiere  VARCHAR(20)  NOT NULL UNIQUE,
    description   TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS niveau (
    id_niveau    INT AUTO_INCREMENT PRIMARY KEY,
    libelle      VARCHAR(50) NOT NULL,
    annee        INT         NOT NULL
);

CREATE TABLE IF NOT EXISTS utilisateur (
    id_user      INT AUTO_INCREMENT PRIMARY KEY,
    nom          VARCHAR(100) NOT NULL,
    prenom       VARCHAR(100) NOT NULL,
    email        VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role         ENUM('ADMIN','ENSEIGNANT','ETUDIANT') NOT NULL DEFAULT 'ETUDIANT',
    actif        TINYINT(1) DEFAULT 1,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS etudiant (
    id_etudiant      INT AUTO_INCREMENT PRIMARY KEY,
    id_user          INT         NOT NULL,
    matricule        VARCHAR(30) NOT NULL UNIQUE,
    date_naissance   DATE,
    sexe             ENUM('M','F') DEFAULT 'M',
    telephone        VARCHAR(20),
    adresse          TEXT,
    id_filiere       INT         NOT NULL,
    id_niveau        INT         NOT NULL,
    annee_inscription YEAR,
    FOREIGN KEY (id_user)    REFERENCES utilisateur(id_user)  ON DELETE CASCADE,
    FOREIGN KEY (id_filiere) REFERENCES filiere(id_filiere)   ON DELETE RESTRICT,
    FOREIGN KEY (id_niveau)  REFERENCES niveau(id_niveau)     ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS enseignant (
    id_enseignant INT AUTO_INCREMENT PRIMARY KEY,
    id_user       INT         NOT NULL,
    matricule_ens VARCHAR(30) NOT NULL UNIQUE,
    specialite    VARCHAR(150),
    grade         VARCHAR(80),
    telephone     VARCHAR(20),
    FOREIGN KEY (id_user) REFERENCES utilisateur(id_user) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS unite_enseignement (
    id_ue         INT AUTO_INCREMENT PRIMARY KEY,
    code_ue       VARCHAR(20)  NOT NULL UNIQUE,
    nom_ue        VARCHAR(150) NOT NULL,
    credits       INT          DEFAULT 3,
    coefficient   DECIMAL(4,2) DEFAULT 1.00,
    semestre      INT,
    id_filiere    INT NOT NULL,
    id_niveau     INT NOT NULL,
    id_enseignant INT,
    FOREIGN KEY (id_filiere)    REFERENCES filiere(id_filiere)       ON DELETE RESTRICT,
    FOREIGN KEY (id_niveau)     REFERENCES niveau(id_niveau)         ON DELETE RESTRICT,
    FOREIGN KEY (id_enseignant) REFERENCES enseignant(id_enseignant) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS note (
    id_note     INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT            NOT NULL,
    id_ue       INT            NOT NULL,
    note_cc     DECIMAL(5,2)   DEFAULT 0,
    note_exam   DECIMAL(5,2)   DEFAULT 0,
    note_finale DECIMAL(5,2)   DEFAULT 0,
    annee_acad  VARCHAR(9)     NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_note (id_etudiant, id_ue, annee_acad),
    FOREIGN KEY (id_etudiant) REFERENCES etudiant(id_etudiant) ON DELETE CASCADE,
    FOREIGN KEY (id_ue)       REFERENCES unite_enseignement(id_ue) ON DELETE CASCADE
);

-- Trigger pour calculer note_finale automatiquement
DELIMITER //
CREATE TRIGGER before_note_insert
BEFORE INSERT ON note
FOR EACH ROW
BEGIN
    SET NEW.note_finale = (NEW.note_cc * 0.40) + (NEW.note_exam * 0.60);
END//

CREATE TRIGGER before_note_update
BEFORE UPDATE ON note
FOR EACH ROW
BEGIN
    SET NEW.note_finale = (NEW.note_cc * 0.40) + (NEW.note_exam * 0.60);
END//
DELIMITER ;

-- ============================================================
-- DONNEES DE TEST
-- ============================================================

INSERT INTO niveau (libelle, annee) VALUES
('L1', 1), ('L2', 2), ('L3', 3), ('M1', 4), ('M2', 5);

INSERT INTO filiere (nom_filiere, code_filiere, description) VALUES
('Developpement et Administration Web et Mobile', 'DAWM', 'Formation en developpement web et mobile'),
('Informatique de Gestion', 'IG', 'Gestion et systemes d information'),
('Reseaux et Telecommunications', 'RT', 'Infrastructure reseau et telecom'),
('Genie Logiciel', 'GL', 'Conception et developpement logiciel');

INSERT INTO utilisateur (nom, prenom, email, mot_de_passe, role) VALUES
('Admin', 'Systeme', 'admin@universite.td', MD5('admin123'), 'ADMIN');

INSERT INTO utilisateur (nom, prenom, email, mot_de_passe, role) VALUES
('Hassaballah', 'Brahim Issa', 'b.hassaballah@universite.td', MD5('enseignant123'), 'ENSEIGNANT'),
('Mahamat', 'Ali', 'a.mahamat@universite.td', MD5('enseignant123'), 'ENSEIGNANT'),
('Ibrahim', 'Fatima', 'f.ibrahim@universite.td', MD5('enseignant123'), 'ENSEIGNANT');

INSERT INTO enseignant (id_user, matricule_ens, specialite, grade, telephone) VALUES
(2, 'ENS-001', 'Java, Web, Bases de donnees', 'Maitre de Conferences', '66000001'),
(3, 'ENS-002', 'Reseaux, Systemes', 'Charge de Cours', '66000002'),
(4, 'ENS-003', 'Mathematiques, Algorithmique', 'Professeur', '66000003');

INSERT INTO utilisateur (nom, prenom, email, mot_de_passe, role) VALUES
('Moussa', 'Oumar', 'o.moussa@etudiant.td', MD5('etudiant123'), 'ETUDIANT'),
('Adoum', 'Fatche', 'f.adoum@etudiant.td', MD5('etudiant123'), 'ETUDIANT'),
('Ngaradoum', 'Hind', 'h.ngaradoum@etudiant.td', MD5('etudiant123'), 'ETUDIANT'),
('Tidjani', 'Mabrouk', 'm.tidjani@etudiant.td', MD5('etudiant123'), 'ETUDIANT'),
('Kaltouma', 'Abakar', 'a.kaltouma@etudiant.td', MD5('etudiant123'), 'ETUDIANT');

INSERT INTO etudiant (id_user, matricule, date_naissance, sexe, telephone, id_filiere, id_niveau, annee_inscription) VALUES
(5, 'ETU-2024-001', '2003-03-15', 'M', '66100001', 1, 2, 2024),
(6, 'ETU-2024-002', '2002-07-22', 'M', '66100002', 1, 2, 2024),
(7, 'ETU-2024-003', '2003-01-10', 'F', '66100003', 1, 2, 2024),
(8, 'ETU-2024-004', '2001-11-05', 'M', '66100004', 2, 3, 2023),
(9, 'ETU-2024-005', '2002-09-18', 'F', '66100005', 2, 3, 2023);

INSERT INTO unite_enseignement (code_ue, nom_ue, credits, coefficient, semestre, id_filiere, id_niveau, id_enseignant) VALUES
('DAWM-L2-WEB', 'Java Avancee - Interfaces Web', 4, 2.00, 1, 1, 2, 1),
('DAWM-L2-BDD', 'Bases de Donnees Avancees', 3, 1.50, 1, 1, 2, 1),
('DAWM-L2-NET', 'Reseaux Informatiques', 3, 1.00, 1, 1, 2, 2),
('DAWM-L2-ANA', 'Analyse et Conception', 3, 1.50, 2, 1, 2, 3),
('IG-L3-SI',   'Systemes d Information', 4, 2.00, 1, 2, 3, 1);

INSERT INTO note (id_etudiant, id_ue, note_cc, note_exam, annee_acad) VALUES
(1, 1, 14.00, 16.00, '2024-2025'),
(1, 2, 12.50, 13.00, '2024-2025'),
(1, 3, 11.00, 10.50, '2024-2025'),
(2, 1, 15.00, 17.00, '2024-2025'),
(2, 2, 10.00, 09.50, '2024-2025'),
(3, 1, 08.00, 11.00, '2024-2025'),
(3, 2, 13.00, 14.00, '2024-2025'),
(4, 5, 16.00, 18.00, '2024-2025'),
(5, 5, 12.00, 13.50, '2024-2025');
