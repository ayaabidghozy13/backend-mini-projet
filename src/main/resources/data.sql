-- =============================================================
-- Script d'initialisation de la base de données Pharmacie (VERSION FINALE)
-- =============================================================

-- Insertion des catégories (10)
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

-- Insertion des TOUT NOUVEAUX fournisseurs (Remplacement complet)
INSERT INTO FOURNISSEUR (ID, NOM, EMAIL, TELEPHONE) VALUES
(1, 'Logistique Médicale Horizon', 'contact@horizon-med.sn', '+221-33-900-1111'),
(2, 'Global Pharma Distribution', 'info@global-pharma.com', '+221-33-900-2222'),
(3, 'Espace Santé Maghreb', 'contact@sante-maghreb.tn', '+216-71-000-333'),
(4, 'Dakar Bio-Services', 'bio@dakar-services.sn', '+221-33-900-4444'),
(5, 'Atlas Médicaments', 'atlas@distrib.com', '+221-33-900-5555'),
(6, 'Euro-Pharma Export', 'export@europharma.eu', '+33-1-40-00-66-66'),
(7, 'Tunisie Pharma SA', 'contact@tunisie-pharma.tn', '+216-71-000-777'),
(8, 'Zenith Médical Group', 'zenith@medical-group.com', '+221-33-900-8888'),
(9, 'Omni-Santé Afrique', 'omni@afrique-sante.com', '+221-33-900-9999'),
(10, 'Aya Ghozzi Distribution', 'ayaabidghozy13@gmail.com', '+221-33-000-0010');

-- Table de jointure Categorie <-> Fournisseur (Mise à jour pour les nouveaux IDs)
INSERT INTO CATEGORIE_FOURNISSEUR (CATEGORIE_CODE, FOURNISSEUR_ID) VALUES
(1, 10), (1, 3), (1, 8), (2, 5), (3, 2), (4, 4), (5, 9), (6, 2), (7, 6), (8, 4), (9, 1), (10, 7);

-- Médicaments (PARACETAMOL À 10 POUR DÉCLENCHER L'ALERTE)
INSERT INTO MEDICAMENT (NOM, CATEGORIE_CODE, QUANTITE_PAR_UNITE, PRIX_UNITAIRE, UNITES_EN_STOCK, UNITES_COMMANDEES, NIVEAU_DE_REAPPRO, INDISPONIBLE, IMAGEURL, URL_IMAGE) VALUES
('Paracétamol 500mg', 1, 'Boîte de 16 comprimés', 2.50, 10, 0, 50, false, 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400', 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400'),
('Paracétamol 1000mg', 1, 'Boîte de 8 comprimés', 3.20, 350, 0, 40, false, 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400', 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400'),
('Ibuprofène 200mg', 1, 'Boîte de 20 comprimés', 3.80, 400, 0, 45, false, 'https://images.unsplash.com/photo-1550572017-edd951aa8f72?w=400', 'https://images.unsplash.com/photo-1550572017-edd951aa8f72?w=400');

-- Insertion d'un dispensaire
INSERT INTO DISPENSAIRE (CODE, NOM, CONTACT, FONCTION, ADRESSE, CODE_POSTAL, VILLE, REGION, PAYS, TELEPHONE, FAX) VALUES
('DSP01', 'Dispensaire Central Dakar', 'Dr. Amadou Diop', 'Directeur', '15 Avenue Léopold Sédar Senghor', '10200', 'Dakar', 'Dakar', 'Sénégal', '+221-33-821-5555', '+221-33-821-5556');
