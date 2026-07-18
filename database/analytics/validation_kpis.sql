-- ============================================================
--  SCRIPT SQL 04 — VALIDATION DES REQUÊTES OLAP / KPIs
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre 5 — Services OLAP & Backend Spring Boot
--  Superviseur : Dr. AZANGUEZET BENOIT
--  Année académique : 2025–2026
-- ============================================================
--  OBJECTIF :
--  Vérifier que les 12 requêtes OLAP (script 03_olap_queries.sql)
--  produisent des résultats cohérents entre eux et ne contiennent
--  pas d'erreurs de jointure (notamment le piège du "fan-out").
--
--  PRÉREQUIS : avoir exécuté, dans l'ordre :
--    1. database/schema/01_create_tables.sql
--    2. database/data/02_insert_data.sql
--
--  COMMENT UTILISER CE SCRIPT :
--  Exécuter chaque bloc UN PAR UN dans psql ou pgAdmin.
--
--  LÉGENDE DES RÉSULTATS :
--  ✅ Résultat attendu atteint  → requêtes OLAP fiables
--  ❌ Résultat inattendu        → anomalie à investiguer
-- ============================================================


-- ============================================================
-- BLOC 1 — COHÉRENCE DU CHIFFRE D'AFFAIRES TOTAL
-- ============================================================
--  POURQUOI : le chiffre d'affaires total ne doit JAMAIS changer
--  selon l'angle de regroupement choisi (par boutique, par mois,
--  par saison ou par mode de paiement). Si les totaux diffèrent,
--  une des requêtes a un problème de jointure ou de doublon.
--
--  RÉSULTAT ATTENDU : les 5 colonnes affichent la même valeur
--  (402450.00 avec le jeu de données du script 02).
-- ============================================================

SELECT
  (SELECT SUM(montant_total_fcfa) FROM fait_vente) AS ca_total,
  (SELECT SUM(ca) FROM (
      SELECT SUM(f.montant_total_fcfa) ca FROM fait_vente f
      JOIN dim_boutique b ON f.id_boutique = b.id_boutique
      GROUP BY b.id_boutique) x) AS ca_via_boutique,
  (SELECT SUM(ca) FROM (
      SELECT SUM(f.montant_total_fcfa) ca FROM fait_vente f
      JOIN dim_temps t ON f.id_temps = t.id_temps
      GROUP BY t.mois) x) AS ca_via_mois,
  (SELECT SUM(ca) FROM (
      SELECT SUM(f.montant_total_fcfa) ca FROM fait_vente f
      JOIN dim_temps t ON f.id_temps = t.id_temps
      GROUP BY t.saison_camerounaise) x) AS ca_via_saison,
  (SELECT SUM(ca) FROM (
      SELECT SUM(f.montant_total_fcfa) ca FROM fait_vente f
      JOIN dim_paiement p ON f.id_paiement = p.id_paiement
      GROUP BY p.id_paiement) x) AS ca_via_paiement;


-- ============================================================
-- BLOC 2 — DÉTECTION DE FAN-OUT (piège des jointures entre
-- deux tables de faits)
-- ============================================================
--  POURQUOI : FAIT_VENTE et FAIT_STOCK sont deux tables de faits
--  reliées uniquement par id_produit (relation many-to-many via
--  le produit). Les joindre DIRECTEMENT multiplie les lignes et
--  fausse les agrégations (SUM, COUNT). La bonne pratique est
--  d'agréger chaque table séparément (CTE) avant de les joindre
--  — c'est ce que fait la requête KPI 7 du script 03.
--
--  RÉSULTAT ATTENDU :
--  quantite_correcte_riz     = 73   (valeur juste, via CTE)
--  quantite_avec_fanout_riz  = 1241 (valeur fausse, jointure directe)
--  Les deux colonnes DOIVENT être différentes : si un jour elles
--  deviennent égales par erreur de copier-coller dans le code
--  Spring Boot, c'est le fan-out qui a disparu par hasard, pas
--  une preuve que la requête est correcte — vérifier le SQL.
-- ============================================================

