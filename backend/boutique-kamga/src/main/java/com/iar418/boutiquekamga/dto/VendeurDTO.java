package com.iar418.boutiquekamga.dto;

import lombok.*;

/** Pour peupler le <select> vendeur du formulaire de vente. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class VendeurDTO {
    private Integer idVendeur;
    private String nomVendeur;
    private Integer idBoutique;
    private String nomBoutique;
}