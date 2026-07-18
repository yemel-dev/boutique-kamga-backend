package com.iar418.boutiquekamga.config;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.security.SecurityScheme;
import org.springframework.context.annotation.Configuration;

/**
 * Configuration Swagger/OpenAPI — expose la documentation interactive
 * de l'API REST (CDC : livrable "Documentation API Swagger", Membre 4).
 * Déclare le schéma d'authentification JWT pour que le bouton
 * "Authorize" de Swagger UI sache attacher le token aux requêtes.
 */
@Configuration
@OpenAPIDefinition(
        info = @Info(
                title = "Boutique Kamga — API REST",
                version = "1.0",
                description = "Entrepôt de données commercial — IAR418, Université de Dschang"
        ),
        security = @SecurityRequirement(name = "bearerAuth")
)
@SecurityScheme(
        name = "bearerAuth",
        type = SecuritySchemeType.HTTP,
        scheme = "bearer",
        bearerFormat = "JWT"
)
public class OpenApiConfig {
}