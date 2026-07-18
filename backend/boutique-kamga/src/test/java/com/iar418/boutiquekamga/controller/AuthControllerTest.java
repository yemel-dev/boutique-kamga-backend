package com.iar418.boutiquekamga.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.iar418.boutiquekamga.dto.LoginRequestDTO;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Tests d'intégration de l'authentification JWT (/auth/login).
 * S'appuie sur les 3 comptes créés automatiquement par DataInitializer
 * (admin / kamga.jean / vendeur.douala — mot de passe : password123).
 * Membre 4 — Backend Spring Boot (Sécurité & Structure).
 */
@SpringBootTest
@AutoConfigureMockMvc
class AuthControllerTest {

    @Autowired
    private MockMvc mockMvc;

    private final ObjectMapper objectMapper = new ObjectMapper();

    private String corpsJson(String username, String password) throws Exception {
        LoginRequestDTO requete = new LoginRequestDTO();
        requete.setUsername(username);
        requete.setPassword(password);
        return objectMapper.writeValueAsString(requete);
    }

    @Test
    void login_avecIdentifiantsValides_doitRetournerUnTokenEtLeRoleAdmin() throws Exception {
        mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(corpsJson("admin", "password123")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.token").isNotEmpty())
                .andExpect(jsonPath("$.username").value("admin"))
                .andExpect(jsonPath("$.role").value("ADMIN"));
    }

    @Test
    void login_avecMauvaisMotDePasse_doitRetourner401() throws Exception {
        mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(corpsJson("admin", "mauvais_mot_de_passe")))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void login_avecUtilisateurInconnu_doitRetourner401() throws Exception {
        mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(corpsJson("utilisateur_inexistant_xyz", "peu_importe")))
                .andExpect(status().isUnauthorized());
    }
}