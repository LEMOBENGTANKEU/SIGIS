-- Comptes de démonstration utilisés par le frontend.
INSERT INTO utilisateurs (matricule, email, mot_de_passe_hash, role) VALUES
('ADM-001', 'admin@demo.sigis.test', 'test-only-hash', 'ADMIN'),
('ENS-001', 'enseignant@demo.sigis.test', 'test-only-hash', 'ENSEIGNANT'),
('SIG-2024-0182', 'ange.djoukouo@demo.sigis.test', 'test-only-hash', 'ETUDIANT'),
('SIG-2024-0217', 'lemobeng.tankeu@demo.sigis.test', 'test-only-hash', 'ETUDIANT'),
('SIG-2024-0241', 'david.sime@demo.sigis.test', 'test-only-hash', 'ETUDIANT'),
('SIG-2024-0268', 'xaviera.kembeu@demo.sigis.test', 'test-only-hash', 'ETUDIANT'),
('SIG-2024-0293', 'marie.eteme@demo.sigis.test', 'test-only-hash', 'ETUDIANT');

INSERT INTO etudiants (utilisateur_id, nom, prenom, filiere, niveau, statut_dossier)
SELECT u.id, e.nom, e.prenom, e.filiere, e.niveau, e.statut_dossier
FROM (VALUES
    ('SIG-2024-0182', 'Djoukouo', 'Ange', 'Informatique', 'L2', 'VALIDE'),
    ('SIG-2024-0217', 'Tankeu', 'Lemobeng', 'Mathématiques', 'L2', 'EN_ATTENTE'),
    ('SIG-2024-0241', 'Sime', 'David', 'Informatique', 'L1', 'VALIDE'),
    ('SIG-2024-0268', 'Kembeu', 'Xaviera', 'Informatique', 'L3', 'A_COMPLETER'),
    ('SIG-2024-0293', 'Eteme', 'Marie', 'Mathématiques', 'L2', 'VALIDE')
) AS e(matricule, nom, prenom, filiere, niveau, statut_dossier)
JOIN utilisateurs u ON u.matricule = e.matricule;

-- Trois pièces reçues pour chaque étudiant, sauf Lemobeng (à compléter).
INSERT INTO documents (etudiant_id, type_document, chemin_fichier)
SELECT e.id, d.type_document, d.chemin_fichier
FROM (VALUES
    ('SIG-2024-0182', 'CARTE_ETUDIANT', 'demo/SIG-2024-0182/carte-etudiant.pdf'),
    ('SIG-2024-0182', 'ACTE_NAISSANCE', 'demo/SIG-2024-0182/acte-naissance.pdf'),
    ('SIG-2024-0182', 'RELEVE_NOTES', 'demo/SIG-2024-0182/releve-notes.pdf'),
    ('SIG-2024-0241', 'CARTE_ETUDIANT', 'demo/SIG-2024-0241/carte-etudiant.pdf'),
    ('SIG-2024-0241', 'ACTE_NAISSANCE', 'demo/SIG-2024-0241/acte-naissance.pdf'),
    ('SIG-2024-0241', 'RELEVE_NOTES', 'demo/SIG-2024-0241/releve-notes.pdf'),
    ('SIG-2024-0268', 'CARTE_ETUDIANT', 'demo/SIG-2024-0268/carte-etudiant.pdf'),
    ('SIG-2024-0268', 'ACTE_NAISSANCE', 'demo/SIG-2024-0268/acte-naissance.pdf'),
    ('SIG-2024-0268', 'RELEVE_NOTES', 'demo/SIG-2024-0268/releve-notes.pdf'),
    ('SIG-2024-0293', 'CARTE_ETUDIANT', 'demo/SIG-2024-0293/carte-etudiant.pdf'),
    ('SIG-2024-0293', 'ACTE_NAISSANCE', 'demo/SIG-2024-0293/acte-naissance.pdf'),
    ('SIG-2024-0293', 'RELEVE_NOTES', 'demo/SIG-2024-0293/releve-notes.pdf')
) AS d(matricule, type_document, chemin_fichier)
JOIN utilisateurs u ON u.matricule = d.matricule
JOIN etudiants e ON e.utilisateur_id = u.id;

INSERT INTO ues (code_ue, intitule, domaine, credits, volume_horaire, semestre) VALUES
('INF 201', 'Algorithmique avancée', 'Informatique', 6, 48, 1),
('INF 203', 'Bases de données', 'Informatique', 5, 42, 1),
('MAT 205', 'Algèbre linéaire', 'Mathématiques', 5, 36, 1),
('INF 207', 'Développement web', 'Informatique', 5, 54, 1),
('MAT 209', 'Probabilités & statistiques', 'Mathématiques', 4, 36, 1),
('INF 211', 'Architecture des ordinateurs', 'Informatique', 5, 42, 1),
('INF 213', 'Cybersécurité fondamentale', 'Informatique', 4, 42, 1);

WITH demo_inscriptions(code_ue, est_selectionnee) AS (
    VALUES ('INF 201', TRUE), ('INF 203', TRUE), ('MAT 205', TRUE),
           ('INF 207', TRUE), ('MAT 209', TRUE), ('INF 211', TRUE),
           ('INF 213', FALSE)
)
INSERT INTO inscriptions (etudiant_id, ue_id, annee_academique, est_selectionnee, est_validee)
SELECT e.id, u.id, '2024-2025', d.est_selectionnee, TRUE
FROM demo_inscriptions d
JOIN ues u ON u.code_ue = d.code_ue
JOIN utilisateurs utilisateur ON utilisateur.matricule = 'SIG-2024-0182'
JOIN etudiants e ON e.utilisateur_id = utilisateur.id;

WITH demo_resultats(code_ue, note_cc, note_examen) AS (
    VALUES
        ('INF 201', 14.00, 16.00),
        ('INF 203', 15.00, 13.00),
        ('MAT 205', 11.00, 12.00),
        ('INF 207', 17.00, 15.00),
        ('MAT 209', 9.00, 10.00),
        ('INF 211', 13.00, 8.00),
        ('INF 213', 15.00, 14.00)
)
INSERT INTO resultat (inscription_id, note_cc, note_examen, session)
SELECT i.id, d.note_cc, d.note_examen, 'NORMALE'
FROM demo_resultats d
JOIN ues u ON u.code_ue = d.code_ue
JOIN utilisateurs utilisateur ON utilisateur.matricule = 'SIG-2024-0182'
JOIN etudiants e ON e.utilisateur_id = utilisateur.id
JOIN inscriptions i
  ON i.etudiant_id = e.id
 AND i.ue_id = u.id
 AND i.annee_academique = '2024-2025';
