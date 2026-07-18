package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;

/**
 * Table de faits PRINCIPALE — chaque transaction de vente.
 * Table : FAIT_VENTE (14 colonnes, 7 FK vers les dimensions)
 * Règle 2 : benefice_fcfa = montant_total_fcfa - (quantite_vendue x cout_achat_fcfa)
 */
@Entity
@Table(name = "fait_vente")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FaitVente {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_vente")
    private Integer idVente;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_produit", nullable = false)
    private DimProduit produit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_temps", nullable = false)
    private DimTemps temps;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_boutique", nullable = false)
    private DimBoutique boutique;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_fournisseur", nullable = false)
    private DimFournisseur fournisseur;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_client", nullable = false)
    private DimClient client;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_vendeur", nullable = false)
    private DimVendeur vendeur;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_paiement", nullable = false)
    private DimPaiement paiement;

    @Column(name = "quantite_vendue", nullable = false)
    private Integer quantiteVendue;

    @Column(name = "prix_unitaire_fcfa", nullable = false, precision = 10, scale = 2)
    private BigDecimal prixUnitaireFcfa;

    @Column(name = "montant_total_fcfa", nullable = false, precision = 12, scale = 2)
    private BigDecimal montantTotalFcfa;

    @Column(name = "remise_fcfa", nullable = false, precision = 10, scale = 2)
    @Builder.Default
    private BigDecimal remiseFcfa = BigDecimal.ZERO;

    @Column(name = "benefice_fcfa", nullable = false, precision = 12, scale = 2)
    private BigDecimal beneficeFcfa;

    @Column(name = "nb_transactions", nullable = false)
    @Builder.Default
    private Integer nbTransactions = 1;
}
