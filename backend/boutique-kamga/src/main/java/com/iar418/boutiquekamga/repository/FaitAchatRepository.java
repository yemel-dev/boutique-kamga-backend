package com.iar418.boutiquekamga.repository;

import com.iar418.boutiquekamga.entity.FaitAchat;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface FaitAchatRepository extends JpaRepository<FaitAchat, Integer> {

    List<FaitAchat> findByFournisseurIdFournisseur(Integer idFournisseur);

    List<FaitAchat> findByProduitIdProduit(Integer idProduit);
}