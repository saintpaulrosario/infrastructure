FROM eclipse-temurin:21-jre

ARG JAR_FILE
ARG SOURCE_REPOSITORY

LABEL org.opencontainers.image.source="${SOURCE_REPOSITORY}"

WORKDIR /app

COPY ${JAR_FILE} app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]