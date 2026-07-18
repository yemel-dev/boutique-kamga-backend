-- ============================================================
--  SCRIPT SQL 03 — VALIDATION ETL & CONTRÔLE QUALITÉ
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre 3 — Pipeline ETL & Données fictives
--  Superviseur : Dr. AZANGUEZET BENOIT
--  Année académique : 2025–2026
-- ============================================================
--  OBJECTIF :
--  Vérifier que les données insérées par le script 02 sont
--  complètes, cohérentes et exploitables pour les analyses OLAP.
--
--  COMMENT UTILISER CE SCRIPT :
--  Exécuter chaque bloc UN PAR UN dans psql ou pgAdmin
--  (sélectionner le bloc et appuyer sur F5 dans pgAdmin)
--
--  LÉGENDE DES RÉSULTATS :
--  ✅ Résultat attendu atteint  → données correctes
--  ❌ Résultat inattendu        → anomalie à investiguer
-- ============================================================


-- ============================================================
-- BLOC 1 — COMPTAGE GÉNÉRAL DES LIGNES PAR TABLE
-- ============================================================
--  POURQUOI : Vérifier que toutes les données ont bien été
--  insérées et qu'aucune table n'est restée vide.
--
--  RÉSULTATS ATTENDUS :
--  dim_produit     = 15
--  dim_temps       = 182
--  dim_boutique    = 3
--  dim_client      = 22
--  dim_fournisseur = 5
--  dim_paiement    = 4
--  dim_vendeur     = 3
--  fait_vente      = 68
--  fait_stock      = 40
--  fait_achat      = 36
-- ============================================================

SELECT 'dim_produit'     AS table_name, COUNT(*) AS nb_lignes FROM dim_produit
UNION ALL
SELECT 'dim_temps',        COUNT(*) FROM dim_temps
UNION ALL
SELECT 'dim_boutique',     COUNT(*) FROM dim_boutique
UNION ALL
SELECT 'dim_client',       COUNT(*) FROM dim_client
UNION ALL
SELECT 'dim_fournisseur',  COUNT(*) FROM dim_fournisseur
UNION ALL
SELECT 'dim_paiement',     COUNT(*) FROM dim_paiement
UNION ALL
SELECT 'dim_vendeur',      COUNT(*) FROM dim_vendeur
UNION ALL
SELECT 'fait_vente',       COUNT(*) FROM fait_vente
UNION ALL
SELECT 'fait_stock',       COUNT(*) FROM fait_stock
UNION ALL
SELECT 'fait_achat',       COUNT(*) FROM fait_achat
ORDER BY table_name;


-- ============================================================
-- BLOC 2 — VALIDATION DES CALCULS ETL
-- ============================================================
--  POURQUOI : Le pipeline ETL calcule benefice_fcfa et
--  montant_total_fcfa. On vérifie que ces calculs sont corrects.
--
--  RÈGLE ETL :
--    montant_total = quantite × prix_unitaire
--    benefice      = montant_total - (quantite × cout_achat) - remise
--
--  RÉSULTATS ATTENDUS :
--  benefices_negatifs     = 0  (M. Kamga ne vend jamais à perte)
--  erreurs_montant_total  = 0  (tous les montants sont corrects)
-- ============================================================

-- Test 2a : Aucun bénéfice négatif
SELECT COUNT(*) AS benefices_negatifs
FROM fait_vente
WHERE benefice_fcfa < 0;

-- Test 2b : Cohérence montant_total = quantite × prix_unitaire
SELECT COUNT(*) AS erreurs_montant_total
FROM fait_vente
WHERE ABS(montant_total_fcfa - (quantite_vendue * prix_unitaire_fcfa)) > 0.01;

-- Test 2c : Cohérence benefice = montant - (quantite × cout_achat) - remise
SELECT COUNT(*) AS erreurs_benefice
FROM fait_vente fv
JOIN dim_produit dp ON fv.id_produit = dp.id_produit
WHERE ABS(
    fv.benefice_fcfa -
    (fv.montant_total_fcfa - (fv.quantite_vendue * dp.cout_achat_fcfa) - fv.remise_fcfa)
) > 0.01;


-- ============================================================
-- BLOC 3 — VALIDATION DE L'INTÉGRITÉ RÉFÉRENTIELLE
-- ============================================================
--  POURQUOI : Vérifier qu'aucune vente ne pointe vers un
--  produit, client, boutique ou vendeur inexistant.
--  Ces requêtes doivent toutes retourner 0.
-- ============================================================

-- Produits orphelins dans FAIT_VENTE
SELECT COUNT(*) AS produits_orphelins
FROM fait_vente fv
LEFT JOIN dim_produit dp ON fv.id_produit = dp.id_produit
WHERE dp.id_produit IS NULL;

