package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

/** Vendeurs — 1 par boutique (Règle 3) — Table : DIM_VENDEUR */
@Entity
@Table(name = "dim_vendeur")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimVendeur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_vendeur")
    private Integer idVendeur;

    @Column(name = "nom_vendeur", nullable = false, length = 100)
    private String nomVendeur;

    @Column(name = "telephone", length = 20)
    private String telephone;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_boutique", nullable = false)
    private DimBoutique boutique;

    @Column(name = "date_embauche", nullable = false)
    private LocalDate dateEmbauche;

    @Column(name = "statut", nullable = false, length = 20)
    private String statut;
}
