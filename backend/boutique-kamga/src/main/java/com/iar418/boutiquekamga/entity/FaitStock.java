package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;

/** Niveaux de stock — Table : FAIT_STOCK */
@Entity
@Table(name = "fait_stock")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FaitStock {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_stock")
    private Integer idStock;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_produit", nullable = false)
    private DimProduit produit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_boutique", nullable = false)
    private DimBoutique boutique;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_temps", nullable = false)
    private DimTemps temps;

    @Column(name = "quantite_disponible", nullable = false)
    private Integer quantiteDisponible;

    @Column(name = "seuil_reappro", nullable = false)
    private Integer seuilReappro;

    @Column(name = "statut_stock", nullable = false, length = 20)
    private String statutStock;
}
