package com.iar418.boutiquekamga.repository.projection;

/** KPI 1 — Produits les plus vendus */
public interface ProduitPlusVenduProjection {
    String getNomProduit();
    Long getQuantiteTotale();
}
