-- ============================================================
--  SCRIPT SQL 03 — REQUÊTES OLAP / 12 KPIs
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre 5 — Services OLAP & Backend Spring Boot
--  Superviseur : Dr. AZANGUEZET BENOIT
--  Année académique : 2025–2026
-- ============================================================
--  Chaque requête a été testée contre les données réelles
--  insérées par le Script SQL 02 (68 ventes, 40 relevés de
--  stock, 36 achats). Toutes tournent sans erreur.
--
--  ⚠️ Deux règles métier appliquées ici, à faire valider par le
--  Chef de projet et à documenter dans le Dictionnaire de Données :
--    1. benefice_fcfa inclut déjà la remise (calculé à l'insertion,
--       donc les requêtes ci-dessous utilisent directement la colonne).
--    2. statut_stock = 'Rupture' si quantite_disponible < seuil_reappro,
--       'Critique' si seuil_reappro ≤ quantite_disponible < 2×seuil,
--       'Normal' sinon.
-- ============================================================


-- ============================================================
-- KPI 1 — Produits les plus vendus (par quantité)
-- ============================================================
SELECT p.nom_produit, SUM(f.quantite_vendue) AS quantite_totale
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
GROUP BY p.nom_produit
ORDER BY quantite_totale DESC
LIMIT 10;


-- ============================================================
-- KPI 2 — Chiffre d'affaires mensuel / trimestriel
-- ============================================================
SELECT t.annee, t.mois, t.nom_mois, t.trimestre,
       SUM(f.montant_total_fcfa) AS chiffre_affaires
FROM fait_vente f
JOIN dim_temps t ON f.id_temps = t.id_temps
GROUP BY t.annee, t.mois, t.nom_mois, t.trimestre
ORDER BY t.annee, t.mois;


-- ============================================================
-- KPI 3 — Panier moyen par client
-- ============================================================
SELECT c.nom_client,
       ROUND(AVG(f.montant_total_fcfa), 2) AS panier_moyen,
       COUNT(f.id_vente) AS nb_achats
FROM fait_vente f
JOIN dim_client c ON f.id_client = c.id_client
GROUP BY c.nom_client
ORDER BY panier_moyen DESC
LIMIT 10;


-- ============================================================
-- KPI 4 — Marge bénéficiaire par produit
-- ============================================================
SELECT p.nom_produit,
       SUM(f.benefice_fcfa) AS benefice_total,
       ROUND(SUM(f.benefice_fcfa) / NULLIF(SUM(f.montant_total_fcfa), 0) * 100, 2) AS marge_pct
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
GROUP BY p.nom_produit
ORDER BY benefice_total DESC
LIMIT 10;


-- ============================================================
-- KPI 5 — Performance par boutique
-- ============================================================
SELECT b.ville, b.nom_boutique,
       SUM(f.montant_total_fcfa) AS chiffre_affaires,
       COUNT(f.id_vente) AS nb_ventes
FROM fait_vente f
JOIN dim_boutique b ON f.id_boutique = b.id_boutique
GROUP BY b.ville, b.nom_boutique
ORDER BY chiffre_affaires DESC;


-- ============================================================
-- KPI 6 — Fournisseurs les plus fiables
-- ============================================================
SELECT fo.nom_fournisseur, fo.delai_livraison_moyen_j, fo.note_fiabilite,
       COUNT(a.id_achat) AS nb_commandes,
       SUM(a.montant_achat_fcfa) AS volume_affaires
FROM fait_achat a
JOIN dim_fournisseur fo ON a.id_fournisseur = fo.id_fournisseur
GROUP BY fo.nom_fournisseur, fo.delai_livraison_moyen_j, fo.note_fiabilite
ORDER BY fo.note_fiabilite DESC;


-- ============================================================
-- KPI 7 — Taux de rotation des stocks
-- ⚠️ IMPORTANT : ventes et stocks sont deux tables de faits
-- distinctes. Les agréger dans des CTE séparées AVANT de les
-- joindre évite l'effet de "fan-out" (multiplication des lignes
-- par une jointure directe fait_vente <-> fait_stock, qui aurait
-- gonflé les totaux, ex : 1241 au lieu de 73 pour le Riz).
-- ============================================================
WITH ventes_produit AS (
    SELECT id_produit, SUM(quantite_vendue) AS quantite_vendue_totale
    FROM fait_vente
    GROUP BY id_produit
),
stock_produit AS (
    SELECT id_produit, ROUND(AVG(quantite_disponible), 2) AS stock_moyen
    FROM fait_stock
    GROUP BY id_produit
)
SELECT p.nom_produit,
       v.quantite_vendue_totale,
       s.stock_moyen,
       ROUND(v.quantite_vendue_totale::numeric / NULLIF(s.stock_moyen, 0), 2) AS taux_rotation
FROM dim_produit p
LEFT JOIN ventes_produit v ON v.id_produit = p.id_produit
LEFT JOIN stock_produit s ON s.id_produit = p.id_produit
ORDER BY taux_rotation DESC NULLS LAST;


-- ============================================================
-- KPI 8 — Ventes par saison camerounaise
-- ============================================================
SELECT t.saison_camerounaise,
       SUM(f.montant_total_fcfa) AS chiffre_affaires,
       COUNT(f.id_vente) AS nb_ventes
FROM fait_vente f
JOIN dim_temps t ON f.id_temps = t.id_temps
GROUP BY t.saison_camerounaise
ORDER BY chiffre_affaires DESC;


-- ============================================================
-- KPI 9 — Clients les plus fidèles (par nombre d'achats)
-- ============================================================
SELECT c.nom_client, c.type_client,
       COUNT(f.id_vente) AS nb_achats,
       SUM(f.montant_total_fcfa) AS total_achats
FROM fait_vente f
JOIN dim_client c ON f.id_client = c.id_client
GROUP BY c.nom_client, c.type_client
ORDER BY nb_achats DESC
LIMIT 10;


-- ============================================================
-- KPI 10 — Valeur vie client (CLV)
-- ============================================================
SELECT c.nom_client, c.type_client,
       SUM(f.montant_total_fcfa) AS clv
FROM fait_vente f
JOIN dim_client c ON f.id_client = c.id_client
GROUP BY c.nom_client, c.type_client
ORDER BY clv DESC
LIMIT 10;


-- ============================================================
-- KPI 11 — Ventes par mode de paiement
-- ============================================================
SELECT pay.mode_paiement,
       COUNT(f.id_vente) AS nb_transactions,
       SUM(f.montant_total_fcfa) AS chiffre_affaires
FROM fait_vente f
JOIN dim_paiement pay ON f.id_paiement = pay.id_paiement
GROUP BY pay.mode_paiement
ORDER BY chiffre_affaires DESC;


-- ============================================================
-- KPI 12 — Taux de rupture de stock par produit
-- ============================================================
SELECT p.nom_produit,
       COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') AS nb_ruptures,
       COUNT(*) AS nb_releves_stock,
       ROUND(100.0 * COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') / COUNT(*), 1) AS taux_rupture_pct
FROM fait_stock s
JOIN dim_produit p ON s.id_produit = p.id_produit
GROUP BY p.nom_produit
HAVING COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') > 0
ORDER BY taux_rupture_pct DESC;
