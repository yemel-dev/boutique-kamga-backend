-- ============================================================
--  SCRIPT — VÉRIFICATION DE L'INTÉGRITÉ RÉFÉRENTIELLE
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre 2 — Responsable Base de Données PostgreSQL
-- ============================================================
--  OBJECTIF :
--  Vérifier que PostgreSQL rejette automatiquement toute
--  insertion de données incorrectes (FK inexistantes).
--
--  COMMENT LIRE LES RÉSULTATS :
--  ✅ Si PostgreSQL affiche "ERROR: insert or update on table..."
--     → C'est BON ! La contrainte FK fonctionne correctement.
--  ❌ Si l'insertion réussit sans erreur
--     → C'est MAUVAIS ! La contrainte FK ne fonctionne pas.
--
--  INSTRUCTIONS :
--  Exécuter chaque bloc UN PAR UN dans pgAdmin 4
--  (sélectionner le bloc et appuyer sur F5)
-- ============================================================


-- ============================================================
-- ÉTAPE 1 — Insérer d'abord une ligne valide dans DIM_BOUTIQUE
-- pour avoir un id_boutique = 1 qui existe réellement
-- ============================================================

INSERT INTO DIM_BOUTIQUE (nom_boutique, quartier, ville, region, manager)
VALUES ('Boutique Test', 'Biyem-Assi', 'Yaoundé', 'Centre', 'M. Kamga Jean');

