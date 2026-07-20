package com.iar418.boutiquekamga.service;

import com.iar418.boutiquekamga.entity.DimTemps;
import com.iar418.boutiquekamga.repository.DimTempsRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.temporal.IsoFields;

/**
 * Résout la ligne DIM_TEMPS correspondant à une date, et la CRÉE si elle
 * n'existe pas encore.
 *
 * CONTEXTE : DIM_TEMPS n'était pré-remplie par le Membre 3 que pour la
 * période couverte par les données de démonstration (1er janvier au
 * 30 juin 2024, 182 jours — CDC §8.1). Dans un usage réel, les vendeurs
 * saisissent des ventes à la date du jour, forcément hors de cette plage.
 * Avant ce service, VenteService/StockService/AchatService rejetaient ces
 * dates avec une erreur 404 — bloquant en pratique toute saisie en dehors
 * de la période de démo (cf. échange avec le Frontend, Lot B, juillet 2026).
 *
 * Règles de calcul reprises À L'IDENTIQUE de celles utilisées pour générer
 * les 182 lignes existantes dans 02_insert_data.sql, pour que les nouvelles
 * lignes DIM_TEMPS restent cohérentes avec les anciennes :
 *   - semaine    : numéro de semaine ISO-8601 dans l'année (vérifié contre
 *                  les données existantes : semaine 18 au 1er mai, 26 au
 *                  30 juin — correspond exactement à IsoFields ISO)
 *   - trimestre  : T1 (Jan-Mar), T2 (Avr-Juin), T3 (Juil-Sep), T4 (Oct-Déc)
 *   - saison     : "Saison sèche" (Nov-Avr) / "Saison des pluies" (Mai-Oct)
 *     (CDC §8.2, règle ETL "Attribution de la saison camerounaise")
 */
@Service
@RequiredArgsConstructor
public class DimTempsService {

    private static final String[] NOMS_MOIS_FR = {
            "Janvier", "Février", "Mars", "Avril", "Mai", "Juin",
            "Juillet", "Août", "Septembre", "Octobre", "Novembre", "Décembre"
    };

    private final DimTempsRepository tempsRepository;

    /**
     * Transaction dédiée (REQUIRES_NEW) : DIM_TEMPS est une donnée de
     * référence partagée, pas propre à la transaction métier appelante.
     * Même si VenteService/StockService/AchatService annule ensuite pour
     * une autre raison, la ligne DIM_TEMPS créée ici doit rester valide —
     * sinon la même date redeviendrait introuvable au prochain essai.
     */
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public DimTemps resoudreOuCreer(LocalDate date) {
        return tempsRepository.findByDateComplete(date)
                .orElseGet(() -> creer(date));
    }

    private DimTemps creer(LocalDate date) {
        DimTemps nouveau = DimTemps.builder()
                .dateComplete(date)
                .jour(date.getDayOfMonth())
                .semaine(date.get(IsoFields.WEEK_OF_WEEK_BASED_YEAR))
                .mois(date.getMonthValue())
                .nomMois(NOMS_MOIS_FR[date.getMonthValue() - 1])
                .trimestre("T" + ((date.getMonthValue() - 1) / 3 + 1))
                .annee(date.getYear())
                .saisonCamerounaise(calculerSaison(date.getMonthValue()))
                .build();

        try {
            return tempsRepository.save(nouveau);
        } catch (DataIntegrityViolationException e) {
            // Course entre deux requêtes concurrentes sur la même date
            // (date_complete est UNIQUE en base) : l'autre a gagné la
            // course, on relit simplement la ligne qu'elle a créée.
            return tempsRepository.findByDateComplete(date)
                    .orElseThrow(() -> e);
        }
    }

    /** Règle CDC §8.2 : Sèche (Nov-Avr) / Pluies (Mai-Oct). */
    private String calculerSaison(int mois) {
        boolean saisonSeche = mois == 11 || mois == 12 || (mois >= 1 && mois <= 4);
        return saisonSeche ? "Saison sèche" : "Saison des pluies";
    }
}