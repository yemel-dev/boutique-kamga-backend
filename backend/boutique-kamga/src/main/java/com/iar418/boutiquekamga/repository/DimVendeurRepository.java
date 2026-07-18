package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.DimVendeur;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface DimVendeurRepository extends JpaRepository<DimVendeur, Integer> {
    List<DimVendeur> findByBoutiqueIdBoutique(Integer idBoutique);
}
