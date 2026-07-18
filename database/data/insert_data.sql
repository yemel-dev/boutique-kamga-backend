-- ============================================================
--  SCRIPT SQL 02 — INSERTION DES DONNÉES FICTIVES
--  Projet IAR418 — Entrepôt de Données · Université de Dschang
--  Membre 3 — Pipeline ETL & Données fictives
--  Superviseur : Dr. AZANGUEZET BENOIT
--  Année académique : 2025–2026
-- ============================================================
--  ORDRE D'INSERTION (respecte les contraintes FK) :
--  1. DIM_TEMPS → 2. DIM_PRODUIT → 3. DIM_BOUTIQUE
--  4. DIM_CLIENT → 5. DIM_FOURNISSEUR → 6. DIM_PAIEMENT
--  7. DIM_VENDEUR → 8. FAIT_VENTE → 9. FAIT_STOCK → 10. FAIT_ACHAT
-- ============================================================

-- ============================================================
-- ÉTAPE 1 — DIM_TEMPS : 182 jours (1 Jan → 30 Juin 2024)
-- RÈGLE ETL : saison sèche = Nov–Avr | pluies = Mai–Oct
-- ============================================================

INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-01',1,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-02',2,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-03',3,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-04',4,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-05',5,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-06',6,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-07',7,1,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-08',8,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-09',9,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-10',10,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-11',11,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-12',12,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-13',13,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-14',14,2,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-15',15,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-16',16,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-17',17,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-18',18,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-19',19,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-20',20,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-21',21,3,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-22',22,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-23',23,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-24',24,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-25',25,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-26',26,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-27',27,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-28',28,4,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-29',29,5,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-30',30,5,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-01-31',31,5,1,'Janvier','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-01',1,5,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-02',2,5,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-03',3,5,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-04',4,5,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-05',5,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-06',6,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-07',7,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-08',8,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-09',9,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-10',10,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-11',11,6,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-12',12,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-13',13,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-14',14,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-15',15,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-16',16,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-17',17,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-18',18,7,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-19',19,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-20',20,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-21',21,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-22',22,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-23',23,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-24',24,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-25',25,8,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-26',26,9,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-27',27,9,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-28',28,9,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-02-29',29,9,2,'Février','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-01',1,9,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-02',2,9,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-03',3,9,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-04',4,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-05',5,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-06',6,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-07',7,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-08',8,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-09',9,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-10',10,10,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-11',11,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-12',12,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-13',13,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-14',14,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-15',15,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-16',16,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-17',17,11,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-18',18,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-19',19,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-20',20,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-21',21,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-22',22,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-23',23,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-24',24,12,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-25',25,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-26',26,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-27',27,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-28',28,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-29',29,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-30',30,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-03-31',31,13,3,'Mars','T1',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-01',1,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-02',2,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-03',3,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-04',4,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-05',5,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-06',6,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-07',7,14,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-08',8,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-09',9,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-10',10,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-11',11,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-12',12,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-13',13,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-14',14,15,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-15',15,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-16',16,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-17',17,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-18',18,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-19',19,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-20',20,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-21',21,16,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-22',22,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-23',23,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-24',24,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-25',25,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-26',26,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-27',27,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-28',28,17,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-29',29,18,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-04-30',30,18,4,'Avril','T2',2024,'Saison sèche');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-01',1,18,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-02',2,18,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-03',3,18,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-04',4,18,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-05',5,18,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-06',6,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-07',7,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-08',8,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-09',9,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-10',10,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-11',11,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-12',12,19,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-13',13,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-14',14,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-15',15,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-16',16,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-17',17,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-18',18,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-19',19,20,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-20',20,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-21',21,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-22',22,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-23',23,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-24',24,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-25',25,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-26',26,21,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-27',27,22,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-28',28,22,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-29',29,22,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-30',30,22,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-05-31',31,22,5,'Mai','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-01',1,22,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-02',2,22,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-03',3,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-04',4,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-05',5,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-06',6,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-07',7,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-08',8,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-09',9,23,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-10',10,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-11',11,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-12',12,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-13',13,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-14',14,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-15',15,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-16',16,24,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-17',17,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-18',18,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-19',19,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-20',20,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-21',21,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-22',22,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-23',23,25,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-24',24,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-25',25,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-26',26,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-27',27,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-28',28,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-29',29,26,6,'Juin','T2',2024,'Saison des pluies');
INSERT INTO DIM_TEMPS (date_complete,jour,semaine,mois,nom_mois,trimestre,annee,saison_camerounaise) VALUES ('2024-06-30',30,26,6,'Juin','T2',2024,'Saison des pluies');