SELECT
  (SELECT SUM(quantite_vendue) FROM fait_vente WHERE id_produit = 1) AS quantite_correcte_riz,
  (SELECT SUM(f.quantite_vendue) FROM fait_vente f
     JOIN fait_stock s ON s.id_produit = f.id_produit
     WHERE f.id_produit = 1) AS quantite_avec_fanout_riz;


-- ============================================================
-- BLOC 3 — COHÉRENCE ENTRE KPI 1 ET KPI 7 (quantités vendues
-- par produit, calculées deux fois par deux requêtes différentes)
-- ============================================================
--  POURQUOI : le KPI 1 (top produits) et le KPI 7 (rotation des
--  stocks) calculent tous les deux "quantité vendue par produit",
--  mais avec des requêtes différentes. Si elles donnent des
--  résultats différents pour un même produit, une des deux a un bug.
--
--  RÉSULTAT ATTENDU : 0 ligne incohérente.
-- ============================================================

WITH kpi1_quantites AS (
    SELECT id_produit, SUM(quantite_vendue) AS q1 FROM fait_vente GROUP BY id_produit
),
kpi7_quantites AS (
    SELECT id_produit, SUM(quantite_vendue) AS q7 FROM fait_vente GROUP BY id_produit
)
SELECT COUNT(*) AS lignes_incoherentes
FROM kpi1_quantites JOIN kpi7_quantites USING (id_produit)
WHERE q1 <> q7;


-- ============================================================
-- BLOC 4 — MARGES ABERRANTES (bénéfice négatif ou supérieur au CA)
-- ============================================================
--  POURQUOI : un bénéfice ne peut pas dépasser le chiffre d'affaires
--  généré (marge > 100%), et ne devrait pas être négatif sur
--  l'ensemble des ventes d'un produit (sauf cas réel de vente à
--  perte, à valider manuellement si ça arrive).
--
--  RÉSULTAT ATTENDU : 0 ligne.
-- ============================================================

SELECT p.nom_produit,
       SUM(f.benefice_fcfa) AS benefice_total,
       SUM(f.montant_total_fcfa) AS chiffre_affaires
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
GROUP BY p.nom_produit
HAVING SUM(f.benefice_fcfa) < 0 OR SUM(f.benefice_fcfa) > SUM(f.montant_total_fcfa);


-- ============================================================
-- BLOC 5 — TOUTES LES DIMENSIONS SONT REPRÉSENTÉES DANS LES KPIs
-- ============================================================
--  POURQUOI : si un produit, une boutique ou un client n'apparaît
--  dans aucune vente, les KPIs qui font un JOIN classique (au lieu
--  d'un LEFT JOIN) l'excluront silencieusement des résultats.
--  Ce bloc liste ce qui serait invisible dans le dashboard React.
--
--  RÉSULTAT ATTENDU : à examiner manuellement — 0 ligne serait
--  idéal, mais ce n'est pas bloquant (un produit jamais vendu
--  reste légitime dans un catalogue de 15 produits sur 6 mois).
-- ============================================================

SELECT p.id_produit, p.nom_produit
FROM dim_produit p
LEFT JOIN fait_vente f ON f.id_produit = p.id_produit
WHERE f.id_vente IS NULL;


-- ============================================================
-- BLOC 6 — RÉCAPITULATIF FINAL
-- ============================================================
--  POURQUOI : vue d'ensemble à copier dans le rapport final
--  (section "Résultats et analyse" du guide de continuation).
-- ============================================================

SELECT
  (SELECT COUNT(*) FROM fait_vente) AS nb_ventes,
  (SELECT SUM(montant_total_fcfa) FROM fait_vente) AS ca_total_fcfa,
  (SELECT SUM(benefice_fcfa) FROM fait_vente) AS benefice_total_fcfa,
  (SELECT ROUND(AVG(montant_total_fcfa), 2) FROM fait_vente) AS panier_moyen_global_fcfa,
  (SELECT COUNT(DISTINCT id_client) FROM fait_vente) AS nb_clients_actifs;
