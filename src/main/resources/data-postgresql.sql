-- Données de base pour le projet Pharmacie
-- Fichier corrigé pour PostgreSQL

-- 1. Nettoyage (Optionnel mais recommandé pour éviter les doublons au redémarrage)
DELETE FROM LIGNE;
DELETE FROM COMMANDE;
DELETE FROM DISPENSAIRE;
DELETE FROM MEDICAMENT;
DELETE FROM CATEGORIE_FOURNISSEUR;
DELETE FROM FOURNISSEUR;
DELETE FROM CATEGORIE;

-- 2. Insertion des catégories
INSERT INTO CATEGORIE (CODE, LIBELLE, DESCRIPTION) VALUES
(1, 'Antalgiques et Antipyrétiques', 'Médicaments contre la douleur et la fièvre'),
(2, 'Anti-inflammatoires', 'Médicaments réduisant l''inflammation'),
(3, 'Antibiotiques', 'Médicaments pour traiter les infections bactériennes'),
(4, 'Antihypertenseurs', 'Médicaments pour traiter l''hypertension artérielle'),
(5, 'Antidiabétiques', 'Médicaments pour traiter le diabète'),
(6, 'Antihistaminiques', 'Médicaments pour traiter les allergies'),
(7, 'Vitamines et Compléments', 'Suppléments nutritionnels'),
(8, 'Médicaments Cardiovasculaires', 'Médicaments pour le cœur et la circulation'),
(9, 'Médicaments Gastro-intestinaux', 'Médicaments pour les troubles digestifs'),
(10, 'Médicaments Respiratoires', 'Médicaments pour les troubles respiratoires');

SELECT setval(pg_get_serial_sequence('categorie', 'code'), 11);

-- 3. Insertion des fournisseurs
INSERT INTO FOURNISSEUR (ID, NOM, EMAIL, TELEPHONE) VALUES
(1, 'Pfizer Afrique', 'contact@pfizer-afrique.com', '+221-33-800-0001'),
(2, 'Sanofi Sénégal', 'info@sanofi-senegal.sn', '+221-33-800-0002'),
(3, 'Novartis West Africa', 'west.africa@novartis.com', '+221-33-800-0003'),
(4, 'Bayer Pharma Dakar', 'dakar@bayer.com', '+221-33-800-0004'),
(5, 'Roche Afrique de l''Ouest', 'roche.ouest@roche.com', '+221-33-800-0005'),
(6, 'Johnson & Johnson SN', 'jnj@senegal-pharma.sn', '+221-33-800-0006'),
(7, 'AstraZeneca Afrique', 'contact@az-afrique.com', '+221-33-800-0007'),
(8, 'GSK Sénégal', 'gsk@senegal.com', '+221-33-800-0008'),
(9, 'Merck Sharp & Dohme', 'msd@pharma-afrique.com', '+221-33-800-0009'),
(10, 'Laboratoire Médis', 'medis@medis-pharma.sn', '+221-33-800-0010');

SELECT setval(pg_get_serial_sequence('fournisseur', 'id'), 11);

-- 4. Table de jointure Categorie <-> Fournisseur
INSERT INTO CATEGORIE_FOURNISSEUR (CATEGORIE_CODE, FOURNISSEUR_ID) VALUES
(1, 1), (1, 2), (1, 10), (2, 2), (2, 3), (3, 1), (3, 3), (3, 9),
(4, 4), (4, 5), (5, 5), (5, 6), (5, 9), (6, 2), (6, 7), (7, 6),
(7, 8), (7, 10), (8, 4), (8, 5), (8, 7), (9, 8), (9, 10), (10, 7),
(10, 3), (10, 8);

