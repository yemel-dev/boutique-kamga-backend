package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.StockRequestDTO;
import com.iar418.boutiquekamga.dto.StockResponseDTO;
import com.iar418.boutiquekamga.entity.DimBoutique;
import com.iar418.boutiquekamga.entity.DimProduit;
import com.iar418.boutiquekamga.entity.DimTemps;
import com.iar418.boutiquekamga.entity.FaitStock;
import com.iar418.boutiquekamga.repository.DimBoutiqueRepository;
import com.iar418.boutiquekamga.repository.DimProduitRepository;
import com.iar418.boutiquekamga.repository.DimTempsRepository;
import com.iar418.boutiquekamga.repository.FaitStockRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Tests unitaires de StockService — vérifie le calcul automatique
 * du statut de stock (Règle métier CDC §3.2.3).
 * Membre 4/5 — Backend Spring Boot.
 */
@ExtendWith(MockitoExtension.class)
class StockServiceTest {

    @Mock private FaitStockRepository stockRepository;
    @Mock private DimProduitRepository produitRepository;
    @Mock private DimBoutiqueRepository boutiqueRepository;
    @Mock private DimTempsRepository tempsRepository;

    @InjectMocks
    private StockService stockService;

    private DimProduit produit;
    private DimBoutique boutique;
    private DimTemps temps;

    @BeforeEach
    void setUp() {
        produit = DimProduit.builder().idProduit(1).nomProduit("Riz 25kg").build();
        boutique = DimBoutique.builder().idBoutique(1).nomBoutique("Boutique Yaoundé").build();
        temps = DimTemps.builder().idTemps(1).dateComplete(LocalDate.of(2026, 7, 18)).build();

        when(produitRepository.findById(1)).thenReturn(Optional.of(produit));
        when(boutiqueRepository.findById(1)).thenReturn(Optional.of(boutique));
        when(tempsRepository.findByDateComplete(LocalDate.of(2026, 7, 18))).thenReturn(Optional.of(temps));
        when(stockRepository
                .findByProduitIdProduitAndBoutiqueIdBoutiqueAndTempsIdTemps(1, 1, 1))
                .thenReturn(Optional.empty());
        when(stockRepository.save(any(FaitStock.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));
    }

    private StockRequestDTO requeteAvec(int quantiteDisponible, int seuilReappro) {
        return StockRequestDTO.builder()
                .idProduit(1)
                .idBoutique(1)
                .dateInventaire(LocalDate.of(2026, 7, 18))
                .quantiteDisponible(quantiteDisponible)
                .seuilReappro(seuilReappro)
                .build();
    }

    @Test
    void quantiteZero_doitDonnerStatutRupture() {
        StockResponseDTO resultat = stockService.enregistrerOuMettreAJour(requeteAvec(0, 10));
        assertThat(resultat.getStatutStock()).isEqualTo("Rupture");
    }

    @Test
    void quantiteEgaleAuSeuil_doitDonnerStatutCritique() {
        // Cas limite : quantite == seuil -> Critique (pas Normal)
        StockResponseDTO resultat = stockService.enregistrerOuMettreAJour(requeteAvec(10, 10));
        assertThat(resultat.getStatutStock()).isEqualTo("Critique");
    }

    @Test
    void quantiteSousLeSeuil_doitDonnerStatutCritique() {
        StockResponseDTO resultat = stockService.enregistrerOuMettreAJour(requeteAvec(5, 10));
        assertThat(resultat.getStatutStock()).isEqualTo("Critique");
    }

    @Test
    void quantiteAuDessusDuSeuil_doitDonnerStatutNormal() {
        StockResponseDTO resultat = stockService.enregistrerOuMettreAJour(requeteAvec(50, 10));
        assertThat(resultat.getStatutStock()).isEqualTo("Normal");
    }
}