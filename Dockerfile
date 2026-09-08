FROM eclipse-temurin:21-jre

WORKDIR /app

# Download/copy the already-published JAR here

COPY app.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]