-- 5. Insertion des médicaments (On utilise URL_IMAGE pour correspondre à ton entité)
INSERT INTO MEDICAMENT (NOM, CATEGORIE_CODE, QUANTITE_PAR_UNITE, PRIX_UNITAIRE, UNITES_EN_STOCK, UNITES_COMMANDEES, NIVEAU_DE_REAPPRO, INDISPONIBLE, URL_IMAGE) VALUES
('Paracétamol 500mg', 1, 'Boîte de 16 comprimés', 2.50, 500, 0, 50, false, 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400'),
('Paracétamol 1000mg', 1, 'Boîte de 8 comprimés', 3.20, 350, 0, 40, false, 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400'),
('Ibuprofène 200mg', 1, 'Boîte de 20 comprimés', 3.80, 400, 0, 45, false, 'https://images.unsplash.com/photo-1550572017-edd951aa8f72?w=400'),
('Ibuprofène 400mg', 1, 'Boîte de 12 comprimés', 4.50, 320, 0, 35, false, 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400'),
('Aspirine 500mg', 1, 'Boîte de 20 comprimés', 2.90, 450, 0, 50, false, 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400'),
('Diclofénac 50mg', 2, 'Boîte de 20 comprimés', 5.60, 300, 0, 35, false, 'https://images.unsplash.com/photo-1628771065518-0d82f1938462?w=400'),
('Amoxicilline 500mg', 3, 'Boîte de 12 gélules', 5.90, 400, 0, 40, false, 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400'),
('Amlodipine 5mg', 4, 'Boîte de 30 comprimés', 4.80, 450, 0, 45, false, 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400'),
('Metformine 500mg', 5, 'Boîte de 60 comprimés', 3.50, 500, 0, 50, false, 'https://images.unsplash.com/photo-1628771065518-0d82f1938462?w=400'),
('Cétirizine 10mg', 6, 'Boîte de 15 comprimés', 3.80, 400, 0, 40, false, 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400'),
('Vitamine C 1000mg', 7, 'Boîte de 30 comprimés', 5.90, 500, 0, 50, false, 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400'),
('Atorvastatine 20mg', 8, 'Boîte de 30 comprimés', 12.50, 400, 0, 40, false, 'https://images.unsplash.com/photo-1628771065518-0d82f1938462?w=400'),
('Oméprazole 20mg', 9, 'Boîte de 14 gélules', 3.80, 450, 0, 45, false, 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400'),
('Salbutamol Spray', 10, 'Spray de 200 doses', 6.50, 300, 0, 30, false, 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400');

-- 6. Insertion des dispensaires
INSERT INTO DISPENSAIRE (CODE, NOM, CONTACT, FONCTION, ADRESSE, CODE_POSTAL, VILLE, REGION, PAYS, TELEPHONE) VALUES
('DSP01', 'Dispensaire Central Dakar', 'Dr. Amadou Diop', 'Directeur', '15 Avenue Léopold Sédar Senghor', '10200', 'Dakar', 'Dakar', 'Sénégal', '+221-33-821-5555'),
('DSP02', 'Dispensaire Saint-Louis', 'Dr. Fatou Sall', 'Chef de Service', '42 Rue de la République', '32000', 'Saint-Louis', 'Saint-Louis', 'Sénégal', '+221-33-961-2345');

-- 7. Insertion des commandes
INSERT INTO COMMANDE (NUMERO, SAISIELE, DISPENSAIRE_CODE, PORT, REMISE, DESTINATAIRE, ADRESSE, VILLE, PAYS) VALUES
(1, '2024-01-15', 'DSP01', 15.00, 5.00, 'Dispensaire Central Dakar', '15 Avenue Léopold Sédar Senghor', 'Dakar', 'Sénégal'),
(2, '2024-01-20', 'DSP02', 20.00, 3.50, 'Dispensaire Saint-Louis', '42 Rue de la République', 'Saint-Louis', 'Sénégal');

SELECT setval(pg_get_serial_sequence('commande', 'numero'), 3);

-- 8. Insertion des lignes de commande (Assure-toi que les IDs de médicaments existent)
INSERT INTO LIGNE (COMMANDE_NUMERO, MEDICAMENT_REFERENCE, QUANTITE) VALUES
(1, 1, 100), (1, 2, 50),
(2, 3, 75), (2, 4, 45);
