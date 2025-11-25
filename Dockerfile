# --- Étape 1 : Construction (Build) ---
# On utilise une image Maven avec Java 22 pour compiler le projet
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# On copie d'abord le pom.xml pour profiter du cache Docker (les dépendances ne seront retéléchargées que si le pom change)
COPY pom.xml .

RUN mvn dependency:go-offline
COPY src ./src


RUN mvn clean package -DskipTests


FROM quay.io/wildfly/wildfly:latest


EXPOSE 8080 9990


COPY --from=build /app/target/*.war /opt/jboss/wildfly/standalone/deployments/app.war


CMD ["/opt/jboss/wildfly/bin/standalone.sh", "-b", "0.0.0.0", "-bmanagement", "0.0.0.0"]