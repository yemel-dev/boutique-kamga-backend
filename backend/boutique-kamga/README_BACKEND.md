# Backend Spring Boot — Boutique Kamga (IAR418)

Ce livrable couvre l'avancement des tâches **Membre 4** (Sécurité & Structure)
et **Membre 5** (Services métier & OLAP) telles que définies dans
`Repartition_Taches_IAR418.docx` §5.3.

## Ce qui a été fait

### Membre 4 — Backend Spring Boot (Sécurité & Structure)
- ✅ Structure du projet Maven (`pom.xml` complété avec JWT `jjwt` + cache)
- ✅ Connexion PostgreSQL via Spring Data JPA (`application.properties`, déjà fourni)
- ✅ 10 entités JPA correspondant aux 9 tables du CDC + `Utilisateur` (voir note ci-dessous)
- ✅ Authentification JWT complète : `JwtUtils`, `JwtAuthenticationFilter`,
  `JwtAuthenticationEntryPoint`, `CustomUserDetailsService`
- ✅ `SecurityConfig` avec les 3 rôles (ADMIN, VENDEUR, PROPRIETAIRE) et des
  règles d'autorisation par endpoint (CDC §7.3)
- ✅ `GlobalExceptionHandler` (404, 401, erreurs de validation, 500)
- ✅ Tests unitaires : `VenteServiceTest`, `OlapControllerTest`

### Membre 5 — Backend Spring Boot (Services OLAP & API)
- ✅ `FaitVenteRepository` + `VenteService` (CRUD complet sur FAIT_VENTE,
  avec calcul automatique de `montant_total_fcfa` et `benefice_fcfa` — Règle 2)
- ✅ `VenteController` : `POST/GET/DELETE /ventes`, filtres par boutique et période
- ✅ `03_olap_queries.sql` (déjà fourni) repris tel quel dans `OlapRepository`
  (12 requêtes natives, une par KPI)
- ✅ `OlapService` avec cache en mémoire (`@Cacheable`) pour respecter
  l'exigence de performance < 3s (CDC §3.3)
- ✅ `OlapController` : 12 endpoints REST, un par KPI, sous `/olap/...`

## ⚠️ Point à valider avec le Membre 2 et le Chef de Projet

Le CDC v3.0 définit un schéma analytique (9 tables) mais **ne prévoit pas de
table de comptes utilisateurs**, alors que la sécurité JWT (§7.3) l'exige.
J'ai ajouté une table complémentaire `UTILISATEUR` dans
`sql/02_create_utilisateurs_table.sql` (à exécuter après `01_create_tables.sql`,
sans toucher au script du Membre 2). Elle relie optionnellement un compte de
rôle VENDEUR à sa fiche `DIM_VENDEUR`. À faire valider en réunion technique (J5).

Trois comptes de démonstration sont créés automatiquement au démarrage
(`DataInitializer`) : `admin`, `kamga.jean`, `vendeur.douala` — mot de passe
`password123` pour les trois (à changer avant toute démo publique).

## Endpoints disponibles (préfixe `/api`, cf. `server.servlet.context-path`)

| Méthode | URL | Rôle requis |
|---|---|---|
| POST | `/api/auth/login` | public |
| POST | `/api/ventes` | VENDEUR, ADMIN |
| GET | `/api/ventes`, `/api/ventes/{id}`, `/api/ventes/boutique/{id}`, `/api/ventes/periode` | VENDEUR, ADMIN, PROPRIETAIRE |
| DELETE | `/api/ventes/{id}` | ADMIN |
| GET | `/api/olap/produits-plus-vendus` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/chiffre-affaires-mensuel` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/panier-moyen-client` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/marge-produit` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/performance-boutique` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/fournisseurs-fiables` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/taux-rotation-stock` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/ventes-saison` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/clients-fideles` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/valeur-vie-client` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/ventes-mode-paiement` | PROPRIETAIRE, ADMIN |
| GET | `/api/olap/taux-rupture-stock` | PROPRIETAIRE, ADMIN |

## ⚠️ Important — je n'ai pas pu compiler ce projet ici

Le sandbox où je travaille n'a pas accès à Maven Central (seuls npm/pypi/GitHub
sont autorisés dans ce réseau), donc je n'ai pas pu lancer `mvn compile` ni
`mvn test` pour vérifier que ça build. Deux points à vérifier en priorité
en local :

1. **Les artefacts de test du `pom.xml`** (`spring-boot-starter-data-jpa-test`,
   `spring-boot-starter-security-test`, `spring-boot-starter-webmvc-test`,
   `spring-boot-starter-validation-test`) ne sont pas des noms standards de
   Spring Boot à ma connaissance (habituellement un seul
   `spring-boot-starter-test` couvre tout). À vérifier que ces artefacts
   existent bien pour la version `4.1.0` du parent que vous utilisez —
   sinon remplacer par `spring-boot-starter-test` (scope `test`).
2. **`spring-boot-starter-webmvc`** (sans le `-test`) — le nom standard est
   habituellement `spring-boot-starter-web`. Si le build échoue sur cette
   dépendance, c'est la première chose à corriger.

## Prochaines étapes suggérées

- Membre 4 : exécuter `sql/02_create_utilisateurs_table.sql`, lancer
  `mvn spring-boot:run`, tester `/auth/login` avec Postman
- Membre 5 : tester chaque endpoint `/olap/*` contre les 68 ventes /
  40 relevés de stock / 36 achats déjà insérés par le Membre 3
- Ajouter `springdoc-openapi` pour générer la doc Swagger mentionnée
  dans le plan de répartition (§4, tâche Membre 4)
- Coordination avec le Membre 6 : partager ce README + les 12 endpoints
  OLAP pour brancher les graphiques Recharts
