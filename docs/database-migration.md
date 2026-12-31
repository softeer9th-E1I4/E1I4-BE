# DB migration

테이블은 Flyway로 관리합니다. JPA는 `ddl-auto: validate`로 설정되어 있어 테이블을 만들거나 바꾸지 않고, Entity와 테이블이 맞는지만 확인합니다.

## 동작 방식

1. 애플리케이션이나 테스트가 시작되면 Flyway가 `src/main/resources/db/migration`의 SQL 파일을 확인합니다.
2. 아직 적용되지 않은 파일을 번호 순서대로 실행하고, 적용 기록을 `flyway_schema_history` 테이블에 남깁니다.
3. JPA가 Entity와 테이블을 비교합니다. 맞지 않으면 애플리케이션이 시작하지 않습니다.

## 파일 이름

```
V<번호>__<설명>.sql
```

- `V` 뒤에 번호를 쓰고, 밑줄 두 개 뒤에 설명을 씁니다.
- 설명은 영문 소문자와 밑줄로 씁니다.
- 예: `V1__create_user.sql`, `V2__add_user_email_index.sql`

## Entity를 추가하거나 바꿀 때

1. Entity를 작성하거나 수정합니다.
2. 그 변경에 맞는 SQL 파일을 다음 번호로 추가합니다.
3. `./gradlew test`를 실행해 migration이 적용되고 `validate`를 통과하는지 확인합니다.

Entity와 SQL 파일은 같은 PR에 넣습니다.

## 주의할 점

- **이미 `develop`에 병합된 SQL 파일은 고치지 않습니다.** Flyway가 내용이 바뀐 것을 감지해 시작을 막습니다. 변경은 새 번호의 파일로 추가합니다.
- **번호가 겹치지 않게 합니다.** 두 PR이 같은 번호를 쓰면 나중에 병합되는 쪽이 번호를 올려야 합니다.
- **Entity만 고치고 SQL 파일을 빠뜨리면 테스트와 CI가 실패합니다.**

## 로컬 DB를 처음부터 다시 만들고 싶을 때

로컬 DB의 테이블을 모두 지우고 애플리케이션을 다시 실행하면 Flyway가 처음부터 다시 적용합니다. 운영 DB에서는 하지 않습니다.
