package com.iar418.boutiquekamga.config;

import com.iar418.boutiquekamga.security.CustomUserDetailsService;
import com.iar418.boutiquekamga.security.JwtAuthenticationEntryPoint;
import com.iar418.boutiquekamga.security.JwtAuthenticationFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import org.springframework.http.HttpMethod;

import java.util.List;

/**
 * Configuration Spring Security : JWT stateless + 3 rôles (CDC §7.3).
 *   ADMIN        : accès total (CRUD sur tout, gestion utilisateurs)
 *   VENDEUR      : saisie des ventes uniquement
 *   PROPRIETAIRE : consultation des KPIs / tableaux de bord
 * Membre 4 — Backend Spring Boot (Sécurité & Structure).
 */
@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final CustomUserDetailsService userDetailsService;
    private final JwtAuthenticationEntryPoint jwtAuthenticationEntryPoint;
    private final JwtAuthenticationFilter jwtAuthenticationFilter;

    @org.springframework.beans.factory.annotation.Value("${cors.allowed-origins}")
    private String allowedOrigins;

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider(userDetailsService);
        provider.setPasswordEncoder(passwordEncoder());
        return provider;
    }

    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }

    @Bean
    public CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowedOrigins(List.of(allowedOrigins.split(",")));
        config.setAllowedMethods(List.of("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        config.setAllowedHeaders(List.of("*"));
        config.setAllowCredentials(true);
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return source;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .cors(cors -> cors.configurationSource(corsConfigurationSource()))
            .csrf(AbstractHttpConfigurer::disable)
            .exceptionHandling(ex -> ex.authenticationEntryPoint(jwtAuthenticationEntryPoint))
            .sessionManagement(sm -> sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                // Authentification publique
                .requestMatchers("/auth/**").permitAll()
                .requestMatchers("/auth/**").permitAll()
                .requestMatchers("/actuator/health").permitAll()
                .requestMatchers(
                        "/swagger-ui/**",
                        "/swagger-ui.html",
                        "/v3/api-docs/**"
                ).permitAll()
                .requestMatchers("/actuator/health").permitAll()
                // Listes de référence (dropdowns formulaires) : tous rôles connectés
                .requestMatchers(HttpMethod.GET, "/produits/**", "/boutiques/**", "/clients/**",
                        "/fournisseurs/**", "/vendeurs/**", "/modes-paiement/**")
                    .hasAnyRole("VENDEUR", "ADMIN", "PROPRIETAIRE")
                // Saisie des ventes : VENDEUR et ADMIN
                .requestMatchers(org.springframework.http.HttpMethod.POST, "/ventes/**")
                    .hasAnyRole("VENDEUR", "ADMIN")
                .requestMatchers(org.springframework.http.HttpMethod.DELETE, "/ventes/**")
                    .hasRole("ADMIN")
                .requestMatchers(org.springframework.http.HttpMethod.GET, "/ventes/**")
                    .hasAnyRole("VENDEUR", "ADMIN", "PROPRIETAIRE")

                // Tableaux de bord / KPIs : PROPRIETAIRE et ADMIN
                .requestMatchers("/olap/**").hasAnyRole("PROPRIETAIRE", "ADMIN")
                .requestMatchers(HttpMethod.GET, "/stocks/**").hasAnyRole("VENDEUR", "ADMIN", "PROPRIETAIRE")
                .requestMatchers(HttpMethod.POST, "/stocks/**").hasAnyRole("VENDEUR", "ADMIN")
                .requestMatchers("/achats/**").hasRole("ADMIN")
                // Toute autre requête doit être authentifiée
                .anyRequest().authenticated()
            )
            .authenticationProvider(authenticationProvider())
            .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }
}