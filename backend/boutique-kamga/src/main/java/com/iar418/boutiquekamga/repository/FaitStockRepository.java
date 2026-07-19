package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.FaitStock;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface FaitStockRepository extends JpaRepository<FaitStock, Integer> {

    List<FaitStock> findByBoutiqueIdBoutique(Integer idBoutique);

    List<FaitStock> findByProduitIdProduit(Integer idProduit);

    Optional<FaitStock> findByProduitIdProduitAndBoutiqueIdBoutiqueAndTempsIdTemps(
            Integer idProduit, Integer idBoutique, Integer idTemps);

    @Query("""
           SELECT s FROM FaitStock s
           WHERE s.quantiteDisponible <= s.seuilReappro
           """)
    List<FaitStock> findEnRuptureOuSousLeSeuil();
}