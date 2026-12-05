CREATE OR REPLACE PROCEDURE SYNC_PHOTO_COUNT
IS
BEGIN
    UPDATE "촬영장소" L
    SET "촬영횟수" = (
        SELECT COUNT(*)
        FROM "사진" P
        WHERE P."장소ID" = L."장소ID"
    );
END;
/

-- 프로시저 실행
EXEC SYNC_PHOTO_COUNT;

COMMIT;

-- 실행 결과 확인
SELECT * FROM "촬영장소"
ORDER BY "장소ID";