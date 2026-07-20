package com.iar418.boutiquekamga.dto;

import lombok.*;
import java.math.BigDecimal;

/** Pour peupler le <select> produit des formulaires vente/achat/stock. */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ProduitDTO {
    private Integer idProduit;
    private String nomProduit;
    private String categorie;
    private String sousCategorie;
    private BigDecimal prixUnitaireFcfa;
    private BigDecimal coutAchatFcfa;
}