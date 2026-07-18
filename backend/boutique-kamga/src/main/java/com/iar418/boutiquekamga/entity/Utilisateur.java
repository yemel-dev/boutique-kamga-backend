package com.iar418.boutiquekamga.entity;

import jakarta.persistence.*;
import lombok.*;

/**
 * Compte de connexion pour l'authentification JWT.
 * NOTE : cette table n'existe pas dans le schéma en étoile du CDC v3.0
 * (qui ne couvre que les 9 dimensions/faits analytiques). Elle est
 * nécessaire pour Spring Security et a été ajoutée séparément dans
 * sql/02_create_utilisateurs_table.sql, à valider avec le Membre 2.
 * Un utilisateur de rôle VENDEUR peut être lié à sa fiche DIM_VENDEUR
 * pour restreindre la saisie à sa propre boutique.
 */
@Entity
@Table(name = "utilisateur")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Utilisateur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_utilisateur")
    private Integer idUtilisateur;

    @Column(name = "username", nullable = false, unique = true, length = 60)
    private String username;

    @Column(name = "mot_de_passe", nullable = false)
    private String motDePasse;

    @Column(name = "nom_complet", nullable = false, length = 100)
    private String nomComplet;

    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false, length = 20)
    private Role role;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_vendeur")
    private DimVendeur vendeur;

    @Column(name = "actif", nullable = false)
    @Builder.Default
    private Boolean actif = true;
}
