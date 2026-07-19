package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.AchatRequestDTO;
import com.iar418.boutiquekamga.dto.AchatResponseDTO;
import com.iar418.boutiquekamga.entity.*;
import com.iar418.boutiquekamga.repository.*;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Tests unitaires de AchatService — vérifie le calcul du délai
 * de livraison (utilisé pour le KPI "Fournisseurs les plus fiables", CDC §6).
 * Membre 4/5 — Backend Spring Boot.
 */
@ExtendWith(MockitoExtension.class)
class AchatServiceTest {

    @Mock private FaitAchatRepository achatRepository;
    @Mock private DimFournisseurRepository fournisseurRepository;
    @Mock private DimProduitRepository produitRepository;
    @Mock private DimTempsRepository tempsRepository;

    @InjectMocks
    private AchatService achatService;

    @BeforeEach
    void setUp() {
        DimFournisseur fournisseur = DimFournisseur.builder().idFournisseur(1).nomFournisseur("Fournisseur A").build();
        DimProduit produit = DimProduit.builder().idProduit(1).nomProduit("Huile 5L").build();
        DimTemps temps = DimTemps.builder().idTemps(1).dateComplete(LocalDate.of(2026, 7, 1)).build();

        when(fournisseurRepository.findById(1)).thenReturn(Optional.of(fournisseur));
        when(produitRepository.findById(1)).thenReturn(Optional.of(produit));
        when(tempsRepository.findByDateComplete(LocalDate.of(2026, 7, 1))).thenReturn(Optional.of(temps));
        when(achatRepository.save(any(FaitAchat.class)))
                .thenAnswer(invocation -> {
                    FaitAchat achat = invocation.getArgument(0);
                    achat.setIdAchat(1);
                    return achat;
                });
    }

    @Test
    void commandeSansLivraison_delaiDoitEtreNull() {
        AchatRequestDTO requete = AchatRequestDTO.builder()
                .idFournisseur(1)
                .idProduit(1)
                .dateCommande(LocalDate.of(2026, 7, 1))
                .quantiteCommandee(100)
                .montantAchatFcfa(new BigDecimal("50000"))
                .build();

        AchatResponseDTO resultat = achatService.enregistrerCommande(requete);

        assertThat(resultat.getDateLivraisonEffective()).isNull();
        assertThat(resultat.getDelaiLivraisonJours()).isNull();
    }

    @Test
    void livraisonSeptJoursApres_delaiDoitEtreDeSeptJours() {
        AchatRequestDTO requete = AchatRequestDTO.builder()
                .idFournisseur(1)
                .idProduit(1)
                .dateCommande(LocalDate.of(2026, 7, 1))
                .quantiteCommandee(100)
                .montantAchatFcfa(new BigDecimal("50000"))
                .dateLivraisonEffective(LocalDate.of(2026, 7, 8))
                .build();

        when(achatRepository.findById(1)).thenAnswer(invocation -> {
            FaitAchat achat = FaitAchat.builder()
                    .idAchat(1)
                    .fournisseur(DimFournisseur.builder().idFournisseur(1).nomFournisseur("Fournisseur A").build())
                    .produit(DimProduit.builder().idProduit(1).nomProduit("Huile 5L").build())
                    .temps(DimTemps.builder().idTemps(1).dateComplete(LocalDate.of(2026, 7, 1)).build())
                    .quantiteCommandee(100)
                    .montantAchatFcfa(new BigDecimal("50000"))
                    .build();
            return Optional.of(achat);
        });

        achatService.enregistrerCommande(requete);
        AchatResponseDTO resultat = achatService.enregistrerLivraison(1, LocalDate.of(2026, 7, 8));

        assertThat(resultat.getDelaiLivraisonJours()).isEqualTo(7);
    }
}