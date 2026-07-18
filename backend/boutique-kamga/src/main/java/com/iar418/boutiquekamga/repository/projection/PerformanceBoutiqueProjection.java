package com.iar418.boutiquekamga.repository.projection;

/** KPI 5 — Performance par boutique */
public interface PerformanceBoutiqueProjection {
    String getVille();
    String getNomBoutique();
    java.math.BigDecimal getChiffreAffaires();
    Long getNbVentes();
}
