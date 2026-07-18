package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.repository.projection.*;
import com.iar418.boutiquekamga.service.OlapService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Expose les 12 KPIs du CDC §6 au format JSON pour le dashboard React.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 * Coordination avec le Membre 6 (Frontend) : chaque endpoint correspond
 * à un widget du tableau de bord (voir architecture, Couche 5).
 */
@RestController
@RequestMapping("/olap")
@RequiredArgsConstructor
public class OlapController {

    private final OlapService olapService;

    @GetMapping("/produits-plus-vendus")
    public ResponseEntity<List<ProduitPlusVenduProjection>> produitsPlusVendus() {
        return ResponseEntity.ok(olapService.produitsPlusVendus());
    }

    @GetMapping("/chiffre-affaires-mensuel")
    public ResponseEntity<List<ChiffreAffairesPeriodeProjection>> chiffreAffairesMensuel() {
        return ResponseEntity.ok(olapService.chiffreAffairesMensuel());
    }

    @GetMapping("/panier-moyen-client")
    public ResponseEntity<List<PanierMoyenClientProjection>> panierMoyenParClient() {
        return ResponseEntity.ok(olapService.panierMoyenParClient());
    }

    @GetMapping("/marge-produit")
    public ResponseEntity<List<MargeProduitProjection>> margeParProduit() {
        return ResponseEntity.ok(olapService.margeParProduit());
    }

    @GetMapping("/performance-boutique")
    public ResponseEntity<List<PerformanceBoutiqueProjection>> performanceParBoutique() {
        return ResponseEntity.ok(olapService.performanceParBoutique());
    }

    @GetMapping("/fournisseurs-fiables")
    public ResponseEntity<List<FournisseurFiableProjection>> fournisseursFiables() {
        return ResponseEntity.ok(olapService.fournisseursFiables());
    }

    @GetMapping("/taux-rotation-stock")
    public ResponseEntity<List<TauxRotationStockProjection>> tauxRotationStocks() {
        return ResponseEntity.ok(olapService.tauxRotationStocks());
    }

    @GetMapping("/ventes-saison")
    public ResponseEntity<List<VenteSaisonProjection>> ventesParSaison() {
        return ResponseEntity.ok(olapService.ventesParSaison());
    }

    @GetMapping("/clients-fideles")
    public ResponseEntity<List<ClientFideleProjection>> clientsFideles() {
        return ResponseEntity.ok(olapService.clientsFideles());
    }

    @GetMapping("/valeur-vie-client")
    public ResponseEntity<List<ClvClientProjection>> valeurVieClient() {
        return ResponseEntity.ok(olapService.valeurVieClient());
    }

    @GetMapping("/ventes-mode-paiement")
    public ResponseEntity<List<VenteModePaiementProjection>> ventesParModePaiement() {
        return ResponseEntity.ok(olapService.ventesParModePaiement());
    }

    @GetMapping("/taux-rupture-stock")
    public ResponseEntity<List<TauxRuptureStockProjection>> tauxRuptureStock() {
        return ResponseEntity.ok(olapService.tauxRuptureStock());
    }
}
