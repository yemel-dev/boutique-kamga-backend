package com.iar418.boutiquekamga.config;

import com.iar418.boutiquekamga.entity.Role;
import com.iar418.boutiquekamga.entity.Utilisateur;
import com.iar418.boutiquekamga.repository.UtilisateurRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * Crée automatiquement 3 comptes de démonstration au premier démarrage
 * (un par rôle), pour permettre au Membre 6 de tester le login React
 * sans dépendre d'un script SQL manuel.
 * Mot de passe pour les 3 comptes : "password123" (à changer en prod).
 */
@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final UtilisateurRepository utilisateurRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) {
        creerSiAbsent("admin", "Administrateur Système", Role.ADMIN);
        creerSiAbsent("kamga.jean", "Kamga Jean", Role.PROPRIETAIRE);
        creerSiAbsent("vendeur.douala", "Vendeur Boutique Douala", Role.VENDEUR);
    }

    private void creerSiAbsent(String username, String nomComplet, Role role) {
        if (!utilisateurRepository.existsByUsername(username)) {
            Utilisateur utilisateur = Utilisateur.builder()
                    .username(username)
                    .motDePasse(passwordEncoder.encode("password123"))
                    .nomComplet(nomComplet)
                    .role(role)
                    .actif(true)
                    .build();
            utilisateurRepository.save(utilisateur);
        }
    }
}