-- Clients orphelins dans FAIT_VENTE
SELECT COUNT(*) AS clients_orphelins
FROM fait_vente fv
LEFT JOIN dim_client dc ON fv.id_client = dc.id_client
WHERE dc.id_client IS NULL;

-- Boutiques orphelines dans FAIT_VENTE
SELECT COUNT(*) AS boutiques_orphelines
FROM fait_vente fv
LEFT JOIN dim_boutique db ON fv.id_boutique = db.id_boutique
WHERE db.id_boutique IS NULL;

-- Temps orphelins dans FAIT_VENTE
SELECT COUNT(*) AS dates_orphelines
FROM fait_vente fv
LEFT JOIN dim_temps dt ON fv.id_temps = dt.id_temps
WHERE dt.id_temps IS NULL;


-- ============================================================
-- BLOC 4 — VALIDATION DES RÈGLES MÉTIER ETL
-- ============================================================
--  POURQUOI : Vérifier que les règles de transformation
--  ont été correctement appliquées sur toutes les données.
-- ============================================================

-- Test 4a : Couverture temporelle correcte (jan–juin 2024 uniquement)
SELECT
    MIN(date_complete) AS premiere_date,
    MAX(date_complete) AS derniere_date,
    COUNT(DISTINCT date_complete) AS nb_jours_distincts
FROM dim_temps;
-- Attendu : 2024-01-01 | 2024-06-30 | 182

-- Test 4b : Les saisons camerounaises sont correctement attribuées
SELECT saison_camerounaise, COUNT(*) AS nb_jours
FROM dim_temps
GROUP BY saison_camerounaise
ORDER BY saison_camerounaise;
-- Attendu : Saison sèche = 121 jours (jan-avr) | Saison des pluies = 61 jours (mai-juin)

-- Test 4c : Les trimestres sont corrects
SELECT trimestre, COUNT(*) AS nb_jours
FROM dim_temps
GROUP BY trimestre
ORDER BY trimestre;
-- Attendu : T1 = 91 jours | T2 = 91 jours

-- Test 4d : Tous les téléphones clients au format +237
SELECT COUNT(*) AS telephones_mal_formates
FROM dim_client
WHERE telephone NOT LIKE '+237%';
-- Attendu : 0

-- Test 4e : Tous les prix de vente > coût d'achat (marge positive)
SELECT COUNT(*) AS produits_sans_marge
FROM dim_produit
WHERE prix_unitaire_fcfa <= cout_achat_fcfa;
-- Attendu : 0

-- Test 4f : Vérifier les 3 villes attendues dans DIM_BOUTIQUE
SELECT ville, COUNT(*) AS nb_boutiques
FROM dim_boutique
GROUP BY ville
ORDER BY ville;
-- Attendu : Bafoussam=1, Douala=1, Yaoundé=1

-- Test 4g : Chaque vendeur est lié à une boutique existante
SELECT COUNT(*) AS vendeurs_sans_boutique
FROM dim_vendeur dv
LEFT JOIN dim_boutique db ON dv.id_boutique = db.id_boutique
WHERE db.id_boutique IS NULL;
-- Attendu : 0


-- ============================================================
-- BLOC 5 — RAPPORT DE SYNTHÈSE ETL
-- ============================================================
--  POURQUOI : Vue d'ensemble des données pour confirmer
--  que l'entrepôt est prêt pour les analyses OLAP (Membre 5).
-- ============================================================

-- Synthèse 5a : Répartition des ventes par boutique
SELECT
    b.ville                              AS boutique,
    COUNT(*)                             AS nb_transactions,
    SUM(fv.quantite_vendue)              AS total_unites_vendues,
    SUM(fv.montant_total_fcfa)           AS chiffre_affaires_fcfa,
    SUM(fv.benefice_fcfa)                AS benefice_total_fcfa,
    ROUND(AVG(fv.montant_total_fcfa), 0) AS panier_moyen_fcfa
FROM fait_vente fv
JOIN dim_boutique b ON fv.id_boutique = b.id_boutique
GROUP BY b.ville
ORDER BY chiffre_affaires_fcfa DESC;

-- Synthèse 5b : Répartition des ventes par mois
SELECT
    t.nom_mois                 AS mois,
    t.trimestre,
    t.saison_camerounaise      AS saison,
    COUNT(*)                   AS nb_transactions,
    SUM(fv.montant_total_fcfa) AS chiffre_affaires_fcfa,
    SUM(fv.benefice_fcfa)      AS benefice_fcfa
FROM fait_vente fv
JOIN dim_temps t ON fv.id_temps = t.id_temps
GROUP BY t.mois, t.nom_mois, t.trimestre, t.saison_camerounaise
ORDER BY t.mois;

