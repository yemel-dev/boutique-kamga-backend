package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.repository.projection.*;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;
import com.iar418.boutiquekamga.entity.FaitVente;
import java.util.List;

public interface OlapRepository extends Repository<FaitVente, Integer> {

    // ── KPI 1 — Produits les plus vendus ────────────────────────
    @Query(value = """
        SELECT p.nom_produit AS nomProduit, SUM(f.quantite_vendue) AS quantiteTotale
        FROM fait_vente f
        JOIN dim_produit p ON f.id_produit = p.id_produit
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY p.nom_produit
        ORDER BY quantiteTotale DESC
        LIMIT 10
        """, nativeQuery = true)
    List<ProduitPlusVenduProjection> kpi1ProduitsPlusVendus(@Param("idBoutique") Integer idBoutique);

    // ── KPI 2 — Chiffre d'affaires mensuel / trimestriel ────────
    @Query(value = """
        SELECT t.annee AS annee, t.mois AS mois, t.nom_mois AS nomMois, t.trimestre AS trimestre,
               SUM(f.montant_total_fcfa) AS chiffreAffaires
        FROM fait_vente f
        JOIN dim_temps t ON f.id_temps = t.id_temps
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY t.annee, t.mois, t.nom_mois, t.trimestre
        ORDER BY t.annee, t.mois
        """, nativeQuery = true)
    List<ChiffreAffairesPeriodeProjection> kpi2ChiffreAffairesMensuel(@Param("idBoutique") Integer idBoutique);

    // ── KPI 3 — Panier moyen par client ─────────────────────────
    @Query(value = """
        SELECT c.nom_client AS nomClient,
               ROUND(AVG(f.montant_total_fcfa), 2) AS panierMoyen,
               COUNT(f.id_vente) AS nbAchats
        FROM fait_vente f
        JOIN dim_client c ON f.id_client = c.id_client
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY c.nom_client
        ORDER BY panierMoyen DESC
        LIMIT 10
        """, nativeQuery = true)
    List<PanierMoyenClientProjection> kpi3PanierMoyenParClient(@Param("idBoutique") Integer idBoutique);

    // ── KPI 4 — Marge bénéficiaire par produit ──────────────────
    @Query(value = """
        SELECT p.nom_produit AS nomProduit,
               SUM(f.benefice_fcfa) AS beneficeTotal,
               ROUND(SUM(f.benefice_fcfa) / NULLIF(SUM(f.montant_total_fcfa), 0) * 100, 2) AS margePct
        FROM fait_vente f
        JOIN dim_produit p ON f.id_produit = p.id_produit
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY p.nom_produit
        ORDER BY beneficeTotal DESC
        LIMIT 10
        """, nativeQuery = true)
    List<MargeProduitProjection> kpi4MargeParProduit(@Param("idBoutique") Integer idBoutique);

    // ── KPI 5 — Performance par boutique (SANS FILTRE) ──────────
    @Query(value = """
        SELECT b.ville AS ville, b.nom_boutique AS nomBoutique,
               SUM(f.montant_total_fcfa) AS chiffreAffaires,
               COUNT(f.id_vente) AS nbVentes
        FROM fait_vente f
        JOIN dim_boutique b ON f.id_boutique = b.id_boutique
        GROUP BY b.ville, b.nom_boutique
        ORDER BY chiffreAffaires DESC
        """, nativeQuery = true)
    List<PerformanceBoutiqueProjection> kpi5PerformanceParBoutique();

    // ── KPI 6 — Fournisseurs les plus fiables (SANS FILTRE) ─────
    @Query(value = """
        SELECT fo.nom_fournisseur AS nomFournisseur, fo.delai_livraison_moyen_j AS delaiLivraisonMoyenJ,
               fo.note_fiabilite AS noteFiabilite,
               COUNT(a.id_achat) AS nbCommandes,
               SUM(a.montant_achat_fcfa) AS volumeAffaires
        FROM fait_achat a
        JOIN dim_fournisseur fo ON a.id_fournisseur = fo.id_fournisseur
        GROUP BY fo.nom_fournisseur, fo.delai_livraison_moyen_j, fo.note_fiabilite
        ORDER BY fo.note_fiabilite DESC
        """, nativeQuery = true)
    List<FournisseurFiableProjection> kpi6FournisseursFiables();

