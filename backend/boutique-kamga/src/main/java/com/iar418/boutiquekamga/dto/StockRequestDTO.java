package com.iar418.boutiquekamga.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StockRequestDTO {

    @NotNull(message = "L'identifiant du produit est obligatoire")
    private Integer idProduit;

    @NotNull(message = "L'identifiant de la boutique est obligatoire")
    private Integer idBoutique;

    @NotNull(message = "La date d'inventaire est obligatoire")
    private LocalDate dateInventaire;

    @NotNull(message = "La quantité disponible est obligatoire")
    @Min(value = 0, message = "La quantité disponible ne peut pas être négative")
    private Integer quantiteDisponible;

    @NotNull(message = "Le seuil de réapprovisionnement est obligatoire")
    @Min(value = 0, message = "Le seuil de réapprovisionnement ne peut pas être négatif")
    private Integer seuilReappro;
}