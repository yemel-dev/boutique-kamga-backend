package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.AchatRequestDTO;
import com.iar418.boutiquekamga.dto.AchatResponseDTO;
import com.iar418.boutiquekamga.entity.*;
import com.iar418.boutiquekamga.exception.RessourceNonTrouveeException;
import com.iar418.boutiquekamga.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

/**
 * Service métier pour FAIT_ACHAT (commandes fournisseurs).
 * Membre 4/5 — Backend Spring Boot.
 */
@Service
@RequiredArgsConstructor
public class AchatService {

    private final FaitAchatRepository achatRepository;
    private final DimFournisseurRepository fournisseurRepository;
    private final DimProduitRepository produitRepository;
    private final DimTempsRepository tempsRepository;

    @Transactional
    public AchatResponseDTO enregistrerCommande(AchatRequestDTO requete) {
        DimFournisseur fournisseur = fournisseurRepository.findById(requete.getIdFournisseur())
                .orElseThrow(() -> new RessourceNonTrouveeException("Fournisseur introuvable : id=" + requete.getIdFournisseur()));
        DimProduit produit = produitRepository.findById(requete.getIdProduit())
                .orElseThrow(() -> new RessourceNonTrouveeException("Produit introuvable : id=" + requete.getIdProduit()));
        DimTemps temps = tempsRepository.findByDateComplete(requete.getDateCommande())
                .orElseThrow(() -> new RessourceNonTrouveeException(
                        "Aucune entrée DIM_TEMPS pour la date " + requete.getDateCommande()));

        FaitAchat achat = FaitAchat.builder()
                .fournisseur(fournisseur)
                .produit(produit)
                .temps(temps)
                .quantiteCommandee(requete.getQuantiteCommandee())
                .montantAchatFcfa(requete.getMontantAchatFcfa())
                .dateLivraisonEffective(requete.getDateLivraisonEffective())
                .build();

        FaitAchat saved = achatRepository.save(achat);
        return versDTO(saved);
    }

    @Transactional
    public AchatResponseDTO enregistrerLivraison(Integer idAchat, LocalDate dateLivraisonEffective) {
        FaitAchat achat = achatRepository.findById(idAchat)
                .orElseThrow(() -> new RessourceNonTrouveeException("Achat introuvable : id=" + idAchat));
        achat.setDateLivraisonEffective(dateLivraisonEffective);
        return versDTO(achatRepository.save(achat));
    }

    @Transactional(readOnly = true)
    public List<AchatResponseDTO> listerTous() {
        return achatRepository.findAll().stream().map(this::versDTO).toList();
    }

    @Transactional(readOnly = true)
    public List<AchatResponseDTO> listerParFournisseur(Integer idFournisseur) {
        return achatRepository.findByFournisseurIdFournisseur(idFournisseur).stream().map(this::versDTO).toList();
    }

    private AchatResponseDTO versDTO(FaitAchat a) {
        Integer delai = null;
        if (a.getDateLivraisonEffective() != null && a.getTemps().getDateComplete() != null) {
            delai = (int) ChronoUnit.DAYS.between(a.getTemps().getDateComplete(), a.getDateLivraisonEffective());
        }
        return AchatResponseDTO.builder()
                .idAchat(a.getIdAchat())
                .nomFournisseur(a.getFournisseur().getNomFournisseur())
                .nomProduit(a.getProduit().getNomProduit())
                .dateCommande(a.getTemps().getDateComplete())
                .quantiteCommandee(a.getQuantiteCommandee())
                .montantAchatFcfa(a.getMontantAchatFcfa())
                .dateLivraisonEffective(a.getDateLivraisonEffective())
                .delaiLivraisonJours(delai)
                .build();
    }
}