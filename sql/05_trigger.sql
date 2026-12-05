CREATE OR REPLACE TRIGGER TRG_UPDATE_PHOTO_COUNT
AFTER INSERT OR DELETE ON "사진"
FOR EACH ROW
BEGIN
    IF INSERTING THEN

        UPDATE "촬영장소"
        SET "촬영횟수" = "촬영횟수" + 1
        WHERE "장소ID" = :NEW."장소ID";

    ELSIF DELETING THEN

        UPDATE "촬영장소"
        SET "촬영횟수" = "촬영횟수" - 1
        WHERE "장소ID" = :OLD."장소ID";

    END IF;
END;
/