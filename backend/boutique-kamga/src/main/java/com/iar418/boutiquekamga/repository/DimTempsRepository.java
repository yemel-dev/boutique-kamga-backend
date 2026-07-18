package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.DimTemps;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDate;
import java.util.Optional;

public interface DimTempsRepository extends JpaRepository<DimTemps, Integer> {
    Optional<DimTemps> findByDateComplete(LocalDate dateComplete);
}
