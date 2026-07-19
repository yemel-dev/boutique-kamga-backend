package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.AchatRequestDTO;
import com.iar418.boutiquekamga.dto.AchatResponseDTO;
import com.iar418.boutiquekamga.service.AchatService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/achats")
@RequiredArgsConstructor
public class AchatController {

    private final AchatService achatService;

    @PostMapping
    public ResponseEntity<AchatResponseDTO> enregistrer(@Valid @RequestBody AchatRequestDTO requete) {
        return ResponseEntity.ok(achatService.enregistrerCommande(requete));
    }

    @PutMapping("/{id}/livraison")
    public ResponseEntity<AchatResponseDTO> enregistrerLivraison(
            @PathVariable Integer id,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dateLivraisonEffective) {
        return ResponseEntity.ok(achatService.enregistrerLivraison(id, dateLivraisonEffective));
    }

    @GetMapping
    public ResponseEntity<List<AchatResponseDTO>> listerTous() {
        return ResponseEntity.ok(achatService.listerTous());
    }

    @GetMapping("/fournisseur/{idFournisseur}")
    public ResponseEntity<List<AchatResponseDTO>> listerParFournisseur(@PathVariable Integer idFournisseur) {
        return ResponseEntity.ok(achatService.listerParFournisseur(idFournisseur));
    }
}