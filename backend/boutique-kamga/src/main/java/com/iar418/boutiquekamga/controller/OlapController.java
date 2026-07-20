package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.repository.projection.*;
import com.iar418.boutiquekamga.service.OlapService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/olap")
@RequiredArgsConstructor
public class OlapController {

    private final OlapService olapService;

    @GetMapping("/produits-plus-vendus")
    public ResponseEntity<List<ProduitPlusVenduProjection>> produitsPlusVendus(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.produitsPlusVendus(idBoutique));
    }

    @GetMapping("/chiffre-affaires-mensuel")
    public ResponseEntity<List<ChiffreAffairesPeriodeProjection>> chiffreAffairesMensuel(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.chiffreAffairesMensuel(idBoutique));
    }

    @GetMapping("/panier-moyen-client")
    public ResponseEntity<List<PanierMoyenClientProjection>> panierMoyenParClient(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.panierMoyenParClient(idBoutique));
    }

    @GetMapping("/marge-produit")
    public ResponseEntity<List<MargeProduitProjection>> margeParProduit(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.margeParProduit(idBoutique));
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
    public ResponseEntity<List<TauxRotationStockProjection>> tauxRotationStocks(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.tauxRotationStocks(idBoutique));
    }

    @GetMapping("/ventes-saison")
    public ResponseEntity<List<VenteSaisonProjection>> ventesParSaison(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.ventesParSaison(idBoutique));
    }

    @GetMapping("/clients-fideles")
    public ResponseEntity<List<ClientFideleProjection>> clientsFideles(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.clientsFideles(idBoutique));
    }

    @GetMapping("/valeur-vie-client")
    public ResponseEntity<List<ClvClientProjection>> valeurVieClient(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.valeurVieClient(idBoutique));
    }

    @GetMapping("/ventes-mode-paiement")
    public ResponseEntity<List<VenteModePaiementProjection>> ventesParModePaiement(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.ventesParModePaiement(idBoutique));
    }

    @GetMapping("/taux-rupture-stock")
    public ResponseEntity<List<TauxRuptureStockProjection>> tauxRuptureStock(
            @RequestParam(required = false) Integer idBoutique) {
        return ResponseEntity.ok(olapService.tauxRuptureStock(idBoutique));
    }
}