-- Synthèse 5c : Top 5 produits les plus vendus
SELECT
    dp.nom_produit,
    dp.categorie,
    SUM(fv.quantite_vendue)    AS total_unites,
    SUM(fv.montant_total_fcfa) AS chiffre_affaires_fcfa,
    SUM(fv.benefice_fcfa)      AS benefice_total_fcfa
FROM fait_vente fv
JOIN dim_produit dp ON fv.id_produit = dp.id_produit
GROUP BY dp.nom_produit, dp.categorie
ORDER BY total_unites DESC
LIMIT 5;

-- Synthèse 5d : Répartition par mode de paiement
SELECT
    p.mode_paiement,
    COUNT(*)                             AS nb_transactions,
    SUM(fv.montant_total_fcfa)           AS montant_total_fcfa,
    ROUND(AVG(fv.montant_total_fcfa), 0) AS panier_moyen_fcfa
FROM fait_vente fv
JOIN dim_paiement p ON fv.id_paiement = p.id_paiement
GROUP BY p.mode_paiement
ORDER BY montant_total_fcfa DESC;

-- Synthèse 5e : Performance des fournisseurs
SELECT
    f.nom_fournisseur,
    f.delai_livraison_moyen_j  AS delai_jours,
    f.note_fiabilite           AS note_sur_10,
    COUNT(fa.id_achat)         AS nb_commandes,
    SUM(fa.montant_achat_fcfa) AS volume_achats_fcfa
FROM dim_fournisseur f
LEFT JOIN fait_achat fa ON f.id_fournisseur = fa.id_fournisseur
GROUP BY f.nom_fournisseur, f.delai_livraison_moyen_j, f.note_fiabilite
ORDER BY note_fiabilite DESC;

-- Synthèse 5f : Alertes stock — produits en rupture ou critique
SELECT
    dp.nom_produit,
    b.ville,
    fs.quantite_disponible,
    fs.seuil_reappro,
    fs.statut_stock,
    t.date_complete AS date_inventaire
FROM fait_stock fs
JOIN dim_produit  dp ON fs.id_produit  = dp.id_produit
JOIN dim_boutique b  ON fs.id_boutique = b.id_boutique
JOIN dim_temps    t  ON fs.id_temps    = t.id_temps
WHERE fs.statut_stock IN ('Rupture', 'Critique')
ORDER BY fs.statut_stock, b.ville, dp.nom_produit;


-- ============================================================
-- BLOC 6 — RAPPORT FINAL DE VALIDATION ETL
-- ============================================================
--  Ce bloc génère un résumé en une seule requête.
--  Si tout est correct, tous les indicateurs affichent OK.
-- ============================================================

SELECT
    'Total transactions FAIT_VENTE'   AS indicateur,
    COUNT(*)::TEXT                    AS valeur,
    CASE WHEN COUNT(*) = 68 THEN '✅ OK' ELSE '❌ ANOMALIE' END AS statut
FROM fait_vente

UNION ALL

SELECT
    'Bénéfices négatifs',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM fait_vente WHERE benefice_fcfa < 0

UNION ALL

SELECT
    'Erreurs calcul montant_total',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM fait_vente
WHERE ABS(montant_total_fcfa - (quantite_vendue * prix_unitaire_fcfa)) > 0.01

UNION ALL

SELECT
    'Erreurs calcul bénéfice',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM fait_vente fv
JOIN dim_produit dp ON fv.id_produit = dp.id_produit
WHERE ABS(fv.benefice_fcfa - (fv.montant_total_fcfa - (fv.quantite_vendue * dp.cout_achat_fcfa) - fv.remise_fcfa)) > 0.01

UNION ALL

SELECT
    'Téléphones mal formatés',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM dim_client WHERE telephone NOT LIKE '+237%'

UNION ALL

SELECT
    'Produits sans marge positive',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM dim_produit WHERE prix_unitaire_fcfa <= cout_achat_fcfa

UNION ALL

SELECT
    'Vendeurs sans boutique valide',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 0 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM dim_vendeur dv
LEFT JOIN dim_boutique db ON dv.id_boutique = db.id_boutique
WHERE db.id_boutique IS NULL

UNION ALL

SELECT
    'Couverture temporelle (jours)',
    COUNT(*)::TEXT,
    CASE WHEN COUNT(*) = 182 THEN '✅ OK' ELSE '❌ ANOMALIE' END
FROM dim_temps;

-- ============================================================
-- FIN DU SCRIPT 03 — VALIDATION ETL
-- Auteur   : Membre 3 — IAR418
-- Suivant  : 04_olap_queries.sql (Membre 5)
-- ============================================================
