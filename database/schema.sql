-- 1. Table des utilisateurs (Authentification & Rôles)
CREATE TABLE utilisateurs (
    id SERIAL PRIMARY KEY,
    matricule VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('ETUDIANT', 'ENSEIGNANT', 'ADMIN')),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Table des fiches étudiants
CREATE TABLE etudiants (
    id SERIAL PRIMARY KEY,
    utilisateur_id INT UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    filiere VARCHAR(100) NOT NULL,
    niveau VARCHAR(50) NOT NULL,
    statut_dossier VARCHAR(20) DEFAULT 'EN_ATTENTE' CHECK (statut_dossier IN ('EN_ATTENTE', 'A_COMPLETER', 'VALIDE', 'ARCHIVE')),
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE
);

-- 3. Table des pièces justificatives (Documents)
CREATE TABLE documents (
    id SERIAL PRIMARY KEY,
    etudiant_id INT NOT NULL,
    type_document VARCHAR(50) NOT NULL,
    chemin_fichier VARCHAR(255) NOT NULL,
    date_upload TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE
);

-- 4. Table des Unités d'Enseignement (UE)
CREATE TABLE ues (
    id SERIAL PRIMARY KEY,
    code_ue VARCHAR(20) UNIQUE NOT NULL,
    intitule VARCHAR(150) NOT NULL,
    domaine VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    volume_horaire INT NOT NULL,
    semestre INT NOT NULL CHECK (semestre IN (1, 2))
);

-- 5. Table des Inscriptions pédagogiques
CREATE TABLE inscriptions (
    id SERIAL PRIMARY KEY,
    etudiant_id INT NOT NULL,
    ue_id INT NOT NULL,
    annee_academique VARCHAR(20) NOT NULL,
    est_selectionnee BOOLEAN NOT NULL DEFAULT TRUE,
    est_validee BOOLEAN DEFAULT FALSE,
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(etudiant_id, ue_id, annee_academique),
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE,
    FOREIGN KEY (ue_id) REFERENCES ues(id) ON DELETE RESTRICT
);

-- 6. Table des Résultats / Évaluations (Notes)
CREATE TABLE resultat (
    id SERIAL PRIMARY KEY,
    inscription_id INT UNIQUE NOT NULL,
    note_cc DECIMAL(4,2) CHECK (note_cc >= 0 AND note_cc <= 20),
    note_examen DECIMAL(4,2) CHECK (note_examen >= 0 AND note_examen <= 20),
    session VARCHAR(20) DEFAULT 'NORMALE' CHECK (session IN ('NORMALE', 'RATTRAPAGE')),
    FOREIGN KEY (inscription_id) REFERENCES inscriptions(id) ON DELETE CASCADE
);
