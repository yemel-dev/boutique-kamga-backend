package com.iar418.boutiquekamga.dto;

import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDate;

/** DTO de restitution d'une vente (utilisé par le dashboard React). */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class VenteResponseDTO {
    private Integer idVente;
    private String nomProduit;
    private LocalDate dateVente;
    private String nomBoutique;
    private String nomFournisseur;
    private String nomClient;
    private String nomVendeur;
    private String modePaiement;
    private Integer quantiteVendue;
    private BigDecimal prixUnitaireFcfa;
    private BigDecimal montantTotalFcfa;
    private BigDecimal remiseFcfa;
    private BigDecimal beneficeFcfa;
}
