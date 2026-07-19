package com.iar418.boutiquekamga.dto;

import lombok.*;

import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StockResponseDTO {
    private Integer idStock;
    private String nomProduit;
    private String nomBoutique;
    private LocalDate dateInventaire;
    private Integer quantiteDisponible;
    private Integer seuilReappro;
    private String statutStock;
}