package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.*;
import com.iar418.boutiquekamga.service.DimensionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Endpoints de LECTURE SEULE pour les 6 dimensions, utilisés par le
 * frontend pour peupler les listes déroulantes des formulaires de
 * saisie (vente, achat, stock) — Lot B, demande du Membre 6.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 */
@RestController
@RequiredArgsConstructor
public class DimensionController {

    private final DimensionService dimensionService;

    @GetMapping("/produits")
    public ResponseEntity<List<ProduitDTO>> listerProduits() {
        return ResponseEntity.ok(dimensionService.listerProduits());
    }

    @GetMapping("/boutiques")
    public ResponseEntity<List<BoutiqueDTO>> listerBoutiques() {
        return ResponseEntity.ok(dimensionService.listerBoutiques());
    }

    @GetMapping("/clients")
    public ResponseEntity<List<ClientDTO>> listerClients() {
        return ResponseEntity.ok(dimensionService.listerClients());
    }

    @GetMapping("/fournisseurs")
    public ResponseEntity<List<FournisseurDTO>> listerFournisseurs() {
        return ResponseEntity.ok(dimensionService.listerFournisseurs());
    }

    @GetMapping("/vendeurs")
    public ResponseEntity<List<VendeurDTO>> listerVendeurs() {
        return ResponseEntity.ok(dimensionService.listerVendeurs());
    }

    @GetMapping("/modes-paiement")
    public ResponseEntity<List<ModePaiementDTO>> listerModesPaiement() {
        return ResponseEntity.ok(dimensionService.listerModesPaiement());
    }
}