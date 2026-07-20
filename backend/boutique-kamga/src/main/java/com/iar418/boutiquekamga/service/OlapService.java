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
 *
 * @Cacheable : la clé "#idBoutique == null ? 'ALL' : #idBoutique" est
 * OBLIGATOIRE. ConcurrentMapCacheManager s'appuie sur une ConcurrentHashMap,
 * qui interdit les clés null — sans ce garde-fou, tout appel "toutes
 * boutiques" (idBoutique == null, le cas le plus fréquent) fait planter
 * le cache avec "Null key returned for cache operation".
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class OlapService {

    private final OlapRepository olapRepository;

    @Cacheable(value = "kpi1", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<ProduitPlusVenduProjection> produitsPlusVendus(Integer idBoutique) {
        return olapRepository.kpi1ProduitsPlusVendus(idBoutique);
    }

    @Cacheable(value = "kpi2", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<ChiffreAffairesPeriodeProjection> chiffreAffairesMensuel(Integer idBoutique) {
        return olapRepository.kpi2ChiffreAffairesMensuel(idBoutique);
    }

    @Cacheable(value = "kpi3", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<PanierMoyenClientProjection> panierMoyenParClient(Integer idBoutique) {
        return olapRepository.kpi3PanierMoyenParClient(idBoutique);
    }

    @Cacheable(value = "kpi4", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<MargeProduitProjection> margeParProduit(Integer idBoutique) {
        return olapRepository.kpi4MargeParProduit(idBoutique);
    }

    @Cacheable("kpi5")
    public List<PerformanceBoutiqueProjection> performanceParBoutique() {
        return olapRepository.kpi5PerformanceParBoutique();
    }

    @Cacheable("kpi6")
    public List<FournisseurFiableProjection> fournisseursFiables() {
        return olapRepository.kpi6FournisseursFiables();
    }

    @Cacheable(value = "kpi7", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<TauxRotationStockProjection> tauxRotationStocks(Integer idBoutique) {
        return olapRepository.kpi7TauxRotationStocks(idBoutique);
    }

    @Cacheable(value = "kpi8", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<VenteSaisonProjection> ventesParSaison(Integer idBoutique) {
        return olapRepository.kpi8VentesParSaison(idBoutique);
    }

    @Cacheable(value = "kpi9", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<ClientFideleProjection> clientsFideles(Integer idBoutique) {
        return olapRepository.kpi9ClientsFideles(idBoutique);
    }

    @Cacheable(value = "kpi10", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<ClvClientProjection> valeurVieClient(Integer idBoutique) {
        return olapRepository.kpi10ValeurVieClient(idBoutique);
    }

    @Cacheable(value = "kpi11", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<VenteModePaiementProjection> ventesParModePaiement(Integer idBoutique) {
        return olapRepository.kpi11VentesParModePaiement(idBoutique);
    }

    @Cacheable(value = "kpi12", key = "#idBoutique == null ? 'ALL' : #idBoutique")
    public List<TauxRuptureStockProjection> tauxRuptureStock(Integer idBoutique) {
        return olapRepository.kpi12TauxRuptureStock(idBoutique);
    }
}