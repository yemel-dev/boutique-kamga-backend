package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.repository.OlapRepository;
import com.iar418.boutiquekamga.repository.projection.*;
import lombok.RequiredArgsConstructor;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service OLAP — expose les 12 KPIs (CDC §6) au-dessus du OlapRepository.
 * Membre 5 — Backend Spring Boot (Services métier & OLAP).
 *
 * @Cacheable : les KPIs sont coûteux à calculer et changent peu entre
 * deux insertions de ventes ; le cache réduit le temps de réponse
 * sous la barre des 3s exigée par le CDC §3.3 (Performance).
 * Le cache manager par défaut (ConcurrentMapCache) suffit pour ce
 * projet académique ; à remplacer par Redis en production.
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class OlapService {

    private final OlapRepository olapRepository;

    @Cacheable("kpi1")
    public List<ProduitPlusVenduProjection> produitsPlusVendus() {
        return olapRepository.kpi1ProduitsPlusVendus();
    }

    @Cacheable("kpi2")
    public List<ChiffreAffairesPeriodeProjection> chiffreAffairesMensuel() {
        return olapRepository.kpi2ChiffreAffairesMensuel();
    }

    @Cacheable("kpi3")
    public List<PanierMoyenClientProjection> panierMoyenParClient() {
        return olapRepository.kpi3PanierMoyenParClient();
    }

    @Cacheable("kpi4")
    public List<MargeProduitProjection> margeParProduit() {
        return olapRepository.kpi4MargeParProduit();
    }

    @Cacheable("kpi5")
    public List<PerformanceBoutiqueProjection> performanceParBoutique() {
        return olapRepository.kpi5PerformanceParBoutique();
    }

    @Cacheable("kpi6")
    public List<FournisseurFiableProjection> fournisseursFiables() {
        return olapRepository.kpi6FournisseursFiables();
    }

    @Cacheable("kpi7")
    public List<TauxRotationStockProjection> tauxRotationStocks() {
        return olapRepository.kpi7TauxRotationStocks();
    }

    @Cacheable("kpi8")
    public List<VenteSaisonProjection> ventesParSaison() {
        return olapRepository.kpi8VentesParSaison();
    }

    @Cacheable("kpi9")
    public List<ClientFideleProjection> clientsFideles() {
        return olapRepository.kpi9ClientsFideles();
    }

    @Cacheable("kpi10")
    public List<ClvClientProjection> valeurVieClient() {
        return olapRepository.kpi10ValeurVieClient();
    }

    @Cacheable("kpi11")
    public List<VenteModePaiementProjection> ventesParModePaiement() {
        return olapRepository.kpi11VentesParModePaiement();
    }

    @Cacheable("kpi12")
    public List<TauxRuptureStockProjection> tauxRuptureStock() {
        return olapRepository.kpi12TauxRuptureStock();
    }
}
