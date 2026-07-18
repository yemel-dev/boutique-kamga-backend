package com.iar418.boutiquekamga.repository.projection;

/** KPI 3 — Panier moyen par client */
public interface PanierMoyenClientProjection {
    String getNomClient();
    java.math.BigDecimal getPanierMoyen();
    Long getNbAchats();
}
