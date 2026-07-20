package com.iar418.boutiquekamga.dto;

import lombok.*;

/** Pour peupler le <select> client du formulaire de vente. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ClientDTO {
    private Integer idClient;
    private String nomClient;
    private String typeClient;
    private String telephone;
}