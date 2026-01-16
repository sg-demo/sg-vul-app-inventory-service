# syntax=docker/dockerfile:1
# Service: inventory-service
# Owner: team-fulfillment
# Image: registry.sg-vul-app.example/inventory-service
FROM amazoncorretto:21.0.3-al2023 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:21.0.3-al2023
WORKDIR /opt/app
COPY --from=build /src/target/inventory-service.jar /opt/app/inventory-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/inventory-service.jar"]
