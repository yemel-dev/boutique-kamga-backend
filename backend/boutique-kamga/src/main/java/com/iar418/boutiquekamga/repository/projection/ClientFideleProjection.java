package com.iar418.boutiquekamga.repository.projection;

/** KPI 9 — Clients les plus fidèles */
public interface ClientFideleProjection {
    String getNomClient();
    String getTypeClient();
    Long getNbAchats();
    java.math.BigDecimal getTotalAchats();
}
