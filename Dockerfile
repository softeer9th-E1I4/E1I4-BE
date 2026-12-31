# 실행 전에 ./gradlew bootJar 로 build/libs 에 jar 를 만들어 두어야 한다.

# 1단계: jar 를 계층별로 풀어 둔다. 의존성 계층이 캐시되어 다시 빌드할 때 빨라진다.
FROM eclipse-temurin:21-jre AS builder
WORKDIR /builder
ARG JAR_FILE=build/libs/*.jar
COPY ${JAR_FILE} application.jar
RUN java -Djarmode=tools -jar application.jar extract --layers --destination extracted

# 2단계: 실행 이미지
FROM eclipse-temurin:21-jre
WORKDIR /application
RUN useradd --system --create-home spring
USER spring
COPY --from=builder /builder/extracted/dependencies/ ./
COPY --from=builder /builder/extracted/spring-boot-loader/ ./
COPY --from=builder /builder/extracted/snapshot-dependencies/ ./
COPY --from=builder /builder/extracted/application/ ./
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "application.jar"]
