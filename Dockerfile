ARG JAVA_VERSION=21

# ----Build Stage -----------
FROM maven:3.9-eclipse-temurin-${JAVA_VERSION} as build
WORKDIR /build
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src /.src
RUN mvn clean package -DskipTests



# ----RUNtime Stage -----------
FROM eclipse-temurin:${JAVA_VERSION}-jre
WORKDIR /app

RUN groupadd -r -g 10001 app & useradd -r -u 10002 -g app app
# ----DEFAULT  ONLY  -----------
ENV SPRING_DATASOURCE_URL=""
ENV SPRING_DATASOURCE_USERNAME=""
ENV SPRING_DATASOURCE_PASSWORD=""

COPY --from=build /build/target/Order-Service.jar app.jar
EXPOSE 8080
USER app
ENTRYPOINT ["java", "-jar", "app.jar"]


