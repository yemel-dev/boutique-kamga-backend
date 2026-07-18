package com.iar418.boutiquekamga.repository.projection;

/** KPI 10 — Valeur vie client (CLV) */
public interface ClvClientProjection {
    String getNomClient();
    String getTypeClient();
    java.math.BigDecimal getClv();
}
