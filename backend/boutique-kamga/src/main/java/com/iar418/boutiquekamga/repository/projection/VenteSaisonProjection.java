package com.iar418.boutiquekamga.repository.projection;

/** KPI 8 — Ventes par saison camerounaise */
public interface VenteSaisonProjection {
    String getSaisonCamerounaise();
    java.math.BigDecimal getChiffreAffaires();
    Long getNbVentes();
}
