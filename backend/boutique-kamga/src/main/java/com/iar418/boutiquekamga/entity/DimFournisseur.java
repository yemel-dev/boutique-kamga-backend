package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;

/** Fournisseurs — Table : DIM_FOURNISSEUR */
@Entity
@Table(name = "dim_fournisseur")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimFournisseur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_fournisseur")
    private Integer idFournisseur;

    @Column(name = "nom_fournisseur", nullable = false, length = 100)
    private String nomFournisseur;

    @Column(name = "ville", nullable = false, length = 50)
    private String ville;

    @Column(name = "telephone", length = 20)
    private String telephone;

    @Column(name = "delai_livraison_moyen_j", nullable = false)
    private Integer delaiLivraisonMoyenJ;

    @Column(name = "note_fiabilite", nullable = false, precision = 3, scale = 1)
    private BigDecimal noteFiabilite;
}
