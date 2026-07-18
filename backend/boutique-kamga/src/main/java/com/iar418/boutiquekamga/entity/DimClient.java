package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

/** Profils clients — Table : DIM_CLIENT */
@Entity
@Table(name = "dim_client")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimClient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_client")
    private Integer idClient;

    @Column(name = "nom_client", nullable = false, length = 100)
    private String nomClient;

    @Column(name = "telephone", length = 20)
    private String telephone;

    @Column(name = "quartier", length = 80)
    private String quartier;

    @Column(name = "tranche_age", length = 30)
    private String trancheAge;

    @Column(name = "sexe", length = 10)
    private String sexe;

    @Column(name = "type_client", nullable = false, length = 40)
    private String typeClient;

    @Column(name = "date_inscription", nullable = false)
    private LocalDate dateInscription;
}