    // ── KPI 7 — Taux de rotation des stocks ─────────────────────
    @Query(value = """
        WITH ventes_produit AS (
            SELECT id_produit, SUM(quantite_vendue) AS quantite_vendue_totale
            FROM fait_vente
            WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR id_boutique = CAST(:idBoutique AS INTEGER))
            GROUP BY id_produit
        ),
        stock_produit AS (
            SELECT id_produit, ROUND(AVG(quantite_disponible), 2) AS stock_moyen
            FROM fait_stock
            WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR id_boutique = CAST(:idBoutique AS INTEGER))
            GROUP BY id_produit
        )
        SELECT p.nom_produit AS nomProduit,
               v.quantite_vendue_totale AS quantiteVendueTotale,
               s.stock_moyen AS stockMoyen,
               ROUND(v.quantite_vendue_totale::numeric / NULLIF(s.stock_moyen, 0), 2) AS tauxRotation
        FROM dim_produit p
        LEFT JOIN ventes_produit v ON v.id_produit = p.id_produit
        LEFT JOIN stock_produit s ON s.id_produit = p.id_produit
        ORDER BY tauxRotation DESC NULLS LAST
        """, nativeQuery = true)
    List<TauxRotationStockProjection> kpi7TauxRotationStocks(@Param("idBoutique") Integer idBoutique);

    // ── KPI 8 — Ventes par saison camerounaise ──────────────────
    @Query(value = """
        SELECT t.saison_camerounaise AS saisonCamerounaise,
               SUM(f.montant_total_fcfa) AS chiffreAffaires,
               COUNT(f.id_vente) AS nbVentes
        FROM fait_vente f
        JOIN dim_temps t ON f.id_temps = t.id_temps
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY t.saison_camerounaise
        ORDER BY chiffreAffaires DESC
        """, nativeQuery = true)
    List<VenteSaisonProjection> kpi8VentesParSaison(@Param("idBoutique") Integer idBoutique);

    // ── KPI 9 — Clients les plus fidèles ────────────────────────
    @Query(value = """
        SELECT c.nom_client AS nomClient, c.type_client AS typeClient,
               COUNT(f.id_vente) AS nbAchats,
               SUM(f.montant_total_fcfa) AS totalAchats
        FROM fait_vente f
        JOIN dim_client c ON f.id_client = c.id_client
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY c.nom_client, c.type_client
        ORDER BY nbAchats DESC
        LIMIT 10
        """, nativeQuery = true)
    List<ClientFideleProjection> kpi9ClientsFideles(@Param("idBoutique") Integer idBoutique);

    // ── KPI 10 — Valeur vie client (CLV) ────────────────────────
    @Query(value = """
        SELECT c.nom_client AS nomClient, c.type_client AS typeClient,
               SUM(f.montant_total_fcfa) AS clv
        FROM fait_vente f
        JOIN dim_client c ON f.id_client = c.id_client
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY c.nom_client, c.type_client
        ORDER BY clv DESC
        LIMIT 10
        """, nativeQuery = true)
    List<ClvClientProjection> kpi10ValeurVieClient(@Param("idBoutique") Integer idBoutique);

    // ── KPI 11 — Ventes par mode de paiement ────────────────────
    @Query(value = """
        SELECT pay.mode_paiement AS modePaiement,
               COUNT(f.id_vente) AS nbTransactions,
               SUM(f.montant_total_fcfa) AS chiffreAffaires
        FROM fait_vente f
        JOIN dim_paiement pay ON f.id_paiement = pay.id_paiement
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR f.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY pay.mode_paiement
        ORDER BY chiffreAffaires DESC
        """, nativeQuery = true)
    List<VenteModePaiementProjection> kpi11VentesParModePaiement(@Param("idBoutique") Integer idBoutique);

    // ── KPI 12 — Taux de rupture de stock par produit ───────────
    @Query(value = """
        SELECT p.nom_produit AS nomProduit,
               COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') AS nbRuptures,
               COUNT(*) AS nbRelevesStock,
               ROUND(100.0 * COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') / COUNT(*), 1) AS tauxRupturePct
        FROM fait_stock s
        JOIN dim_produit p ON s.id_produit = p.id_produit
        WHERE (CAST(:idBoutique AS INTEGER) IS NULL OR s.id_boutique = CAST(:idBoutique AS INTEGER))
        GROUP BY p.nom_produit
        HAVING COUNT(*) FILTER (WHERE s.statut_stock = 'Rupture') > 0
        ORDER BY tauxRupturePct DESC
        """, nativeQuery = true)
    List<TauxRuptureStockProjection> kpi12TauxRuptureStock(@Param("idBoutique") Integer idBoutique);
}