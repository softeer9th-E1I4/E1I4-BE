# 시작하기

로컬에서 E1I4-BE를 실행하고 개발하는 방법입니다.

## 준비물

- JDK 21
- Docker: 테스트가 MySQL 컨테이너를 띄우므로 켜져 있어야 합니다.
- 접속할 MySQL 8.4: 로컬 실행에 필요합니다. 테스트에는 필요 없습니다.

## 환경 변수

`.env.example`을 복사해 `.env`를 만들고 값을 채웁니다.

```bash
cp .env.example .env
```

| 변수 | 설명 |
| --- | --- |
| `DB_URL` | `jdbc:mysql://<호스트>:<포트>/<DB 이름>` 형식의 접속 주소 |
| `DB_USERNAME` | DB 사용자 |
| `DB_PASSWORD` | DB 비밀번호 |

`.env`는 커밋하지 않습니다. 새 환경 변수를 추가하면 `.env.example`에도 이름을 추가합니다. 값은 비워 둡니다.

## 실행

```bash
./gradlew bootRun
```

시작할 때 Flyway가 `.env`의 DB에 아직 적용되지 않은 migration을 실행합니다. 자세한 내용은 [DB migration](database-migration.md)을 참고하세요.

## 자주 쓰는 명령

| 명령 | 설명 |
| --- | --- |
| `./gradlew build` | 컴파일, 형식 검사, 테스트, jar 생성. CI가 실행하는 명령입니다. |
| `./gradlew test` | 테스트만 실행 |
| `./gradlew spotlessApply` | 코드 형식 자동 정리 |

## 코드 형식

[palantir-java-format](https://github.com/palantir/palantir-java-format)을 Spotless로 적용합니다.

- 형식이 어긋나면 `./gradlew build`와 CI가 실패합니다. 커밋하기 전에 `./gradlew spotlessApply`를 실행하세요.
- IntelliJ에서는 `palantir-java-format` 플러그인을 설치하면 IDE의 코드 정리가 같은 형식을 따릅니다.

## 테스트

테스트는 Testcontainers로 MySQL 컨테이너를 띄워 실행합니다. `.env`의 DB에는 접속하지 않습니다.

- Docker가 꺼져 있으면 테스트가 실패합니다.
- DB가 필요한 테스트 클래스에는 `@Import(TestcontainersConfiguration.class)`를 붙입니다.

## Profile

| profile | 적용되는 경우 | 설정 |
| --- | --- | --- |
| `local` | profile을 지정하지 않았을 때 (로컬, 테스트, CI) | 실행되는 SQL과 바인딩 값을 로그로 출력 |
| `prod` | `SPRING_PROFILES_ACTIVE=prod`로 실행했을 때 | Swagger UI와 API 문서 비활성화 |

공통 설정은 `application.yaml`에, profile별 설정은 `application-<profile>.yaml`에 둡니다. 접속 정보와 비밀값은 profile 파일에 적지 않고 환경 변수로 받습니다.

## Docker 이미지

```bash
./gradlew bootJar
docker build -t e1i4-be .
```

`Dockerfile`은 `build/libs`의 jar를 복사하므로 `bootJar`를 먼저 실행해야 합니다. 컨테이너를 실행할 때는 위 환경 변수를 넘겨야 합니다.
