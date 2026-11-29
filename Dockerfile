# syntax=docker/dockerfile:1.7

############################
# Stage 1: build the WAR
############################
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Resolve dependencies first so this layer is cached until pom.xml changes.
# The BuildKit cache mount also keeps ~/.m2 across builds.
COPY pom.xml .
RUN --mount=type=cache,target=/root/.m2 \
    mvn -B -q dependency:go-offline

COPY src ./src
RUN --mount=type=cache,target=/root/.m2 \
    mvn -B -q -o package -DskipTests

############################
# Stage 2: runtime on WildFly
############################
FROM quay.io/wildfly/wildfly:42.0.0.Final-jdk21

# Deploy as ROOT.war -> served at "/" (no /WebSite context path).
COPY --from=build --chown=jboss:jboss /app/target/WebSite.war \
     /opt/jboss/wildfly/standalone/deployments/ROOT.war

# Container-aware JVM sizing instead of fixed heap values.
ENV JAVA_OPTS="-XX:MaxRAMPercentage=75 -XX:+UseContainerSupport -Djava.net.preferIPv4Stack=true"

EXPOSE 8080

# Image already runs as the non-root 'jboss' user.
CMD ["/opt/jboss/wildfly/bin/standalone.sh", "-b", "0.0.0.0"]
