-- 07_add_photo_foreign_keys.sql
-- 사진 테이블의 사용자ID와 장소ID에 외래키를 추가하는 마이그레이션 스크립트
-- 기존 CAMERA 스키마에 02_schema.sql을 이미 적용한 경우에만 1회 실행한다.
-- 02_schema.sql을 수정한 새 프로젝트를 처음 구축하는 경우에는 이 파일을 다시 실행하지 않는다.

ALTER TABLE "사진"
ADD CONSTRAINT "사진_사용자_FK"
FOREIGN KEY ("사용자ID")
REFERENCES "사용자" ("사용자ID");

ALTER TABLE "사진"
ADD CONSTRAINT "사진_촬영장소_FK"
FOREIGN KEY ("장소ID")
REFERENCES "촬영장소" ("장소ID");
