FROM eclipse-temurin:21-jre

ARG JAR_FILE
ARG SOURCE_REPOSITORY
ARG SOURCE_BRANCH

LABEL org.opencontainers.image.source="${SOURCE_REPOSITORY}"
LABEL org.opencontainers.image.revision="${SOURCE_BRANCH}"

WORKDIR /app

COPY ${JAR_FILE} app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
