-- 촬영횟수 컬럼 추가
ALTER TABLE "촬영장소"
ADD "촬영횟수" NUMBER(10) DEFAULT 0 NOT NULL;

-- 촬영횟수 제약조건 추가
ALTER TABLE "촬영장소"
ADD CONSTRAINT CK_PHOTO_COUNT
CHECK ("촬영횟수" >= 0);

-- 컬럼 추가 확인
SELECT * FROM "촬영장소"
ORDER BY "장소ID";