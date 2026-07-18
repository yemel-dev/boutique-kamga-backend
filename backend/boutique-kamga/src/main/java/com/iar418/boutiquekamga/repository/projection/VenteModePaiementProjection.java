package com.iar418.boutiquekamga.repository.projection;

/** KPI 11 — Ventes par mode de paiement */
public interface VenteModePaiementProjection {
    String getModePaiement();
    Long getNbTransactions();
    java.math.BigDecimal getChiffreAffaires();
}
