-- 사진 등록 전 확인
SELECT "장소ID", "촬영횟수"
FROM "촬영장소"
WHERE "장소ID" = 'LOC001';

-- 사진 등록
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드")
values ('PHO101','U001','LOC001','CAM001','LEN005',to_date('25/07/10','RR/MM/DD'),100,1.4,'1/250');

-- 사진 등록 후
SELECT "장소ID", "촬영횟수"
FROM "촬영장소"
WHERE "장소ID" = 'LOC001';

-- 사진 삭제
delete from "사진"
where "사진ID" = 'PHO101';

-- 사진 삭제 후 확인
SELECT "장소ID", "촬영횟수"
FROM "촬영장소"
WHERE "장소ID" = 'LOC001';


-- 임의로 촬영횟수 변경
UPDATE "촬영장소"
SET "촬영횟수" = 999
WHERE "장소ID" = 'LOC001';

COMMIT;

-- 변경 후 확인
SELECT "장소ID", "촬영횟수"
FROM "촬영장소"
WHERE "장소ID" = 'LOC001';

