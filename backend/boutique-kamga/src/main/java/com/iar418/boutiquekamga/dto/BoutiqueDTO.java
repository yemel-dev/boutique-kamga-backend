package com.iar418.boutiquekamga.dto;

import lombok.*;

/** Pour peupler le <select> boutique des formulaires. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class BoutiqueDTO {
    private Integer idBoutique;
    private String nomBoutique;
    private String ville;
    private String quartier;
}