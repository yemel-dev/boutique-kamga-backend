package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.FaitVente;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDate;
import java.util.List;

/**
 * Repository pour la table de faits FAIT_VENTE.
 * Membre 5 — Services métier & OLAP.
 */
public interface FaitVenteRepository extends JpaRepository<FaitVente, Integer> {

    List<FaitVente> findByBoutiqueIdBoutique(Integer idBoutique);

    List<FaitVente> findByProduitIdProduit(Integer idProduit);

    List<FaitVente> findByClientIdClient(Integer idClient);

    @Query("""
           SELECT f FROM FaitVente f
           WHERE f.temps.dateComplete BETWEEN :debut AND :fin
           """)
    List<FaitVente> findByPeriode(@Param("debut") LocalDate debut, @Param("fin") LocalDate fin);

    @Query("""
           SELECT f FROM FaitVente f
           WHERE f.boutique.idBoutique = :idBoutique
             AND f.temps.dateComplete BETWEEN :debut AND :fin
           """)
    List<FaitVente> findByBoutiqueAndPeriode(@Param("idBoutique") Integer idBoutique,
                                              @Param("debut") LocalDate debut,
                                              @Param("fin") LocalDate fin);
}
