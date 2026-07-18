package com.iar418.boutiquekamga.security;

import com.iar418.boutiquekamga.entity.Role;
import com.iar418.boutiquekamga.entity.Utilisateur;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.test.util.ReflectionTestUtils;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * Tests unitaires de JwtUtils — génération et validation des tokens JWT.
 * Membre 4 — Backend Spring Boot (Sécurité & Structure).
 */
class JwtUtilsTest {

    private JwtUtils jwtUtils;

    @BeforeEach
    void setUp() {
        jwtUtils = new JwtUtils();
        // JwtUtils lit jwt.secret/jwt.expiration via @Value ; pas de contexte Spring
        // ici, donc on injecte directement les mêmes valeurs qu'application.properties.
        ReflectionTestUtils.setField(jwtUtils, "jwtSecret",
                "iar418-boutique-kamga-dschang-2026-secret-key-very-long");
        ReflectionTestUtils.setField(jwtUtils, "jwtExpirationMs", 86_400_000L);
    }

    private Authentication authentificationDe(Role role) {
        Utilisateur utilisateur = Utilisateur.builder()
                .idUtilisateur(1)
                .username("admin")
                .motDePasse("hash-non-utilise-ici")
                .nomComplet("Administrateur Système")
                .role(role)
                .actif(true)
                .build();
        UserDetailsImpl principal = new UserDetailsImpl(utilisateur);
        return new UsernamePasswordAuthenticationToken(principal, null, principal.getAuthorities());
    }

    @Test
    void genererToken_doitProduireUnTokenValideEtDechiffrable() {
        Authentication authentication = authentificationDe(Role.ADMIN);

        String token = jwtUtils.genererToken(authentication);

        assertThat(token).isNotBlank();
        assertThat(jwtUtils.estValide(token)).isTrue();
        assertThat(jwtUtils.extraireUsername(token)).isEqualTo("admin");
    }

    @Test
    void estValide_doitRejeterUnTokenDontLaSignatureEstAlteree() {
        Authentication authentication = authentificationDe(Role.VENDEUR);
        String token = jwtUtils.genererToken(authentication);

        // On modifie volontairement les derniers caractères (la signature)
        String tokenAltere = token.substring(0, token.length() - 2) + "xx";

        assertThat(jwtUtils.estValide(tokenAltere)).isFalse();
    }

    @Test
    void estValide_doitRejeterUnTokenVide() {
        assertThat(jwtUtils.estValide("")).isFalse();
    }
}