package com.iar418.boutiquekamga.dto;

import lombok.*;

/** Pour peupler le <select> fournisseur des formulaires vente/achat. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class FournisseurDTO {
    private Integer idFournisseur;
    private String nomFournisseur;
    private String ville;
}