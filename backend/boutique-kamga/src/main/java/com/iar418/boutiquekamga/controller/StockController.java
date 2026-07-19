package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.StockRequestDTO;
import com.iar418.boutiquekamga.dto.StockResponseDTO;
import com.iar418.boutiquekamga.service.StockService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/stocks")
@RequiredArgsConstructor
public class StockController {

    private final StockService stockService;

    @PostMapping
    public ResponseEntity<StockResponseDTO> enregistrer(@Valid @RequestBody StockRequestDTO requete) {
        return ResponseEntity.ok(stockService.enregistrerOuMettreAJour(requete));
    }

    @GetMapping
    public ResponseEntity<List<StockResponseDTO>> listerTous() {
        return ResponseEntity.ok(stockService.listerTous());
    }

    @GetMapping("/boutique/{idBoutique}")
    public ResponseEntity<List<StockResponseDTO>> listerParBoutique(@PathVariable Integer idBoutique) {
        return ResponseEntity.ok(stockService.listerParBoutique(idBoutique));
    }

    @GetMapping("/alertes")
    public ResponseEntity<List<StockResponseDTO>> listerEnRupture() {
        return ResponseEntity.ok(stockService.listerEnRupture());
    }
}