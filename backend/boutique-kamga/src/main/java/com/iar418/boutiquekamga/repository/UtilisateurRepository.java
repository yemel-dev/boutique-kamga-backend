package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.Utilisateur;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface UtilisateurRepository extends JpaRepository<Utilisateur, Integer> {
    Optional<Utilisateur> findByUsername(String username);
    boolean existsByUsername(String username);
}
