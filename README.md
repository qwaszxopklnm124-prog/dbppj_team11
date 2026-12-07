# 사진 촬영 장소 및 촬영 정보 관리 프로그램

데이터베이스프로그래밍 11조 팀 프로젝트

## 1. 프로젝트 개요

기존 사진 촬영 장소 및 촬영 정보 관리 데이터베이스를 기반으로 Oracle DBMS와 Java JDBC를 연동하여 촬영 장소 검색, 사진 정보 관리 및 촬영횟수 집계 기능을 구현하였다.

## 2. 개발 환경

- IDE: IntelliJ IDEA
- Language: Java (JDK 21)
- GUI: Java Swing
- DBMS: Oracle Database XE
- JDBC Driver: ojdbc8.jar

## 3. 주요 구현 기능

- 지역, 촬영유형, 이용요금에 따른 촬영 장소 복합 조건 검색
- 촬영횟수 기준 오름차순, 내림차순 정렬로 변경 및 기본 정렬로 복귀 가능
- 전체 사진 정보 및 촬영장소별 사진 정보 조회
- 사진 선택 시 전체 촬영 정보 자동 입력
- 사진 정보 등록 및 삭제
- 저장 프로시저를 이용한 촬영횟수 일괄 갱신
- 트리거를 이용한 사진 등록 및 삭제 시 촬영횟수 자동 갱신
- 데이터 변경 시 GUI 조회 결과 자동 갱신

## 4. 주요 변경 및 추가 사항

- 기존 촬영장소 테이블에 촬영횟수 속성 추가
- 저장 프로시저 `SYNC_PHOTO_COUNT` 구현
- 트리거 `TRG_UPDATE_PHOTO_COUNT` 구현
- Java Swing 기반 GUI 및 JDBC 연동 구현
- JTabbedPane을 이용한 촬영 장소 및 사진 정보 조회 화면 구분
- 촬영횟수 정렬 버튼 및 현재 정렬 상태 표시 기능 추가
- 테이블 행 선택 시 장소ID 및 전체 사진 정보 자동 입력 기능 구현
- 장소ID를 이용한 장소명 및 해당 장소의 사진 정보 조회 기능 추가
- 사진 등록 및 삭제, 새로고침 시 장소별 사진 조회 조건 유지
- SQL 파일을 용도별로 분리하고 기능 테스트용 파일 추가

## 5. 프로젝트 파일 구성

### src

| 파일명 | 설명 |
|---|---|
| Main.java | 프로그램 실행 |
| DBManager.java | JDBC 연결 및 SQL 실행 |
| MainFrame.java | GUI 구성 및 이벤트 처리 |

### sql

| 파일명 | 설명 |
|---|---|
| 01_create.sql | DB 사용자 생성 및 권한 부여 |
| 02_schema.sql | 테이블 생성 및 데이터 입력 |
| 03_schema_update.sql | 촬영횟수 속성 추가 |
| 04_procedure.sql | 저장 프로시저 정의 및 초기 집계 |
| 05_trigger.sql | 트리거 정의 |
| 06_test.sql | 기능 테스트용 SQL |
| 07_add_photo_foreign_keys.sql | 기존 DB에 사진 테이블의 사용자ID·장소ID 외래키를 추가하는 마이그레이션 |

### lib

- ojdbc8.jar: Oracle JDBC 드라이버

## 6. 참고 사항

- 새 데이터베이스를 처음 구축할 때는 SQL 파일을 01~05번 순서대로 실행한다. 수정된 02_schema.sql에는 사진 테이블의 사용자ID 및 장소ID 외래키가 포함되어 있다.
- 기존 데이터베이스에 원본 02_schema.sql을 이미 적용한 경우에는 데이터 참조 무결성을 먼저 확인한 뒤 07_add_photo_foreign_keys.sql을 1회 실행한다. 수정된 02_schema.sql을 새로 구축한 데이터베이스에 적용한 경우 07번 파일을 중복 실행하지 않는다.
- 06_test.sql은 기능 확인을 위한 테스트용 파일로 필수 실행 대상이 아니다.
- 01_create.sql에는 기존 CAMERA 사용자를 DROP USER ... CASCADE로 삭제하는 명령이 포함되어 있다. 기존 CAMERA 사용자와 데이터가 있는 환경에서는 실행하지 않는다.
- DB 접속 정보가 다른 경우 DBManager.java의 URL, USER, PASSWORD 설정을 실제 개발 환경에 맞게 수정한다.
- 07번 외래키는 기본 삭제 규칙(NO ACTION)을 사용하므로 참조 중인 사용자 또는 촬영장소는 사진 데이터가 남아 있는 동안 삭제할 수 없다.