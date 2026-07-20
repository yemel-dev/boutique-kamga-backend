package com.iar418.boutiquekamga.dto;

import lombok.*;

/** Pour peupler le <select> mode de paiement du formulaire de vente. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ModePaiementDTO {
    private Integer idPaiement;
    private String modePaiement;
}