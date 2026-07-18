-- ============================================================
--  SCRIPT SQL 01 — CRÉATION DES TABLES
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre responsable : Membre 2 (Base de données PostgreSQL)
--  Superviseur        : Dr. AZANGUEZET BENOIT
--  Année académique   : 2025–2026
-- ============================================================
-- Ce script crée les 10 tables de l'entrepôt de données
-- dans l'ordre strict des dépendances :
--   1. Dimensions indépendantes (pas de FK externe)
--   2. DIM_VENDEUR (FK → DIM_BOUTIQUE)
--   3. FAIT_VENTE  (FK → 7 dimensions)
--   4. FAIT_STOCK  (FK → DIM_PRODUIT, DIM_BOUTIQUE, DIM_TEMPS)
--   5. FAIT_ACHAT  (FK → DIM_FOURNISSEUR, DIM_PRODUIT, DIM_TEMPS)
-- ============================================================

-- Suppression des tables existantes (dans l'ordre inverse pour respecter les FK)
DROP TABLE IF EXISTS FAIT_ACHAT      CASCADE;
DROP TABLE IF EXISTS FAIT_STOCK      CASCADE;
DROP TABLE IF EXISTS FAIT_VENTE      CASCADE;
DROP TABLE IF EXISTS DIM_VENDEUR     CASCADE;
DROP TABLE IF EXISTS DIM_PAIEMENT    CASCADE;
DROP TABLE IF EXISTS DIM_FOURNISSEUR CASCADE;
DROP TABLE IF EXISTS DIM_CLIENT      CASCADE;
DROP TABLE IF EXISTS DIM_BOUTIQUE    CASCADE;
DROP TABLE IF EXISTS DIM_PRODUIT     CASCADE;
DROP TABLE IF EXISTS DIM_TEMPS       CASCADE;

-- ============================================================
-- ÉTAPE 1 : DIMENSIONS INDÉPENDANTES (sans FK externe)
-- ============================================================

-- ------------------------------------------------------------
-- TABLE 1 : DIM_TEMPS
-- Rôle : Contient les 182 jours calendaires de Jan à Juin 2024.
--        Doit être remplie EN PREMIER avant toute insertion
--        dans les tables de faits (Règle 5 du dictionnaire).
-- Nb colonnes : 9
-- ------------------------------------------------------------
CREATE TABLE DIM_TEMPS (
    id_temps              SERIAL        PRIMARY KEY,
    date_complete         DATE          NOT NULL UNIQUE,   -- Format YYYY-MM-DD (ex: 2024-03-15)
    jour                  INT           NOT NULL,          -- Jour du mois : 1 à 31
    semaine               INT           NOT NULL,          -- Semaine ISO 8601 : 1 à 53
    mois                  INT           NOT NULL,          -- Numéro du mois : 1 (Janvier) à 12
    nom_mois              VARCHAR(20)   NOT NULL,          -- Nom en français : Janvier, Février...
    trimestre             VARCHAR(10)   NOT NULL,          -- T1 (Jan-Mar), T2 (Avr-Jun)...
    annee                 INT           NOT NULL,          -- Année à 4 chiffres : 2024
    saison_camerounaise   VARCHAR(30)   NOT NULL           -- Saison sèche (Nov-Avr) / Saison des pluies (Mai-Oct)
);

COMMENT ON TABLE  DIM_TEMPS                    IS 'Dimension temporelle — 182 jours de Jan à Juin 2024';
COMMENT ON COLUMN DIM_TEMPS.date_complete      IS 'Clé naturelle unique : une ligne par jour calendaire';
COMMENT ON COLUMN DIM_TEMPS.saison_camerounaise IS 'Saison sèche = Nov-Avr | Saison des pluies = Mai-Oct';


-- ------------------------------------------------------------
-- TABLE 2 : DIM_PRODUIT
-- Rôle : Catalogue des 15 produits vendus dans les boutiques.
--        Contient le prix de vente ET le coût d'achat pour
--        permettre le calcul du bénéfice (Règle 2).
-- Nb colonnes : 7
-- ------------------------------------------------------------
CREATE TABLE DIM_PRODUIT (
    id_produit            SERIAL         PRIMARY KEY,
    nom_produit           VARCHAR(100)   NOT NULL,         -- Nom commercial : ex. "Riz parfumé 5kg"
    categorie             VARCHAR(50)    NOT NULL,         -- Catégorie : Alimentation, Boissons...
    sous_categorie        VARCHAR(50),                     -- Sous-catégorie (NULL autorisé) : Céréales...
    prix_unitaire_fcfa    DECIMAL(10,2)  NOT NULL,         -- Prix de vente client en FCFA : ex. 3500.00
    cout_achat_fcfa       DECIMAL(10,2)  NOT NULL,         -- Coût d'achat fournisseur en FCFA : ex. 2800.00
    fournisseur_principal VARCHAR(100)                     -- Nom du fournisseur habituel (info descriptive, NULL ok)
);

COMMENT ON TABLE  DIM_PRODUIT                    IS 'Catalogue des 15 produits vendus dans les boutiques';
COMMENT ON COLUMN DIM_PRODUIT.cout_achat_fcfa    IS 'Utilisé dans : benefice = montant_total - (qte × cout_achat)';
COMMENT ON COLUMN DIM_PRODUIT.fournisseur_principal IS 'Information descriptive — pas une FK (texte libre)';


-- ------------------------------------------------------------
-- TABLE 3 : DIM_BOUTIQUE
-- Rôle : Décrit les 3 boutiques de M. Kamga Jean.
--        Doit être créée AVANT DIM_VENDEUR car DIM_VENDEUR
--        contient une FK vers DIM_BOUTIQUE.
-- Nb colonnes : 6
-- ------------------------------------------------------------
CREATE TABLE DIM_BOUTIQUE (
    id_boutique   SERIAL        PRIMARY KEY,
    nom_boutique  VARCHAR(100)  NOT NULL,   -- ex. "Boutique Kamga Douala"
    quartier      VARCHAR(80)   NOT NULL,   -- ex. "Akwa"
    ville         VARCHAR(50)   NOT NULL,   -- Yaoundé | Bafoussam | Douala
    region        VARCHAR(50)   NOT NULL,   -- Centre | Ouest | Littoral
    manager       VARCHAR(100)  NOT NULL    -- Responsable de la boutique : M. Kamga Jean
);

COMMENT ON TABLE DIM_BOUTIQUE IS 'Les 3 boutiques de M. Kamga Jean (Yaoundé, Bafoussam, Douala)';


-- ------------------------------------------------------------
-- TABLE 4 : DIM_CLIENT
-- Rôle : Profils des 20+ clients enregistrés dans les boutiques.
-- Nb colonnes : 8
-- ------------------------------------------------------------
CREATE TABLE DIM_CLIENT (
    id_client        SERIAL       PRIMARY KEY,
    nom_client       VARCHAR(100) NOT NULL,                       -- Nom/surnom : ex. "Mme Fotso Marie"
    telephone        VARCHAR(20),                                  -- Format : +237 6XX XXX XXX (NULL ok)
    quartier         VARCHAR(80),                                  -- Quartier de résidence (NULL ok)
    tranche_age      VARCHAR(30),                                  -- ex. "26-40 ans" (NULL ok)
    sexe             VARCHAR(10),                                  -- Masculin | Féminin (NULL ok)
    type_client      VARCHAR(40)  NOT NULL DEFAULT 'Client régulier', -- Client régulier | Occasionnel | Grossiste
    date_inscription DATE         NOT NULL                         -- Date de 1ère visite enregistrée
);

COMMENT ON TABLE  DIM_CLIENT              IS 'Profils des 20+ clients des boutiques';
COMMENT ON COLUMN DIM_CLIENT.type_client  IS 'Segmentation : Client régulier | Occasionnel | Grossiste';


-- ------------------------------------------------------------
-- TABLE 5 : DIM_FOURNISSEUR
-- Rôle : Les 5 fournisseurs qui approvisionnent les boutiques.
--        note_fiabilite permet de classer les fournisseurs par KPI.
-- Nb colonnes : 6
-- ------------------------------------------------------------
CREATE TABLE DIM_FOURNISSEUR (
    id_fournisseur          SERIAL        PRIMARY KEY,
    nom_fournisseur         VARCHAR(100)  NOT NULL,    -- Raison sociale : ex. "Société NDONGO & Frères"
    ville                   VARCHAR(50)   NOT NULL,    -- Ville du fournisseur : ex. "Douala"
    telephone               VARCHAR(20),               -- Contact commercial (NULL ok)
    delai_livraison_moyen_j INT           NOT NULL,    -- Délai moyen en jours : ex. 3
    note_fiabilite          DECIMAL(3,1)  NOT NULL     -- Note sur 10 : ex. 8.5
);

COMMENT ON TABLE  DIM_FOURNISSEUR                    IS 'Les 5 fournisseurs qui approvisionnent les boutiques';
COMMENT ON COLUMN DIM_FOURNISSEUR.note_fiabilite     IS 'Note de fiabilité sur 10 — KPI fournisseur';
COMMENT ON COLUMN DIM_FOURNISSEUR.delai_livraison_moyen_j IS 'Délai moyen observé entre commande et livraison';


-- ------------------------------------------------------------
-- TABLE 6 : DIM_PAIEMENT
-- Rôle : Les 4 modes de paiement acceptés (Cash, MTN MoMo,
--        Orange Money, Crédit).
-- Nb colonnes : 4
-- ------------------------------------------------------------
CREATE TABLE DIM_PAIEMENT (
    id_paiement      SERIAL       PRIMARY KEY,
    mode_paiement    VARCHAR(50)  NOT NULL UNIQUE,            -- Cash | MTN MoMo | Orange Money | Crédit
    statut_paiement  VARCHAR(20)  NOT NULL,                   -- Payé | En attente | Annulé
    devise           VARCHAR(10)  NOT NULL DEFAULT 'FCFA'     -- Devise par défaut : FCFA
);

COMMENT ON TABLE  DIM_PAIEMENT              IS 'Modes de paiement : Cash, MTN MoMo, Orange Money, Crédit';
COMMENT ON COLUMN DIM_PAIEMENT.mode_paiement IS 'UNIQUE : chaque mode de paiement est distinct';


-- ============================================================
-- ÉTAPE 2 : DIMENSION AVEC FK INTERNE
-- ============================================================

-- ------------------------------------------------------------
-- TABLE 7 : DIM_VENDEUR
-- Rôle : Les 3 vendeurs, 1 par boutique.
--        RÈGLE 3 : Un vendeur = une seule boutique fixe.
--        Contient une FK vers DIM_BOUTIQUE → créer après.
-- Nb colonnes : 6
-- ------------------------------------------------------------
CREATE TABLE DIM_VENDEUR (
    id_vendeur    SERIAL       PRIMARY KEY,
    nom_vendeur   VARCHAR(100) NOT NULL,                            -- Nom complet du vendeur
    telephone     VARCHAR(20),                                       -- Contact +237 (NULL ok)
    id_boutique   INT          NOT NULL REFERENCES DIM_BOUTIQUE(id_boutique), -- FK → Règle 3
    date_embauche DATE         NOT NULL,                            -- Date de début dans la boutique
    statut        VARCHAR(20)  NOT NULL DEFAULT 'Actif'            -- Actif | Inactif
);

COMMENT ON TABLE  DIM_VENDEUR            IS 'Les 3 vendeurs — 1 vendeur par boutique (Règle 3)';
COMMENT ON COLUMN DIM_VENDEUR.id_boutique IS 'FK vers DIM_BOUTIQUE — un vendeur = une seule boutique fixe';


-- ============================================================
-- ÉTAPE 3 : TABLES DE FAITS
-- ============================================================

-- ------------------------------------------------------------
-- TABLE 8 : FAIT_VENTE (Table de faits PRINCIPALE)
-- Rôle : Enregistre chaque transaction de vente.
--        C'est la table centrale du schéma en étoile.
--        Reliée aux 7 dimensions via des clés étrangères.
-- Nb colonnes : 14
-- RÈGLE 2 : benefice_fcfa = montant_total - (quantite × cout_achat)
-- ------------------------------------------------------------
CREATE TABLE FAIT_VENTE (
    id_vente            SERIAL         PRIMARY KEY,
    -- Clés étrangères vers les 7 dimensions
    id_produit          INT            NOT NULL REFERENCES DIM_PRODUIT(id_produit),
    id_temps            INT            NOT NULL REFERENCES DIM_TEMPS(id_temps),
    id_boutique         INT            NOT NULL REFERENCES DIM_BOUTIQUE(id_boutique),
    id_fournisseur      INT            NOT NULL REFERENCES DIM_FOURNISSEUR(id_fournisseur),
    id_client           INT            NOT NULL REFERENCES DIM_CLIENT(id_client),
    id_vendeur          INT            NOT NULL REFERENCES DIM_VENDEUR(id_vendeur),
    id_paiement         INT            NOT NULL REFERENCES DIM_PAIEMENT(id_paiement),
    -- Mesures quantitatives (les chiffres à analyser)
    quantite_vendue     INT            NOT NULL,                  -- Nombre d'unités vendues
    prix_unitaire_fcfa  DECIMAL(10,2)  NOT NULL,                  -- Prix au moment de la vente
    montant_total_fcfa  DECIMAL(12,2)  NOT NULL,                  -- quantite × prix_unitaire
    remise_fcfa         DECIMAL(10,2)  NOT NULL DEFAULT 0.00,     -- Remise accordée (0 si aucune)
    benefice_fcfa       DECIMAL(12,2)  NOT NULL,                  -- montant_total - (qte × cout_achat)
    nb_transactions     INT            NOT NULL DEFAULT 1         -- Nb transactions groupées (agrégation)
);

COMMENT ON TABLE  FAIT_VENTE                  IS 'Table de faits principale — chaque vente des 3 boutiques';
COMMENT ON COLUMN FAIT_VENTE.benefice_fcfa    IS 'RÈGLE 2 : benefice = montant_total - (quantite × cout_achat_fcfa)';
COMMENT ON COLUMN FAIT_VENTE.montant_total_fcfa IS 'Calculé : quantite_vendue × prix_unitaire_fcfa';


-- ------------------------------------------------------------
-- TABLE 9 : FAIT_STOCK
-- Rôle : Suivi du niveau de stock par produit et par boutique.
--        Permet de calculer le KPI "Taux de rupture de stock".
-- Nb colonnes : 7
-- ------------------------------------------------------------
CREATE TABLE FAIT_STOCK (
    id_stock             SERIAL       PRIMARY KEY,
    id_produit           INT          NOT NULL REFERENCES DIM_PRODUIT(id_produit),
    id_boutique          INT          NOT NULL REFERENCES DIM_BOUTIQUE(id_boutique),
    id_temps             INT          NOT NULL REFERENCES DIM_TEMPS(id_temps),
    quantite_disponible  INT          NOT NULL,   -- Stock physique disponible à cette date
    seuil_reappro        INT          NOT NULL,   -- Seuil d'alerte : si stock < seuil → alerte
    statut_stock         VARCHAR(20)  NOT NULL    -- Normal | Critique | Rupture
);

COMMENT ON TABLE  FAIT_STOCK              IS 'Table de faits — niveaux de stock par produit et boutique';
COMMENT ON COLUMN FAIT_STOCK.statut_stock IS 'Normal (stock > seuil) | Critique (stock ≈ seuil) | Rupture (stock = 0)';
COMMENT ON COLUMN FAIT_STOCK.seuil_reappro IS 'Si quantite_disponible < seuil_reappro → déclencher alerte';


-- ------------------------------------------------------------
-- TABLE 10 : FAIT_ACHAT
-- Rôle : Enregistre chaque commande passée aux fournisseurs.
--        Permet de calculer le KPI "Fournisseurs les plus fiables"
--        et le délai réel de livraison.
-- Nb colonnes : 7
-- ------------------------------------------------------------
CREATE TABLE FAIT_ACHAT (
    id_achat                  SERIAL         PRIMARY KEY,
    id_fournisseur            INT            NOT NULL REFERENCES DIM_FOURNISSEUR(id_fournisseur),
    id_produit                INT            NOT NULL REFERENCES DIM_PRODUIT(id_produit),
    id_temps                  INT            NOT NULL REFERENCES DIM_TEMPS(id_temps),
    quantite_commandee        INT            NOT NULL,           -- Nb d'unités commandées
    montant_achat_fcfa        DECIMAL(12,2)  NOT NULL,           -- Montant total payé au fournisseur
    date_livraison_effective  DATE                               -- NULL si pas encore livrée
);

COMMENT ON TABLE  FAIT_ACHAT                       IS 'Table de faits — commandes passées aux fournisseurs';
COMMENT ON COLUMN FAIT_ACHAT.date_livraison_effective IS 'NULL si commande pas encore livrée';


-- ============================================================
-- ÉTAPE 4 : INDEX SUR LES CLÉS ÉTRANGÈRES
-- Optimisent les jointures analytiques (OLAP) — obligatoires
-- pour respecter l'exigence de performance < 3 secondes (CDC §3.3)
-- ============================================================

-- Index sur FAIT_VENTE (table la plus interrogée)
CREATE INDEX idx_fv_produit     ON FAIT_VENTE(id_produit);
CREATE INDEX idx_fv_temps       ON FAIT_VENTE(id_temps);
CREATE INDEX idx_fv_boutique    ON FAIT_VENTE(id_boutique);
CREATE INDEX idx_fv_fournisseur ON FAIT_VENTE(id_fournisseur);
CREATE INDEX idx_fv_client      ON FAIT_VENTE(id_client);
CREATE INDEX idx_fv_vendeur     ON FAIT_VENTE(id_vendeur);
CREATE INDEX idx_fv_paiement    ON FAIT_VENTE(id_paiement);

-- Index sur FAIT_STOCK
CREATE INDEX idx_fs_produit     ON FAIT_STOCK(id_produit);
CREATE INDEX idx_fs_boutique    ON FAIT_STOCK(id_boutique);
CREATE INDEX idx_fs_temps       ON FAIT_STOCK(id_temps);

-- Index sur FAIT_ACHAT
CREATE INDEX idx_fa_fournisseur ON FAIT_ACHAT(id_fournisseur);
CREATE INDEX idx_fa_produit     ON FAIT_ACHAT(id_produit);
CREATE INDEX idx_fa_temps       ON FAIT_ACHAT(id_temps);

-- Index sur DIM_VENDEUR (FK interne)
CREATE INDEX idx_dv_boutique    ON DIM_VENDEUR(id_boutique);


-- ============================================================
-- ÉTAPE 5 : VÉRIFICATION FINALE
-- Ces requêtes permettent de vérifier que toutes les tables
-- ont été créées correctement.
-- ============================================================

-- Lister toutes les tables créées
SELECT
    table_name                          AS "Table",
    (SELECT COUNT(*)
     FROM information_schema.columns c
     WHERE c.table_name = t.table_name
       AND c.table_schema = 'public')   AS "Nb colonnes"
FROM information_schema.tables t
WHERE table_schema = 'public'
  AND table_type   = 'BASE TABLE'
ORDER BY table_name;

-- ============================================================
-- FIN DU SCRIPT SQL 01
-- Auteur   : Membre 2 — IAR418
-- Prochain : 02_insert_data.sql (Membre 3)
-- ============================================================