-- ============================================================
-- ÉTAPE 2 — DIM_PRODUIT : 15 produits camerounais
-- RÈGLE ETL : prix_unitaire > cout_achat (marge positive garantie)
-- ============================================================

INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Riz parfumé 5kg','Alimentation','Céréales',3500.0,2600.0,'NDONGO & Frères');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Huile végétale 1L','Alimentation','Huiles',850.0,620.0,'NDONGO & Frères');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Sucre blanc 1kg','Alimentation','Sucre',600.0,430.0,'SCI Alimentaire');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Sel iodé 500g','Alimentation','Condiments',200.0,130.0,'SCI Alimentaire');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Savon de Marseille','Hygiène','Savons',250.0,160.0,'PROCOS Cameroun');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Lait en poudre 400g','Alimentation','Laitiers',1200.0,870.0,'NDONGO & Frères');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Café soluble 100g','Boissons','Café',750.0,510.0,'CAFCA');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Eau minérale 1.5L','Boissons','Eaux',300.0,190.0,'Source Bleue');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Biscuits Tartines','Alimentation','Biscuits',400.0,270.0,'SCI Alimentaire');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Crédit MTN 500F','Téléphonie','Crédit téléph.',500.0,460.0,'MTN Cameroun');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Crédit Orange 500F','Téléphonie','Crédit téléph.',500.0,460.0,'Orange Cameroun');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Tomate concentrée 70g','Alimentation','Condiments',150.0,95.0,'PROCOS Cameroun');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Sardines en boîte','Alimentation','Conserves',450.0,310.0,'NDONGO & Frères');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Pâtes alimentaires 500g','Alimentation','Céréales',400.0,270.0,'SCI Alimentaire');
INSERT INTO DIM_PRODUIT (nom_produit,categorie,sous_categorie,prix_unitaire_fcfa,cout_achat_fcfa,fournisseur_principal) VALUES ('Détergent 1kg','Hygiène','Nettoyage',700.0,480.0,'PROCOS Cameroun');

-- ============================================================
-- ÉTAPE 3 — DIM_BOUTIQUE : 3 boutiques de M. Kamga Jean
-- ============================================================

INSERT INTO DIM_BOUTIQUE (nom_boutique,quartier,ville,region,manager) VALUES ('Boutique Kamga Yaoundé','Biyem-Assi','Yaoundé','Centre','M. Kamga Jean');
INSERT INTO DIM_BOUTIQUE (nom_boutique,quartier,ville,region,manager) VALUES ('Boutique Kamga Bafoussam','Banengo','Bafoussam','Ouest','M. Kamga Jean');
INSERT INTO DIM_BOUTIQUE (nom_boutique,quartier,ville,region,manager) VALUES ('Boutique Kamga Douala','Akwa','Douala','Littoral','M. Kamga Jean');

-- ============================================================
-- ÉTAPE 4 — DIM_CLIENT : 22 clients camerounais réalistes
-- RÈGLE ETL : téléphone format +237 6XX XXX XXX
-- ============================================================

INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Fotso Marie','+237 677 123 456','Biyem-Assi','26-40 ans','Féminin','Client régulier','2024-01-03');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Nguele Paul','+237 699 234 567','Biyem-Assi','41-55 ans','Masculin','Grossiste','2024-01-05');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Bello Aïssatou','+237 655 345 678','Ngousso','18-25 ans','Féminin','Client régulier','2024-01-08');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Tagne Eric','+237 670 456 789','Biyem-Assi','26-40 ans','Masculin','Client régulier','2024-01-10');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Ondoua Claire','+237 691 567 890','Mfandena','26-40 ans','Féminin','Occasionnel','2024-01-15');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Mbarga Justin','+237 677 678 901','Banengo','41-55 ans','Masculin','Client régulier','2024-01-05');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Nkeng Rose','+237 699 789 012','Banengo','26-40 ans','Féminin','Grossiste','2024-01-07');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Feudjio Alain','+237 655 890 123','Djeleng','18-25 ans','Masculin','Client régulier','2024-01-12');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Wabo Sandrine','+237 670 901 234','Banengo','26-40 ans','Féminin','Occasionnel','2024-01-20');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Kenfack Boris','+237 691 012 345','Tamdja','26-40 ans','Masculin','Client régulier','2024-01-09');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Manga Cécile','+237 677 123 789','Akwa','41-55 ans','Féminin','Client régulier','2024-01-04');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Epale Rodrigue','+237 699 234 890','Akwa','26-40 ans','Masculin','Grossiste','2024-01-06');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Ngono Bernadette','+237 655 345 901','Bonabéri','26-40 ans','Féminin','Client régulier','2024-01-11');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Lobe Christophe','+237 670 456 012','New-Bell','18-25 ans','Masculin','Occasionnel','2024-01-18');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Ewane Patricia','+237 691 567 123','Akwa','26-40 ans','Féminin','Client régulier','2024-01-08');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Atangana René','+237 677 678 234','Biyem-Assi','41-55 ans','Masculin','Client régulier','2024-02-01');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Ndjomo Hélène','+237 699 789 345','Ngousso','26-40 ans','Féminin','Occasionnel','2024-02-05');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Tchameni Gérard','+237 655 890 456','Banengo','18-25 ans','Masculin','Client régulier','2024-02-08');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Simo Françoise','+237 670 901 567','Djeleng','26-40 ans','Féminin','Grossiste','2024-02-10');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Djoum Lambert','+237 691 012 678','Bonabéri','41-55 ans','Masculin','Client régulier','2024-02-12');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('Mme Abena Véronique','+237 677 123 901','Mfandena','26-40 ans','Féminin','Client régulier','2024-03-01');
INSERT INTO DIM_CLIENT (nom_client,telephone,quartier,tranche_age,sexe,type_client,date_inscription) VALUES ('M. Essama Bertrand','+237 699 234 012','New-Bell','26-40 ans','Masculin','Occasionnel','2024-03-05');

-- ============================================================
-- ÉTAPE 5 — DIM_FOURNISSEUR : 5 fournisseurs camerounais
-- ============================================================

INSERT INTO DIM_FOURNISSEUR (nom_fournisseur,ville,telephone,delai_livraison_moyen_j,note_fiabilite) VALUES ('NDONGO & Frères','Douala','+237 699 100 200',3,9.0);
INSERT INTO DIM_FOURNISSEUR (nom_fournisseur,ville,telephone,delai_livraison_moyen_j,note_fiabilite) VALUES ('SCI Alimentaire','Yaoundé','+237 677 200 300',5,7.5);
INSERT INTO DIM_FOURNISSEUR (nom_fournisseur,ville,telephone,delai_livraison_moyen_j,note_fiabilite) VALUES ('PROCOS Cameroun','Douala','+237 655 300 400',4,8.0);
INSERT INTO DIM_FOURNISSEUR (nom_fournisseur,ville,telephone,delai_livraison_moyen_j,note_fiabilite) VALUES ('CAFCA','Bafoussam','+237 670 400 500',2,9.5);
INSERT INTO DIM_FOURNISSEUR (nom_fournisseur,ville,telephone,delai_livraison_moyen_j,note_fiabilite) VALUES ('Source Bleue','Bafoussam','+237 691 500 600',1,8.8);

