package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.LoginRequestDTO;
import com.iar418.boutiquekamga.dto.LoginResponseDTO;
import com.iar418.boutiquekamga.security.JwtUtils;
import com.iar418.boutiquekamga.security.UserDetailsImpl;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

/**
 * Endpoint d'authentification — génère le JWT utilisé par toutes
 * les autres routes protégées. Membre 4 — Sécurité & Structure.
 */
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthenticationManager authenticationManager;
    private final JwtUtils jwtUtils;

    @PostMapping("/login")
    public ResponseEntity<LoginResponseDTO> login(@Valid @RequestBody LoginRequestDTO requete) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(requete.getUsername(), requete.getPassword())
        );
        SecurityContextHolder.getContext().setAuthentication(authentication);

        String token = jwtUtils.genererToken(authentication);
        UserDetailsImpl principal = (UserDetailsImpl) authentication.getPrincipal();

        LoginResponseDTO reponse = LoginResponseDTO.builder()
                .token(token)
                .username(principal.getUsername())
                .role(principal.getRole())
                .nomComplet(principal.getNomComplet())
                .expiresIn(jwtUtils.getExpirationMs())
                .build();

        return ResponseEntity.ok(reponse);
    }
}
