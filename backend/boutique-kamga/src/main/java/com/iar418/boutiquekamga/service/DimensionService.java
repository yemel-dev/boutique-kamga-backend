package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.*;
import com.iar418.boutiquekamga.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Sert les listes de référence (dimensions) au frontend pour peupler
 * les <select> des formulaires de saisie (vente, achat, stock).
 * Demandé par le Membre 6 (Frontend, Lot B — formulaires) pour ne
 * plus être bloqué en attendant le backend.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class DimensionService {

    private final DimProduitRepository produitRepository;
    private final DimBoutiqueRepository boutiqueRepository;
    private final DimClientRepository clientRepository;
    private final DimFournisseurRepository fournisseurRepository;
    private final DimVendeurRepository vendeurRepository;
    private final DimPaiementRepository paiementRepository;

    public List<ProduitDTO> listerProduits() {
        return produitRepository.findAll().stream()
                .map(p -> ProduitDTO.builder()
                        .idProduit(p.getIdProduit())
                        .nomProduit(p.getNomProduit())
                        .categorie(p.getCategorie())
                        .sousCategorie(p.getSousCategorie())
                        .prixUnitaireFcfa(p.getPrixUnitaireFcfa())
                        .coutAchatFcfa(p.getCoutAchatFcfa())
                        .build())
                .toList();
    }

    public List<BoutiqueDTO> listerBoutiques() {
        return boutiqueRepository.findAll().stream()
                .map(b -> BoutiqueDTO.builder()
                        .idBoutique(b.getIdBoutique())
                        .nomBoutique(b.getNomBoutique())
                        .ville(b.getVille())
                        .quartier(b.getQuartier())
                        .build())
                .toList();
    }

    public List<ClientDTO> listerClients() {
        return clientRepository.findAll().stream()
                .map(c -> ClientDTO.builder()
                        .idClient(c.getIdClient())
                        .nomClient(c.getNomClient())
                        .typeClient(c.getTypeClient())
                        .telephone(c.getTelephone())
                        .build())
                .toList();
    }

    public List<FournisseurDTO> listerFournisseurs() {
        return fournisseurRepository.findAll().stream()
                .map(f -> FournisseurDTO.builder()
                        .idFournisseur(f.getIdFournisseur())
                        .nomFournisseur(f.getNomFournisseur())
                        .ville(f.getVille())
                        .build())
                .toList();
    }

    public List<VendeurDTO> listerVendeurs() {
        return vendeurRepository.findAll().stream()
                .map(v -> VendeurDTO.builder()
                        .idVendeur(v.getIdVendeur())
                        .nomVendeur(v.getNomVendeur())
                        .idBoutique(v.getBoutique().getIdBoutique())
                        .nomBoutique(v.getBoutique().getNomBoutique())
                        .build())
                .toList();
    }

    public List<ModePaiementDTO> listerModesPaiement() {
        return paiementRepository.findAll().stream()
                .map(p -> ModePaiementDTO.builder()
                        .idPaiement(p.getIdPaiement())
                        .modePaiement(p.getModePaiement())
                        .build())
                .toList();
    }
}