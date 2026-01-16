# Service: inventory-service
# Owner: team-fulfillment
# Image: registry.sg-vul-app.example/inventory-service
ARG APP_VERSION=4.2.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:11-jre
LABEL org.opencontainers.image.title="inventory-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/inventory-service.jar /opt/app/inventory-service.jar
RUN mkdir -p /opt/app/logs
USER 10001
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/inventory-service.jar"]