-- Résultat attendu : INSERT 0 1 ✅ (insertion réussie, c'est normal)


-- ============================================================
-- TEST 1 — FK vers DIM_PRODUIT
-- On essaie d'insérer un vendeur avec id_boutique = 9999
-- qui n'existe PAS dans DIM_BOUTIQUE
-- ============================================================

INSERT INTO DIM_VENDEUR (nom_vendeur, telephone, id_boutique, date_embauche, statut)
VALUES ('Vendeur Test', '+237699000000', 9999, '2024-01-01', 'Actif');

-- Résultat attendu :
-- ERROR: insert or update on table "dim_vendeur" violates foreign key
-- constraint ... Key (id_boutique)=(9999) is not present in table "dim_boutique"
-- ✅ PostgreSQL a bien rejeté l'insertion


-- ============================================================
-- TEST 2 — FK de FAIT_VENTE vers DIM_PRODUIT
-- On insère d'abord les données minimales nécessaires
-- puis on teste avec un id_produit inexistant
-- ============================================================

-- D'abord on insère les données de test nécessaires
INSERT INTO DIM_TEMPS (date_complete, jour, semaine, mois, nom_mois, trimestre, annee, saison_camerounaise)
VALUES ('2024-01-15', 15, 3, 1, 'Janvier', 'T1', 2024, 'Saison sèche');

INSERT INTO DIM_CLIENT (nom_client, type_client, date_inscription)
VALUES ('Client Test', 'Client régulier', '2024-01-01');

INSERT INTO DIM_VENDEUR (nom_vendeur, id_boutique, date_embauche, statut)
VALUES ('Vendeur Test OK', 1, '2024-01-01', 'Actif');

INSERT INTO DIM_FOURNISSEUR (nom_fournisseur, ville, delai_livraison_moyen_j, note_fiabilite)
VALUES ('Fournisseur Test', 'Douala', 3, 8.5);

INSERT INTO DIM_PAIEMENT (mode_paiement, statut_paiement, devise)
VALUES ('Cash Test', 'Payé', 'FCFA');

-- Maintenant on teste avec id_produit = 9999 qui n'existe PAS
INSERT INTO FAIT_VENTE (
    id_produit, id_temps, id_boutique, id_fournisseur,
    id_client, id_vendeur, id_paiement,
    quantite_vendue, prix_unitaire_fcfa, montant_total_fcfa,
    remise_fcfa, benefice_fcfa, nb_transactions
) VALUES (
    9999, 1, 1, 1,
    1, 1, 1,
    10, 5000.00, 50000.00,
    0.00, 5000.00, 1
);

-- Résultat attendu :
-- ERROR: insert or update on table "fait_vente" violates foreign key
-- constraint ... Key (id_produit)=(9999) is not present in table "dim_produit"
-- ✅ PostgreSQL a bien rejeté l'insertion


-- ============================================================
-- TEST 3 — FK de FAIT_VENTE vers DIM_TEMPS
-- On teste avec id_temps = 9999 qui n'existe PAS
-- ============================================================

INSERT INTO DIM_PRODUIT (nom_produit, categorie, prix_unitaire_fcfa, cout_achat_fcfa)
VALUES ('Produit Test', 'Alimentation', 5000.00, 3500.00);

INSERT INTO FAIT_VENTE (
    id_produit, id_temps, id_boutique, id_fournisseur,
    id_client, id_vendeur, id_paiement,
    quantite_vendue, prix_unitaire_fcfa, montant_total_fcfa,
    remise_fcfa, benefice_fcfa, nb_transactions
) VALUES (
    1, 9999, 1, 1,
    1, 1, 1,
    10, 5000.00, 50000.00,
    0.00, 5000.00, 1
);

-- Résultat attendu :
-- ERROR: ... Key (id_temps)=(9999) is not present in table "dim_temps"
-- ✅ PostgreSQL a bien rejeté l'insertion


-- ============================================================
-- TEST 4 — Violation de la contrainte UNIQUE sur DIM_PAIEMENT
-- On essaie d'insérer "Cash Test" une 2ème fois
-- ============================================================

INSERT INTO DIM_PAIEMENT (mode_paiement, statut_paiement, devise)
VALUES ('Cash Test', 'Payé', 'FCFA');

-- Résultat attendu :
-- ERROR: duplicate key value violates unique constraint "dim_paiement_mode_paiement_key"
-- ✅ La contrainte UNIQUE fonctionne correctement


-- ============================================================
-- TEST 5 — Violation de NOT NULL
-- On essaie d'insérer un produit sans nom (NULL)
-- ============================================================

INSERT INTO DIM_PRODUIT (nom_produit, categorie, prix_unitaire_fcfa, cout_achat_fcfa)
VALUES (NULL, 'Alimentation', 5000.00, 3500.00);

-- Résultat attendu :
-- ERROR: null value in column "nom_produit" violates not-null constraint
-- ✅ La contrainte NOT NULL fonctionne correctement


-- ============================================================
-- TEST 6 — Violation de UNIQUE sur DIM_TEMPS
-- On essaie d'insérer la même date deux fois
-- ============================================================

INSERT INTO DIM_TEMPS (date_complete, jour, semaine, mois, nom_mois, trimestre, annee, saison_camerounaise)
VALUES ('2024-01-15', 15, 3, 1, 'Janvier', 'T1', 2024, 'Saison sèche');

-- Résultat attendu :
-- ERROR: duplicate key value violates unique constraint "dim_temps_date_complete_key"
-- ✅ La contrainte UNIQUE sur date_complete fonctionne


-- ============================================================
-- NETTOYAGE FINAL
-- On supprime toutes les données de test insérées
-- pour remettre la base dans un état propre
-- ============================================================

DELETE FROM FAIT_VENTE      WHERE id_vendeur = (SELECT id_vendeur FROM DIM_VENDEUR WHERE nom_vendeur = 'Vendeur Test OK');
DELETE FROM FAIT_STOCK      WHERE id_boutique = (SELECT id_boutique FROM DIM_BOUTIQUE WHERE nom_boutique = 'Boutique Test');
DELETE FROM FAIT_ACHAT      WHERE id_fournisseur = (SELECT id_fournisseur FROM DIM_FOURNISSEUR WHERE nom_fournisseur = 'Fournisseur Test');
DELETE FROM DIM_VENDEUR     WHERE nom_vendeur IN ('Vendeur Test', 'Vendeur Test OK');
DELETE FROM DIM_BOUTIQUE    WHERE nom_boutique = 'Boutique Test';
DELETE FROM DIM_PRODUIT     WHERE nom_produit = 'Produit Test';
DELETE FROM DIM_CLIENT      WHERE nom_client = 'Client Test';
DELETE FROM DIM_FOURNISSEUR WHERE nom_fournisseur = 'Fournisseur Test';
DELETE FROM DIM_PAIEMENT    WHERE mode_paiement = 'Cash Test';
DELETE FROM DIM_TEMPS       WHERE date_complete = '2024-01-15';

-- Résultat attendu : DELETE X pour chaque ligne ✅


-- ============================================================
-- RAPPORT DE VÉRIFICATION FINALE
-- Cette requête liste toutes les FK de ta base
-- pour confirmer qu'elles sont bien en place
-- ============================================================

SELECT
    tc.table_name           AS "Table",
    kcu.column_name         AS "Colonne FK",
    ccu.table_name          AS "Table référencée",
    ccu.column_name         AS "Colonne référencée"
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_schema = 'public'
ORDER BY tc.table_name, kcu.column_name;

-- Résultat attendu : 14 lignes (7 FK de FAIT_VENTE +
-- 3 FK de FAIT_STOCK + 3 FK de FAIT_ACHAT + 1 FK de DIM_VENDEUR)
-- ✅ Toutes les contraintes FK sont bien enregistrées dans PostgreSQL
