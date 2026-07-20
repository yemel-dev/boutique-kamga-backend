package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.entity.DimTemps;
import com.iar418.boutiquekamga.repository.DimTempsRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;

import java.time.LocalDate;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.*;

/**
 * Vérifie que DimTempsService calcule correctement les 8 colonnes de
 * DIM_TEMPS pour une date qui n'existe pas encore, avec les mêmes règles
 * que celles utilisées pour générer les 182 lignes de 02_insert_data.sql
 * (vérifié manuellement contre ce fichier : semaine 18 au 1er mai 2024,
 * semaine 26 au 30 juin 2024, trimestres et saisons correspondants).
 */
@ExtendWith(MockitoExtension.class)
class DimTempsServiceTest {

    @Mock
    private DimTempsRepository tempsRepository;

    private DimTempsService dimTempsService;

    @org.junit.jupiter.api.BeforeEach
    void setUp() {
        dimTempsService = new DimTempsService(tempsRepository);
    }

    @Test
    void dateExistante_neCreeRien_renvoieLaLigneExistante() {
        LocalDate date = LocalDate.of(2024, 3, 15);
        DimTemps existante = DimTemps.builder().idTemps(74).dateComplete(date).build();
        when(tempsRepository.findByDateComplete(date)).thenReturn(Optional.of(existante));

        DimTemps resultat = dimTempsService.resoudreOuCreer(date);

        assertThat(resultat).isSameAs(existante);
        verify(tempsRepository, never()).save(any());
    }

    @Test
    void dateInexistante_creeUneNouvelleLigneAvecLesBonnesRegles() {
        // 1er mai 2024 — vérifié dans 02_insert_data.sql : semaine=18, T2, "Saison des pluies"
        LocalDate date = LocalDate.of(2024, 5, 1);
        when(tempsRepository.findByDateComplete(date)).thenReturn(Optional.empty());
        when(tempsRepository.save(any(DimTemps.class))).thenAnswer(inv -> inv.getArgument(0));

        DimTemps resultat = dimTempsService.resoudreOuCreer(date);

        ArgumentCaptor<DimTemps> captor = ArgumentCaptor.forClass(DimTemps.class);
        verify(tempsRepository).save(captor.capture());
        DimTemps sauvegarde = captor.getValue();

        assertThat(sauvegarde.getDateComplete()).isEqualTo(date);
        assertThat(sauvegarde.getJour()).isEqualTo(1);
        assertThat(sauvegarde.getSemaine()).isEqualTo(18);
        assertThat(sauvegarde.getMois()).isEqualTo(5);
        assertThat(sauvegarde.getNomMois()).isEqualTo("Mai");
        assertThat(sauvegarde.getTrimestre()).isEqualTo("T2");
        assertThat(sauvegarde.getAnnee()).isEqualTo(2024);
        assertThat(sauvegarde.getSaisonCamerounaise()).isEqualTo("Saison des pluies");
        assertThat(resultat.getDateComplete()).isEqualTo(date);
    }

    @Test
    void dateEnSaisonSeche_novembreADecembre() {
        LocalDate novembre = LocalDate.of(2026, 11, 10);
        when(tempsRepository.findByDateComplete(novembre)).thenReturn(Optional.empty());
        when(tempsRepository.save(any(DimTemps.class))).thenAnswer(inv -> inv.getArgument(0));

        DimTemps resultat = dimTempsService.resoudreOuCreer(novembre);

        assertThat(resultat.getSaisonCamerounaise()).isEqualTo("Saison sèche");
        assertThat(resultat.getTrimestre()).isEqualTo("T4");
    }

    @Test
    void courseEntreDeuxRequetesConcurrentes_relitLaLigneCreeeParLAutre() {
        // Deux requêtes simultanées pour la même nouvelle date : la 2e provoque
        // une violation de contrainte UNIQUE(date_complete) sur le save(), et
        // doit alors relire la ligne que la 1ère a déjà créée, sans planter.
        LocalDate date = LocalDate.of(2026, 7, 20);
        DimTemps creeParLAutreRequete = DimTemps.builder().idTemps(999).dateComplete(date).build();

        when(tempsRepository.findByDateComplete(date))
                .thenReturn(Optional.empty())               // 1er appel : rien trouvé
                .thenReturn(Optional.of(creeParLAutreRequete)); // 2e appel (après l'échec du save) : trouvé
        when(tempsRepository.save(any(DimTemps.class)))
                .thenThrow(new DataIntegrityViolationException("contrainte unique violée"));

        DimTemps resultat = dimTempsService.resoudreOuCreer(date);

        assertThat(resultat).isSameAs(creeParLAutreRequete);
    }
}