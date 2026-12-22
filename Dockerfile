FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
RUN useradd -r -u 1001 usuario
COPY --from=build /app/target/*.jar holamundo.jar
RUN chown usuario:usuario /app/holamundo.jar
USER usuario
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "holamundo.jar"]