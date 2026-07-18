package com.iar418.boutiquekamga.dto;

import lombok.*;

@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class LoginResponseDTO {
    private String token;
    private String username;
    private String role;
    private String nomComplet;
    private Long expiresIn;
}
