package com.iar418.boutiquekamga.security;

import com.iar418.boutiquekamga.entity.Utilisateur;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;

/** Adapte l'entité Utilisateur au contrat UserDetails de Spring Security. */
public class UserDetailsImpl implements UserDetails {

    private final Utilisateur utilisateur;

    public UserDetailsImpl(Utilisateur utilisateur) {
        this.utilisateur = utilisateur;
    }

    public Integer getIdUtilisateur() {
        return utilisateur.getIdUtilisateur();
    }

    public String getRole() {
        return utilisateur.getRole().name();
    }

    public String getNomComplet() {
        return utilisateur.getNomComplet();
    }

    public Integer getIdVendeurAssocie() {
        return utilisateur.getVendeur() != null ? utilisateur.getVendeur().getIdVendeur() : null;
    }

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        // Convention Spring Security : préfixe ROLE_ pour hasRole("ADMIN") etc.
        return List.of(new SimpleGrantedAuthority("ROLE_" + utilisateur.getRole().name()));
    }

    @Override
    public String getPassword() {
        return utilisateur.getMotDePasse();
    }

    @Override
    public String getUsername() {
        return utilisateur.getUsername();
    }

    @Override
    public boolean isAccountNonExpired() {
        return true;
    }

    @Override
    public boolean isAccountNonLocked() {
        return true;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }

    @Override
    public boolean isEnabled() {
        return Boolean.TRUE.equals(utilisateur.getActif());
    }
}
