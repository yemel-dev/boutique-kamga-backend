package com.iar418.boutiquekamga.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AchatRequestDTO {

    @NotNull(message = "L'identifiant du fournisseur est obligatoire")
    private Integer idFournisseur;

    @NotNull(message = "L'identifiant du produit est obligatoire")
    private Integer idProduit;

    @NotNull(message = "La date de commande est obligatoire")
    private LocalDate dateCommande;

    @NotNull(message = "La quantité commandée est obligatoire")
    @Min(value = 1, message = "La quantité commandée doit être positive")
    private Integer quantiteCommandee;

    @NotNull(message = "Le montant de l'achat est obligatoire")
    @DecimalMin(value = "0.0", inclusive = false, message = "Le montant doit être positif")
    private BigDecimal montantAchatFcfa;

    /** Optionnel : renseigné plus tard via /achats/{id}/livraison */
    private LocalDate dateLivraisonEffective;
}