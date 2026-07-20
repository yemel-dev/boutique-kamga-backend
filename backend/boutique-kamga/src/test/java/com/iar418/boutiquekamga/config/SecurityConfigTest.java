package com.iar418.boutiquekamga.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.iar418.boutiquekamga.dto.VenteRequestDTO;
import com.iar418.boutiquekamga.dto.VenteResponseDTO;
import com.iar418.boutiquekamga.service.DimensionService;
import com.iar418.boutiquekamga.service.OlapService;
import com.iar418.boutiquekamga.service.VenteService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import static org.mockito.ArgumentMatchers.any;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Collections;

import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Vérifie que les règles d'autorisation définies dans SecurityConfig
 * (CDC §7.3 : ADMIN / VENDEUR / PROPRIETAIRE) sont bien appliquées.
 * Les services sont mockés : on teste ici la couche sécurité,
 * pas la logique métier (Membre 5).
 * Membre 4 — Backend Spring Boot (Sécurité & Structure).
 */
@SpringBootTest
@AutoConfigureMockMvc
class SecurityConfigTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private OlapService olapService;

    @MockitoBean
    private VenteService venteService;

    @MockitoBean
    private DimensionService dimensionService;

    private final ObjectMapper objectMapper = new ObjectMapper().findAndRegisterModules();

    private String venteJson() throws Exception {
        VenteRequestDTO requete = VenteRequestDTO.builder()
                .idProduit(1)
                .dateVente(LocalDate.now())
                .idBoutique(1)
                .idFournisseur(1)
                .idClient(1)
                .idVendeur(1)
                .idPaiement(1)
                .quantiteVendue(2)
                .prixUnitaireFcfa(new BigDecimal("500"))
                .build();
        return objectMapper.writeValueAsString(requete);
    }

    // ---------- /olap/** : réservé à PROPRIETAIRE et ADMIN ----------

    @Test
    void olap_sansAuthentification_doitRetourner401() throws Exception {
        mockMvc.perform(get("/olap/produits-plus-vendus"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @WithMockUser(roles = "VENDEUR")
    void olap_avecRoleVendeur_doitRetourner403() throws Exception {
        mockMvc.perform(get("/olap/produits-plus-vendus"))
                .andExpect(status().isForbidden());
    }

    @Test
    @WithMockUser(roles = "PROPRIETAIRE")
    void olap_avecRolePropretaire_doitRetourner200() throws Exception {
        when(olapService.produitsPlusVendus(any())).thenReturn(Collections.emptyList());

        mockMvc.perform(get("/olap/produits-plus-vendus"))
                .andExpect(status().isOk());
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void olap_avecRoleAdmin_doitRetourner200() throws Exception {
        when(olapService.produitsPlusVendus(any())).thenReturn(Collections.emptyList());

        mockMvc.perform(get("/olap/produits-plus-vendus"))
                .andExpect(status().isOk());
    }

    // ---------- POST /ventes/** : réservé à VENDEUR et ADMIN ----------

    @Test
    @WithMockUser(roles = "VENDEUR")
    void enregistrerVente_avecRoleVendeur_doitEtreAutorise() throws Exception {
        when(venteService.enregistrerVente(org.mockito.ArgumentMatchers.any()))
                .thenReturn(VenteResponseDTO.builder().idVente(1).build());

        mockMvc.perform(post("/ventes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(venteJson()))
                .andExpect(status().isCreated());
    }

    @Test
    @WithMockUser(roles = "PROPRIETAIRE")
    void enregistrerVente_avecRolePropretaire_doitRetourner403() throws Exception {
        mockMvc.perform(post("/ventes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(venteJson()))
                .andExpect(status().isForbidden());
    }

    // ---------- DELETE /ventes/** : réservé à ADMIN uniquement ----------

    @Test
    @WithMockUser(roles = "VENDEUR")
    void supprimerVente_avecRoleVendeur_doitRetourner403() throws Exception {
        mockMvc.perform(delete("/ventes/1"))
                .andExpect(status().isForbidden());
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void supprimerVente_avecRoleAdmin_neDoitPasEtreBloqueParLaSecurite() throws Exception {
        mockMvc.perform(delete("/ventes/1"))
                .andExpect(result -> {
                    int statut = result.getResponse().getStatus();
                    org.assertj.core.api.Assertions.assertThat(statut)
                            .as("Un ADMIN ne doit jamais recevoir 401/403 sur DELETE /ventes/**")
                            .isNotIn(401, 403);
                });
    }

    // ---------- GET /produits, /boutiques, /clients, /fournisseurs, ----------
    // ---------- /vendeurs, /modes-paiement : tous rôles connectés ----------
    // NOUVEAU — endpoints de dimensions pour les <select> du Lot B (Frontend)

    @Test
    void produits_sansAuthentification_doitRetourner401() throws Exception {
        mockMvc.perform(get("/produits"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @WithMockUser(roles = "VENDEUR")
    void produits_avecRoleVendeur_doitRetourner200() throws Exception {
        when(dimensionService.listerProduits()).thenReturn(Collections.emptyList());

        mockMvc.perform(get("/produits"))
                .andExpect(status().isOk());
    }

    @Test
    @WithMockUser(roles = "PROPRIETAIRE")
    void boutiques_avecRolePropretaire_doitRetourner200() throws Exception {
        when(dimensionService.listerBoutiques()).thenReturn(Collections.emptyList());

        mockMvc.perform(get("/boutiques"))
                .andExpect(status().isOk());
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void clients_avecRoleAdmin_doitRetourner200() throws Exception {
        when(dimensionService.listerClients()).thenReturn(Collections.emptyList());

        mockMvc.perform(get("/clients"))
                .andExpect(status().isOk());
    }

    @Test
    void modesPaiement_sansAuthentification_doitRetourner401() throws Exception {
        mockMvc.perform(get("/modes-paiement"))
                .andExpect(status().isUnauthorized());
    }
}