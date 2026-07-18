package com.iar418.boutiquekamga.exception;

/** Levée quand une entité référencée (produit, boutique, client...) n'existe pas. */
public class RessourceNonTrouveeException extends RuntimeException {
    public RessourceNonTrouveeException(String message) {
        super(message);
    }
}
