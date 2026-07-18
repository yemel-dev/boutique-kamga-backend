package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;

/** Les 3 boutiques de M. Kamga Jean — Table : DIM_BOUTIQUE */
@Entity
@Table(name = "dim_boutique")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimBoutique {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_boutique")
    private Integer idBoutique;

    @Column(name = "nom_boutique", nullable = false, length = 100)
    private String nomBoutique;

    @Column(name = "quartier", nullable = false, length = 80)
    private String quartier;

    @Column(name = "ville", nullable = false, length = 50)
    private String ville;

    @Column(name = "region", nullable = false, length = 50)
    private String region;

    @Column(name = "manager", nullable = false, length = 100)
    private String manager;
}
