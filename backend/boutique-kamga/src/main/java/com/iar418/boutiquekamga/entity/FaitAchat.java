package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDate;

/** Commandes fournisseurs — Table : FAIT_ACHAT */
@Entity
@Table(name = "fait_achat")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FaitAchat {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_achat")
    private Integer idAchat;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_fournisseur", nullable = false)
    private DimFournisseur fournisseur;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_produit", nullable = false)
    private DimProduit produit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_temps", nullable = false)
    private DimTemps temps;

    @Column(name = "quantite_commandee", nullable = false)
    private Integer quantiteCommandee;

    @Column(name = "montant_achat_fcfa", nullable = false, precision = 12, scale = 2)
    private BigDecimal montantAchatFcfa;

    @Column(name = "date_livraison_effective")
    private LocalDate dateLivraisonEffective;
}
