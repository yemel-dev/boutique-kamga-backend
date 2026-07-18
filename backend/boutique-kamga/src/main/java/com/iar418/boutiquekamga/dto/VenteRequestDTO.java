package com.iar418.boutiquekamga.dto;

import jakarta.validation.constraints.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * DTO de saisie d'une vente par un vendeur (CDC §3.2.1).
 * Le montant total et le bénéfice sont calculés côté serveur
 * (Règle 2), jamais envoyés par le client.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class VenteRequestDTO {

    @NotNull(message = "Le produit est obligatoire")
    private Integer idProduit;

    @NotNull(message = "La date de vente est obligatoire")
    private LocalDate dateVente;

    @NotNull(message = "La boutique est obligatoire")
    private Integer idBoutique;

    @NotNull(message = "Le fournisseur est obligatoire")
    private Integer idFournisseur;

    @NotNull(message = "Le client est obligatoire")
    private Integer idClient;

    @NotNull(message = "Le vendeur est obligatoire")
    private Integer idVendeur;

    @NotNull(message = "Le mode de paiement est obligatoire")
    private Integer idPaiement;

    @NotNull @Min(value = 1, message = "La quantité doit être positive")
    private Integer quantiteVendue;

    @NotNull @DecimalMin(value = "0.0", inclusive = false, message = "Le prix unitaire doit être positif")
    private BigDecimal prixUnitaireFcfa;

    @DecimalMin(value = "0.0", message = "La remise ne peut pas être négative")
    @Builder.Default
    private BigDecimal remiseFcfa = BigDecimal.ZERO;
}
