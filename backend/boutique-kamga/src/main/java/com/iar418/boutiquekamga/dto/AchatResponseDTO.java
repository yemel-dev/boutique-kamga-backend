package com.iar418.boutiquekamga.dto;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AchatResponseDTO {
    private Integer idAchat;
    private String nomFournisseur;
    private String nomProduit;
    private LocalDate dateCommande;
    private Integer quantiteCommandee;
    private BigDecimal montantAchatFcfa;
    private LocalDate dateLivraisonEffective;
    private Integer delaiLivraisonJours;
}