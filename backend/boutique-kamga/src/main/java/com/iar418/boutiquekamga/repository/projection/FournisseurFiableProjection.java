package com.iar418.boutiquekamga.repository.projection;

/** KPI 6 — Fournisseurs les plus fiables */
public interface FournisseurFiableProjection {
    String getNomFournisseur();
    Integer getDelaiLivraisonMoyenJ();
    java.math.BigDecimal getNoteFiabilite();
    Long getNbCommandes();
    java.math.BigDecimal getVolumeAffaires();
}
