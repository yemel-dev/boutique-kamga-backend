package com.iar418.boutiquekamga.repository.projection;

/** KPI 2 — Chiffre d'affaires mensuel / trimestriel */
public interface ChiffreAffairesPeriodeProjection {
    Integer getAnnee();
    Integer getMois();
    String getNomMois();
    String getTrimestre();
    java.math.BigDecimal getChiffreAffaires();
}
