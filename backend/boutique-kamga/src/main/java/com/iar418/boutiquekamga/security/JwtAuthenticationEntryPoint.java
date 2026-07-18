package com.iar418.boutiquekamga.security;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.iar418.boutiquekamga.dto.ApiErrorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.time.LocalDateTime;

/** Renvoie une réponse JSON 401 propre au lieu de la page d'erreur par défaut. */
@Component
public class JwtAuthenticationEntryPoint implements AuthenticationEntryPoint {

    private final ObjectMapper objectMapper = new ObjectMapper().findAndRegisterModules();

    @Override
    public void commence(HttpServletRequest request, HttpServletResponse response,
                          AuthenticationException authException) throws IOException, ServletException {
        response.setStatus(HttpStatus.UNAUTHORIZED.value());
        response.setContentType("application/json;charset=UTF-8");
        ApiErrorDTO error = ApiErrorDTO.builder()
                .horodatage(LocalDateTime.now())
                .statut(HttpStatus.UNAUTHORIZED.value())
                .message("Authentification requise ou token invalide")
                .build();
        response.getWriter().write(objectMapper.writeValueAsString(error));
    }
}
