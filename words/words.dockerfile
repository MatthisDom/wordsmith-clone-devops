# Étape 1 : compilation avec Maven + JDK
FROM maven:alpine AS builder
WORKDIR /app
COPY pom.xml ./
COPY src ./src
RUN mvn verify

# Étape 2 : exécution avec seulement un JRE
FROM eclipse-temurin AS runner
WORKDIR /app
COPY --from=builder /app/target/words.jar ./
COPY --from=builder /app/target/dependency ./dependency
EXPOSE 8080
CMD ["java", "-Xmx8m", "-Xms8m", "-jar", "words.jar"]