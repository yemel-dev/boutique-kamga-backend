package com.iar418.boutiquekamga.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.util.Date;

/**
 * Génération et validation des tokens JWT.
 * Membre 4 — Backend Spring Boot (Sécurité & Structure).
 * Clé et durée de vie lues depuis application.properties (jwt.secret, jwt.expiration).
 */
@Component
public class JwtUtils {

    private static final Logger log = LoggerFactory.getLogger(JwtUtils.class);

    @Value("${jwt.secret}")
    private String jwtSecret;

    @Value("${jwt.expiration}")
    private long jwtExpirationMs;

    private SecretKey signingKey() {
        return Keys.hmacShaKeyFor(jwtSecret.getBytes());
    }

    public String genererToken(Authentication authentication) {
        UserDetailsImpl principal = (UserDetailsImpl) authentication.getPrincipal();
        Date maintenant = new Date();
        Date expiration = new Date(maintenant.getTime() + jwtExpirationMs);

        return Jwts.builder()
                .subject(principal.getUsername())
                .claim("role", principal.getRole())
                .claim("idUtilisateur", principal.getIdUtilisateur())
                .claim("idVendeur", principal.getIdVendeurAssocie())
                .issuedAt(maintenant)
                .expiration(expiration)
                .signWith(signingKey())
                .compact();
    }

    public String extraireUsername(String token) {
        return parseClaims(token).getSubject();
    }

public boolean estValide(String token) {
    try {
        parseClaims(token);
        return true;
    } catch (ExpiredJwtException e) {
        log.warn("Token JWT expiré : {}", e.getMessage());
    } catch (JwtException e) {
        // Couvre notamment : SignatureException (signature invalide),
        // UnsupportedJwtException, MalformedJwtException, etc.
        log.warn("Token JWT invalide : {}", e.getMessage());
    } catch (IllegalArgumentException e) {
        log.warn("Token JWT vide ou invalide : {}", e.getMessage());
    }
    return false;
}
    public long getExpirationMs() {
        return jwtExpirationMs;
    }

    private Claims parseClaims(String token) {
        return Jwts.parser()
                .verifyWith(signingKey())
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }
}
