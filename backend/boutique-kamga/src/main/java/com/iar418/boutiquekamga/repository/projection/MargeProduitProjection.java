package com.iar418.boutiquekamga.repository.projection;

/** KPI 4 — Marge bénéficiaire par produit */
public interface MargeProduitProjection {
    String getNomProduit();
    java.math.BigDecimal getBeneficeTotal();
    java.math.BigDecimal getMargePct();
}
