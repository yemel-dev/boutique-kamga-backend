package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;

/** Catalogue produits — Table : DIM_PRODUIT */
@Entity
@Table(name = "dim_produit")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimProduit {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_produit")
    private Integer idProduit;

    @Column(name = "nom_produit", nullable = false, length = 100)
    private String nomProduit;

    @Column(name = "categorie", nullable = false, length = 50)
    private String categorie;

    @Column(name = "sous_categorie", length = 50)
    private String sousCategorie;

    @Column(name = "prix_unitaire_fcfa", nullable = false, precision = 10, scale = 2)
    private BigDecimal prixUnitaireFcfa;

    @Column(name = "cout_achat_fcfa", nullable = false, precision = 10, scale = 2)
    private BigDecimal coutAchatFcfa;

    @Column(name = "fournisseur_principal", length = 100)
    private String fournisseurPrincipal;
}
