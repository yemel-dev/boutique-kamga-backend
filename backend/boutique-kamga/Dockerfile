# ══════════════════════════════════════════════════════════════
#  Dockerfile — Boutique Kamga IAR418
#  Build multi-étapes : compile avec Maven, exécute avec un JRE léger
# ══════════════════════════════════════════════════════════════

# ── Étape 1 : compilation ────────────────────────────────────
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copier d'abord le pom.xml pour profiter du cache Docker sur les dépendances
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copier le reste du code source et builder le jar
COPY src ./src
RUN mvn clean package -DskipTests -B

# ── Étape 2 : exécution ───────────────────────────────────────
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copier uniquement le jar généré depuis l'étape de build
COPY --from=build /app/target/*.jar app.jar

# Render fournit dynamiquement le port via la variable PORT
EXPOSE 8090

ENTRYPOINT ["java", "-jar", "app.jar"]