# Boutique Kamga — Entrepôt de Données IAR418

Projet académique — Université de Dschang · Master 1 · 2025–2026  
UV : IAR418 — Fouille de Données / Entrepôt de Données  
Superviseur : Dr. AZANGUEZET BENOIT

## Description

Système décisionnel complet pour le suivi commercial des boutiques  
de M. Kamga Jean — PostgreSQL · Spring Boot · React

## Architecture

- **Base de données** : PostgreSQL 15+
- **Backend** : Spring Boot 3.2 + Spring Security JWT
- **Frontend** : React (repo séparé)

## Structure du projet
boutique-kamga-backend/
├── database/
│   ├── schema/     → Script SQL 01 création des tables
│   ├── data/       → Script SQL 02 insertion des données
│   └── analytics/  → Script SQL 03 requêtes OLAP
├── backend/        → Projet Spring Boot
└── docs/           → Documents du projet
## Équipe

| Membre | Rôle |
|--------|------|
| Membre 1 | Chef de projet |
| Membre 2 | Base de données PostgreSQL |
| Membre 3 | ETL et données |
| Membre 4 | Spring Boot sécurité |
| Membre 5 | Spring Boot services OLAP |
| Membre 6 | Frontend React |

## Lancer le projet

### Prérequis
- PostgreSQL 15+
- Java 17+
- Maven 3.8+

### Base de données
```bash
psql -U postgres -c "CREATE DATABASE boutique_kamga;"
psql -U postgres -d boutique_kamga -f database/schema/01_create_tables.sql
psql -U postgres -d boutique_kamga -f database/data/02_insert_data.sql
```

### Backend
```bash
cd backend
mvn spring-boot:run
```

API disponible sur : http://localhost:8080/api




boutique-kamga-backend/
│
├── database/
│   ├── schema/
│   │   └── 01_create_tables.sql   ✅ Membre 2
│   ├── data/
│   │   └── 02_insert_data.sql     ⏳ Membre 3
│   └── analytics/
│       └── 03_olap_queries.sql    ⏳ Membre 5
│
├── backend/
│   ├── src/main/java/com/iar418/boutiquekamga/
│   │   ├── controller/            ⏳ Membres 4 et 5
│   │   ├── service/               ⏳ Membres 4 et 5
│   │   ├── repository/            ⏳ Membres 4 et 5
│   │   ├── entity/                ⏳ Membre 4
│   │   └── security/              ⏳ Membre 4
│   └── src/main/resources/
│       └── application.properties ✅ configuré
│
├── docs/
│   └── (documents du projet)
│
└── README.md                      ✅