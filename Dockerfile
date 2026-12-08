FROM maven:3.9.9-eclipse-temurin-24 AS build
WORKDIR /server
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:24-jre-alpine
WORKDIR /server
COPY --from=build /server/target/*.jar server.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "server.jar"]