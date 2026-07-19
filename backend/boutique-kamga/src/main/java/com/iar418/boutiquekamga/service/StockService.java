package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.StockRequestDTO;
import com.iar418.boutiquekamga.dto.StockResponseDTO;
import com.iar418.boutiquekamga.entity.*;
import com.iar418.boutiquekamga.exception.RessourceNonTrouveeException;
import com.iar418.boutiquekamga.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service métier pour FAIT_STOCK.
 * Membre 4/5 — Backend Spring Boot.
 *
 * Le statut du stock (Normal / Critique / Rupture) est TOUJOURS recalculé
 * côté serveur, jamais accepté depuis le client (cf. règle appliquée pour
 * benefice_fcfa dans VenteService).
 */
@Service
@RequiredArgsConstructor
public class StockService {

    private final FaitStockRepository stockRepository;
    private final DimProduitRepository produitRepository;
    private final DimBoutiqueRepository boutiqueRepository;
    private final DimTempsRepository tempsRepository;

    @Transactional
    public StockResponseDTO enregistrerOuMettreAJour(StockRequestDTO requete) {
        DimProduit produit = produitRepository.findById(requete.getIdProduit())
                .orElseThrow(() -> new RessourceNonTrouveeException("Produit introuvable : id=" + requete.getIdProduit()));
        DimBoutique boutique = boutiqueRepository.findById(requete.getIdBoutique())
                .orElseThrow(() -> new RessourceNonTrouveeException("Boutique introuvable : id=" + requete.getIdBoutique()));
        DimTemps temps = tempsRepository.findByDateComplete(requete.getDateInventaire())
                .orElseThrow(() -> new RessourceNonTrouveeException(
                        "Aucune entrée DIM_TEMPS pour la date " + requete.getDateInventaire()));

        FaitStock stock = stockRepository
                .findByProduitIdProduitAndBoutiqueIdBoutiqueAndTempsIdTemps(
                        produit.getIdProduit(), boutique.getIdBoutique(), temps.getIdTemps())
                .orElseGet(FaitStock::new);

        stock.setProduit(produit);
        stock.setBoutique(boutique);
        stock.setTemps(temps);
        stock.setQuantiteDisponible(requete.getQuantiteDisponible());
        stock.setSeuilReappro(requete.getSeuilReappro());
        stock.setStatutStock(calculerStatut(requete.getQuantiteDisponible(), requete.getSeuilReappro()));

        FaitStock saved = stockRepository.save(stock);
        return versDTO(saved);
    }

    @Transactional(readOnly = true)
    public List<StockResponseDTO> listerTous() {
        return stockRepository.findAll().stream().map(this::versDTO).toList();
    }

    @Transactional(readOnly = true)
    public List<StockResponseDTO> listerParBoutique(Integer idBoutique) {
        return stockRepository.findByBoutiqueIdBoutique(idBoutique).stream().map(this::versDTO).toList();
    }

    @Transactional(readOnly = true)
    public List<StockResponseDTO> listerEnRupture() {
        return stockRepository.findEnRuptureOuSousLeSeuil().stream().map(this::versDTO).toList();
    }

    private String calculerStatut(int quantiteDisponible, int seuilReappro) {
        if (quantiteDisponible == 0) {
            return "Rupture";
        }
        if (quantiteDisponible <= seuilReappro) {
            return "Critique";
        }
        return "Normal";
    }

    private StockResponseDTO versDTO(FaitStock s) {
        return StockResponseDTO.builder()
                .idStock(s.getIdStock())
                .nomProduit(s.getProduit().getNomProduit())
                .nomBoutique(s.getBoutique().getNomBoutique())
                .dateInventaire(s.getTemps().getDateComplete())
                .quantiteDisponible(s.getQuantiteDisponible())
                .seuilReappro(s.getSeuilReappro())
                .statutStock(s.getStatutStock())
                .build();
    }
}