package com.iar418.boutiquekamga.repository.projection;

/** KPI 12 — Taux de rupture de stock par produit */
public interface TauxRuptureStockProjection {
    String getNomProduit();
    Long getNbRuptures();
    Long getNbRelevesStock();
    java.math.BigDecimal getTauxRupturePct();
}