-- ============================================================
-- ÉTAPE 6 — DIM_PAIEMENT : 4 modes de paiement
-- ============================================================

INSERT INTO DIM_PAIEMENT (mode_paiement,statut_paiement,devise) VALUES ('Cash','Payé','FCFA');
INSERT INTO DIM_PAIEMENT (mode_paiement,statut_paiement,devise) VALUES ('MTN MoMo','Payé','FCFA');
INSERT INTO DIM_PAIEMENT (mode_paiement,statut_paiement,devise) VALUES ('Orange Money','Payé','FCFA');
INSERT INTO DIM_PAIEMENT (mode_paiement,statut_paiement,devise) VALUES ('Crédit','En attente','FCFA');

-- ============================================================
-- ÉTAPE 7 — DIM_VENDEUR : 3 vendeurs (1 par boutique)
-- RÈGLE 3 : un vendeur = une seule boutique fixe
-- ============================================================

INSERT INTO DIM_VENDEUR (nom_vendeur,telephone,id_boutique,date_embauche,statut) VALUES ('Mme Tsafack Nadège','+237 677 111 222',1,'2023-06-01','Actif');
INSERT INTO DIM_VENDEUR (nom_vendeur,telephone,id_boutique,date_embauche,statut) VALUES ('M. Fongang Hervé','+237 699 222 333',2,'2023-07-15','Actif');
INSERT INTO DIM_VENDEUR (nom_vendeur,telephone,id_boutique,date_embauche,statut) VALUES ('Mme Njoya Estelle','+237 655 333 444',3,'2023-08-01','Actif');

-- ============================================================
-- ÉTAPE 8 — FAIT_VENTE : 50 transactions sur 6 mois
-- RÈGLE 2 : benefice = montant_total - (quantite × cout_achat)
-- RÈGLE ETL : montant_total = quantite × prix_unitaire
-- ============================================================

INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,3,1,1,1,1,1,5,3500.0,17500.0,0.0,4500.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,5,1,1,2,1,2,3,850.0,2550.0,0.0,690.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (3,8,1,2,3,1,1,4,600.0,2400.0,0.0,680.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (6,10,1,1,4,1,3,2,1200.0,2400.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (9,15,1,2,1,1,1,6,400.0,2400.0,200.0,580.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (13,18,1,1,5,1,2,3,450.0,1350.0,0.0,420.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (14,22,1,2,3,1,1,4,400.0,1600.0,0.0,520.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (10,25,1,1,2,1,2,2,500.0,1000.0,0.0,80.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,4,2,1,6,2,1,8,3500.0,28000.0,0.0,7200.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (7,7,2,4,7,2,3,3,750.0,2250.0,0.0,720.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (5,12,2,3,8,2,1,5,250.0,1250.0,0.0,450.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (8,16,2,5,9,2,2,6,300.0,1800.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (11,20,2,1,10,2,3,4,500.0,2000.0,0.0,160.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,6,3,1,11,3,1,10,3500.0,35000.0,500.0,8500.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,9,3,1,12,3,2,5,850.0,4250.0,0.0,1150.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (15,14,3,3,13,3,1,3,700.0,2100.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (4,19,3,2,14,3,3,8,200.0,1600.0,0.0,560.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (12,24,3,2,15,3,1,6,150.0,900.0,0.0,330.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,35,1,1,1,1,1,6,3500.0,21000.0,0.0,5400.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (6,38,1,1,16,1,2,2,1200.0,2400.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (3,42,1,2,17,1,1,5,600.0,3000.0,0.0,850.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (14,46,1,2,4,1,3,3,400.0,1200.0,200.0,190.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (9,50,1,2,3,1,1,4,400.0,1600.0,0.0,520.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (7,36,2,4,7,2,1,4,750.0,3000.0,0.0,960.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,40,2,1,18,2,2,7,3500.0,24500.0,0.0,6300.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (8,44,2,5,9,2,3,8,300.0,2400.0,0.0,880.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (11,48,2,1,10,2,2,3,500.0,1500.0,0.0,120.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,37,3,1,11,3,1,6,850.0,5100.0,0.0,1380.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (13,41,3,1,12,3,2,4,450.0,1800.0,0.0,560.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (15,45,3,3,19,3,1,2,700.0,1400.0,0.0,440.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (5,49,3,3,13,3,3,7,250.0,1750.0,0.0,630.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,62,1,1,21,1,1,5,3500.0,17500.0,0.0,4500.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (6,65,1,1,1,1,2,3,1200.0,3600.0,0.0,990.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,70,1,1,4,1,1,4,850.0,3400.0,0.0,920.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (10,75,1,1,16,1,2,5,500.0,2500.0,0.0,200.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (7,63,2,4,7,2,3,6,750.0,4500.0,0.0,1440.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,68,2,1,6,2,1,9,3500.0,31500.0,500.0,7600.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (3,73,2,2,18,2,2,4,600.0,2400.0,0.0,680.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (5,78,2,3,20,2,1,6,250.0,1500.0,0.0,540.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (13,64,3,1,12,3,2,5,450.0,2250.0,0.0,700.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,69,3,1,22,3,1,7,850.0,5950.0,0.0,1610.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (15,74,3,3,13,3,3,3,700.0,2100.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,93,1,1,1,1,1,6,3500.0,21000.0,0.0,5400.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (8,95,2,5,9,2,2,9,300.0,2700.0,0.0,990.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (14,97,3,2,14,3,3,5,400.0,2000.0,0.0,650.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (6,100,1,1,16,1,1,2,1200.0,2400.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (7,102,2,4,7,2,4,4,750.0,3000.0,0.0,960.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (12,105,3,2,15,3,2,8,150.0,1200.0,0.0,440.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,122,1,1,2,1,1,7,3500.0,24500.0,0.0,6300.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (9,125,2,2,18,2,3,5,400.0,2000.0,200.0,450.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,128,3,1,11,3,2,6,850.0,5100.0,0.0,1380.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (11,131,1,1,4,1,3,3,500.0,1500.0,0.0,120.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (5,134,2,3,8,2,1,8,250.0,2000.0,0.0,720.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (13,137,3,1,12,3,1,5,450.0,2250.0,0.0,700.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (3,140,1,2,21,1,2,4,600.0,2400.0,0.0,680.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (15,143,2,3,19,2,3,3,700.0,2100.0,0.0,660.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (7,146,3,4,22,3,2,6,750.0,4500.0,0.0,1440.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (14,149,1,2,3,1,1,4,400.0,1600.0,0.0,520.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (1,153,1,1,1,1,2,10,3500.0,35000.0,1000.0,8000.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (6,156,2,1,7,2,1,4,1200.0,4800.0,0.0,1320.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (2,159,3,1,12,3,3,7,850.0,5950.0,0.0,1610.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (8,162,1,5,16,1,2,10,300.0,3000.0,0.0,1100.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (10,165,2,1,10,2,2,5,500.0,2500.0,0.0,200.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (3,168,3,2,13,3,1,6,600.0,3600.0,0.0,1020.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (14,171,1,2,4,1,3,5,400.0,2000.0,0.0,650.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (9,174,2,2,18,2,1,8,400.0,3200.0,0.0,1040.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (13,177,3,1,11,3,2,6,450.0,2700.0,0.0,840.0,1);
INSERT INTO FAIT_VENTE (id_produit,id_temps,id_boutique,id_fournisseur,id_client,id_vendeur,id_paiement,quantite_vendue,prix_unitaire_fcfa,montant_total_fcfa,remise_fcfa,benefice_fcfa,nb_transactions) VALUES (5,180,1,3,1,1,1,5,250.0,1250.0,0.0,450.0,1);

-- ============================================================
-- ÉTAPE 9 — FAIT_STOCK : niveaux de stock (inventaires mensuels)
-- statut : Normal | Critique | Rupture
-- ============================================================

INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,1,50,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,1,1,30,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (3,1,1,25,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (6,1,1,15,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,2,1,45,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (7,2,1,20,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (5,2,1,30,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,1,60,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,3,1,25,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (15,3,1,18,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,32,35,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (6,1,32,8,5,'Critique');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (3,1,32,18,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,2,32,28,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (7,2,32,12,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,32,42,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,3,32,6,5,'Critique');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,61,22,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,1,61,15,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,2,61,15,10,'Critique');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (3,2,61,20,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,61,28,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (15,3,61,10,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (6,1,92,3,5,'Rupture');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,92,18,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (7,2,92,4,5,'Critique');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,92,22,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,3,92,2,5,'Rupture');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,122,40,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (6,1,122,12,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,2,122,35,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (5,2,122,22,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,122,50,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (13,3,122,16,5,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,1,153,28,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (9,1,153,3,5,'Rupture');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,2,153,20,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (7,2,153,8,5,'Critique');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (1,3,153,35,10,'Normal');
INSERT INTO FAIT_STOCK (id_produit,id_boutique,id_temps,quantite_disponible,seuil_reappro,statut_stock) VALUES (2,3,153,10,5,'Normal');

-- ============================================================
-- ÉTAPE 10 — FAIT_ACHAT : commandes passées aux fournisseurs
-- montant_achat = quantite × cout_achat du produit
-- ============================================================

INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,1,80,208000.0,'2024-01-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,3,1,60,25800.0,'2024-01-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,2,1,40,24800.0,'2024-01-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,5,1,50,8000.0,'2024-01-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,1,30,15300.0,'2024-01-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (5,8,1,70,13300.0,'2024-01-02');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,6,1,25,21750.0,'2024-01-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,14,1,45,12150.0,'2024-01-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,32,60,156000.0,'2024-02-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,32,25,12750.0,'2024-02-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,15,32,30,14400.0,'2024-02-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (5,8,32,50,9500.0,'2024-02-02');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,3,32,40,17200.0,'2024-02-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,2,32,35,21700.0,'2024-02-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,61,70,182000.0,'2024-03-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,61,30,15300.0,'2024-03-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,9,61,50,13500.0,'2024-03-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,5,61,40,6400.0,'2024-03-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,13,61,35,10850.0,'2024-03-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (5,8,61,60,11400.0,'2024-03-02');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,92,90,234000.0,'2024-04-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,3,92,50,21500.0,'2024-04-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,92,30,15300.0,'2024-04-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,15,92,25,12000.0,'2024-04-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,6,92,20,17400.0,'2024-04-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,122,75,195000.0,'2024-05-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (5,8,122,80,15200.0,'2024-05-02');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,5,122,45,7200.0,'2024-05-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,14,122,40,10800.0,'2024-05-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,122,30,15300.0,'2024-05-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,1,153,100,260000.0,'2024-06-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (1,2,153,50,31000.0,'2024-06-04');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (4,7,153,35,17850.0,'2024-06-03');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (2,9,153,55,14850.0,'2024-06-06');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (3,15,153,30,14400.0,'2024-06-05');
INSERT INTO FAIT_ACHAT (id_fournisseur,id_produit,id_temps,quantite_commandee,montant_achat_fcfa,date_livraison_effective) VALUES (5,8,153,90,17100.0,'2024-06-02');

-- ============================================================
-- FIN DU SCRIPT SQL 02
-- Auteur  : Membre 3 — IAR418
-- Prochain : 03_olap_queries.sql (Membre 5)
-- ============================================================