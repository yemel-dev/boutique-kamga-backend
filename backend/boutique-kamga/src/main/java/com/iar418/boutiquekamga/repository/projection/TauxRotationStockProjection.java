package com.iar418.boutiquekamga.repository.projection;

/** KPI 7 — Taux de rotation des stocks */
public interface TauxRotationStockProjection {
    String getNomProduit();
    Long getQuantiteVendueTotale();
    java.math.BigDecimal getStockMoyen();
    java.math.BigDecimal getTauxRotation();
}
