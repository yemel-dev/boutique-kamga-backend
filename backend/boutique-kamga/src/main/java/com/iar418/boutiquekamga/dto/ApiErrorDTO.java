package com.iar418.boutiquekamga.dto;

import lombok.*;
import java.time.LocalDateTime;
import java.util.List;

@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ApiErrorDTO {
    private LocalDateTime horodatage;
    private int statut;
    private String message;
    private List<String> details;
}
