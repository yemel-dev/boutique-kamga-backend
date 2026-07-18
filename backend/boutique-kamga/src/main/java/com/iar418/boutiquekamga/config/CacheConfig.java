package com.iar418.boutiquekamga.config;

import org.springframework.cache.CacheManager;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Cache en mémoire pour les 12 KPIs OLAP (voir OlapService).
 * ConcurrentMapCacheManager suffit pour ce projet académique.
 * Le cache se vide au redémarrage — acceptable ici car les données
 * ne changent qu'au moment des insertions du script SQL 02.
 */
@Configuration
@EnableCaching
public class CacheConfig {

    @Bean
    public CacheManager cacheManager() {
        return new ConcurrentMapCacheManager(
                "kpi1", "kpi2", "kpi3", "kpi4", "kpi5", "kpi6",
                "kpi7", "kpi8", "kpi9", "kpi10", "kpi11", "kpi12"
        );
    }
}
