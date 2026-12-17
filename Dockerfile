# syntax=docker/dockerfile:1

# Этап сборки: компиляция Java-приложения с помощью Maven и JDK 17.
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /workspace

# Сначала копируем Maven-дескриптор, чтобы загрузку зависимостей можно было закэшировать.
COPY pom.xml ./
RUN mvn --batch-mode --no-transfer-progress dependency:go-offline

# Добавляем исходный код приложения и собираем исполняемый JAR.
COPY src ./src
RUN mvn --batch-mode --no-transfer-progress -DskipTests package \
    && cp target/java-text-statistics-*.jar /workspace/app.jar

# Этап выполнения: включаются только JRE и исполняемый JAR.
FROM eclipse-temurin:17-jre-jammy AS runtime
WORKDIR /app

COPY --from=build /workspace/app.jar /app/app.jar

# Запуск от имени непривилегированного пользователя (не root).
USER 10001:10001

ENTRYPOINT ["java", "-jar", "/app/app.jar"]