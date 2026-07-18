package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.dto.VenteRequestDTO;
import com.iar418.boutiquekamga.dto.VenteResponseDTO;
import com.iar418.boutiquekamga.entity.*;
import com.iar418.boutiquekamga.exception.RessourceNonTrouveeException;
import com.iar418.boutiquekamga.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

/**
 * Service métier pour FAIT_VENTE.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 *
 * Applique la Règle 2 du dictionnaire de données :
 *   montant_total_fcfa = quantite_vendue x prix_unitaire_fcfa - remise_fcfa
 *   benefice_fcfa      = montant_total_fcfa - (quantite_vendue x cout_achat_fcfa)
 */
@Service
@RequiredArgsConstructor
public class VenteService {

    private final FaitVenteRepository venteRepository;
    private final DimProduitRepository produitRepository;
    private final DimTempsRepository tempsRepository;
    private final DimBoutiqueRepository boutiqueRepository;
    private final DimFournisseurRepository fournisseurRepository;
    private final DimClientRepository clientRepository;
    private final DimVendeurRepository vendeurRepository;
    private final DimPaiementRepository paiementRepository;

    @Transactional
    public VenteResponseDTO enregistrerVente(VenteRequestDTO requete) {
        DimProduit produit = produitRepository.findById(requete.getIdProduit())
                .orElseThrow(() -> new RessourceNonTrouveeException("Produit introuvable : id=" + requete.getIdProduit()));
        DimBoutique boutique = boutiqueRepository.findById(requete.getIdBoutique())
                .orElseThrow(() -> new RessourceNonTrouveeException("Boutique introuvable : id=" + requete.getIdBoutique()));
        DimFournisseur fournisseur = fournisseurRepository.findById(requete.getIdFournisseur())
                .orElseThrow(() -> new RessourceNonTrouveeException("Fournisseur introuvable : id=" + requete.getIdFournisseur()));
        DimClient client = clientRepository.findById(requete.getIdClient())
                .orElseThrow(() -> new RessourceNonTrouveeException("Client introuvable : id=" + requete.getIdClient()));
        DimVendeur vendeur = vendeurRepository.findById(requete.getIdVendeur())
                .orElseThrow(() -> new RessourceNonTrouveeException("Vendeur introuvable : id=" + requete.getIdVendeur()));
        DimPaiement paiement = paiementRepository.findById(requete.getIdPaiement())
                .orElseThrow(() -> new RessourceNonTrouveeException("Mode de paiement introuvable : id=" + requete.getIdPaiement()));
        DimTemps temps = tempsRepository.findByDateComplete(requete.getDateVente())
                .orElseThrow(() -> new RessourceNonTrouveeException(
                        "Aucune entrée DIM_TEMPS pour la date " + requete.getDateVente()
                        + " (la dimension temps doit être pré-remplie par le Membre 3)"));

        BigDecimal remise = requete.getRemiseFcfa() == null ? BigDecimal.ZERO : requete.getRemiseFcfa();
        BigDecimal quantite = BigDecimal.valueOf(requete.getQuantiteVendue());

        // Règle 2 : montant_total = (quantite x prix_unitaire) - remise
        BigDecimal montantTotal = requete.getPrixUnitaireFcfa()
                .multiply(quantite)
                .subtract(remise);

        // Règle 2 : benefice = montant_total - (quantite x cout_achat)
        BigDecimal coutTotal = produit.getCoutAchatFcfa().multiply(quantite);
        BigDecimal benefice = montantTotal.subtract(coutTotal);

        FaitVente vente = FaitVente.builder()
                .produit(produit)
                .temps(temps)
                .boutique(boutique)
                .fournisseur(fournisseur)
                .client(client)
                .vendeur(vendeur)
                .paiement(paiement)
                .quantiteVendue(requete.getQuantiteVendue())
                .prixUnitaireFcfa(requete.getPrixUnitaireFcfa())
                .montantTotalFcfa(montantTotal)
                .remiseFcfa(remise)
                .beneficeFcfa(benefice)
                .nbTransactions(1)
                .build();

        FaitVente saved = venteRepository.save(vente);
        return versDTO(saved);
    }

    @Transactional(readOnly = true)
    public List<VenteResponseDTO> listerToutes() {
        return venteRepository.findAll().stream().map(this::versDTO).toList();
    }

    @Transactional(readOnly = true)
    public VenteResponseDTO obtenirParId(Integer id) {
        FaitVente vente = venteRepository.findById(id)
                .orElseThrow(() -> new RessourceNonTrouveeException("Vente introuvable : id=" + id));
        return versDTO(vente);
    }

    @Transactional(readOnly = true)
    public List<VenteResponseDTO> listerParBoutique(Integer idBoutique) {
        return venteRepository.findByBoutiqueIdBoutique(idBoutique).stream().map(this::versDTO).toList();
    }

    @Transactional(readOnly = true)
    public List<VenteResponseDTO> listerParPeriode(LocalDate debut, LocalDate fin) {
        return venteRepository.findByPeriode(debut, fin).stream().map(this::versDTO).toList();
    }

    @Transactional
    public void supprimer(Integer id) {
        if (!venteRepository.existsById(id)) {
            throw new RessourceNonTrouveeException("Vente introuvable : id=" + id);
        }
        venteRepository.deleteById(id);
    }

    private VenteResponseDTO versDTO(FaitVente v) {
        return VenteResponseDTO.builder()
                .idVente(v.getIdVente())
                .nomProduit(v.getProduit().getNomProduit())
                .dateVente(v.getTemps().getDateComplete())
                .nomBoutique(v.getBoutique().getNomBoutique())
                .nomFournisseur(v.getFournisseur().getNomFournisseur())
                .nomClient(v.getClient().getNomClient())
                .nomVendeur(v.getVendeur().getNomVendeur())
                .modePaiement(v.getPaiement().getModePaiement())
                .quantiteVendue(v.getQuantiteVendue())
                .prixUnitaireFcfa(v.getPrixUnitaireFcfa())
                .montantTotalFcfa(v.getMontantTotalFcfa())
                .remiseFcfa(v.getRemiseFcfa())
                .beneficeFcfa(v.getBeneficeFcfa())
                .build();
    }
}
