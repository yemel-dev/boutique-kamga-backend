package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.VenteRequestDTO;
import com.iar418.boutiquekamga.dto.VenteResponseDTO;
import com.iar418.boutiquekamga.service.VenteService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

/**
 * CRUD ventes (FAIT_VENTE) — CDC §3.2.1.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 */
@RestController
@RequestMapping("/ventes")
@RequiredArgsConstructor
public class VenteController {

    private final VenteService venteService;

    @PostMapping
    public ResponseEntity<VenteResponseDTO> enregistrer(@Valid @RequestBody VenteRequestDTO requete) {
        VenteResponseDTO vente = venteService.enregistrerVente(requete);
        return ResponseEntity.status(HttpStatus.CREATED).body(vente);
    }

    @GetMapping
    public ResponseEntity<List<VenteResponseDTO>> listerToutes() {
        return ResponseEntity.ok(venteService.listerToutes());
    }

    @GetMapping("/{id}")
    public ResponseEntity<VenteResponseDTO> obtenirParId(@PathVariable Integer id) {
        return ResponseEntity.ok(venteService.obtenirParId(id));
    }

    @GetMapping("/boutique/{idBoutique}")
    public ResponseEntity<List<VenteResponseDTO>> listerParBoutique(@PathVariable Integer idBoutique) {
        return ResponseEntity.ok(venteService.listerParBoutique(idBoutique));
    }

    @GetMapping("/periode")
    public ResponseEntity<List<VenteResponseDTO>> listerParPeriode(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate debut,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fin) {
        return ResponseEntity.ok(venteService.listerParPeriode(debut, fin));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> supprimer(@PathVariable Integer id) {
        venteService.supprimer(id);
        return ResponseEntity.noContent().build();
    }
}
