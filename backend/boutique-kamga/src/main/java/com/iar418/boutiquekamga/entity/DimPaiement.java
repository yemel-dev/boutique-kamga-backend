package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;

/** Modes de paiement — Table : DIM_PAIEMENT */
@Entity
@Table(name = "dim_paiement")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DimPaiement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_paiement")
    private Integer idPaiement;

    @Column(name = "mode_paiement", nullable = false, unique = true, length = 50)
    private String modePaiement;

    @Column(name = "statut_paiement", nullable = false, length = 20)
    private String statutPaiement;

    @Column(name = "devise", nullable = false, length = 10)
    private String devise;
}
