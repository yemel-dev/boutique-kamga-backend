package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

/**
 * Dimension temporelle — 182 jours (Jan-Juin 2024).
 * Table : DIM_TEMPS
 */
@Entity
@Table(name = "dim_temps")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimTemps {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_temps")
    private Integer idTemps;

    @Column(name = "date_complete", nullable = false, unique = true)
    private LocalDate dateComplete;

    @Column(name = "jour", nullable = false)
    private Integer jour;

    @Column(name = "semaine", nullable = false)
    private Integer semaine;

    @Column(name = "mois", nullable = false)
    private Integer mois;

    @Column(name = "nom_mois", nullable = false, length = 20)
    private String nomMois;

    @Column(name = "trimestre", nullable = false, length = 10)
    private String trimestre;

    @Column(name = "annee", nullable = false)
    private Integer annee;

    @Column(name = "saison_camerounaise", nullable = false, length = 30)
    private String saisonCamerounaise;
}
