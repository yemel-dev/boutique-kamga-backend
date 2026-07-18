package com.iar418.boutiquekamga.controller;

import com.iar418.boutiquekamga.dto.ApiErrorDTO;
import com.iar418.boutiquekamga.exception.RessourceNonTrouveeException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import java.time.LocalDateTime;
import java.util.List;

/** Gestion centralisée des erreurs de l'API REST. */
@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(RessourceNonTrouveeException.class)
    public ResponseEntity<ApiErrorDTO> handleNotFound(RessourceNonTrouveeException ex) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiErrorDTO.builder()
                .horodatage(LocalDateTime.now())
                .statut(HttpStatus.NOT_FOUND.value())
                .message(ex.getMessage())
                .build());
    }

    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ApiErrorDTO> handleBadCredentials(BadCredentialsException ex) {
        return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(ApiErrorDTO.builder()
                .horodatage(LocalDateTime.now())
                .statut(HttpStatus.UNAUTHORIZED.value())
                .message("Identifiants invalides")
                .build());
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiErrorDTO> handleValidation(MethodArgumentNotValidException ex) {
        List<String> details = ex.getBindingResult().getFieldErrors().stream()
                .map(e -> e.getField() + " : " + e.getDefaultMessage())
                .toList();
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(ApiErrorDTO.builder()
                .horodatage(LocalDateTime.now())
                .statut(HttpStatus.BAD_REQUEST.value())
                .message("Erreur de validation")
                .details(details)
                .build());
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiErrorDTO> handleGeneric(Exception ex) {
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(ApiErrorDTO.builder()
                .horodatage(LocalDateTime.now())
                .statut(HttpStatus.INTERNAL_SERVER_ERROR.value())
                .message("Erreur interne : " + ex.getMessage())
                .build());
    }
}
