--------------------------------------------------------
--  파일이 생성됨 - 목요일-11월-26-2026   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Table 렌즈
--------------------------------------------------------

  CREATE TABLE "렌즈" 
   (	"렌즈ID" VARCHAR2(10 BYTE), 
	"제조사" VARCHAR2(50 BYTE), 
	"모델명" VARCHAR2(200 BYTE), 
	"초점거리" VARCHAR2(50 BYTE)
   ) ;
--------------------------------------------------------
--  DDL for Table 리뷰
--------------------------------------------------------

  CREATE TABLE "리뷰" 
   (	"리뷰ID" VARCHAR2(10 BYTE), 
	"사용자ID" VARCHAR2(10 BYTE), 
	"장소ID" VARCHAR2(10 BYTE), 
	"평점" NUMBER(2,1), 
	"리뷰내용" VARCHAR2(1000 BYTE), 
	"작성일자" DATE DEFAULT SYSDATE
   ) ;
--------------------------------------------------------
--  DDL for Table 사용자
--------------------------------------------------------

  CREATE TABLE "사용자" 
   (	"사용자ID" VARCHAR2(10 BYTE), 
	"비밀번호" VARCHAR2(100 BYTE), 
	"이름" VARCHAR2(50 BYTE), 
	"이메일" VARCHAR2(100 BYTE), 
	"연락처" VARCHAR2(20 BYTE), 
	"가입일자" DATE DEFAULT SYSDATE
   ) ;
--------------------------------------------------------
--  DDL for Table 사진
--------------------------------------------------------

  CREATE TABLE "사진" 
   (	"사진ID" VARCHAR2(10 BYTE), 
	"사용자ID" VARCHAR2(10 BYTE), 
	"장소ID" VARCHAR2(10 BYTE), 
	"카메라ID" VARCHAR2(10 BYTE), 
	"렌즈ID" VARCHAR2(10 BYTE), 
	"촬영일시" DATE, 
	"ISO" NUMBER(5,0), 
	"조리개값" NUMBER(3,1), 
	"셔터스피드" VARCHAR2(20 BYTE)
   ) ;
--------------------------------------------------------
--  DDL for Table 사진_태그
--------------------------------------------------------

  CREATE TABLE "사진_태그" 
   (	"사진ID" VARCHAR2(10 BYTE), 
	"태그ID" VARCHAR2(10 BYTE)
   ) ;
--------------------------------------------------------
--  DDL for Table 촬영장소
--------------------------------------------------------

  CREATE TABLE "촬영장소" 
   (	"장소ID" VARCHAR2(10 BYTE), 
	"장소명" VARCHAR2(100 BYTE), 
	"주소" VARCHAR2(200 BYTE), 
	"지역" VARCHAR2(50 BYTE), 
	"촬영유형" VARCHAR2(20 BYTE), 
	"실내외여부" VARCHAR2(10 BYTE), 
	"이용요금" VARCHAR2(10 BYTE)
   ) ;
--------------------------------------------------------
--  DDL for Table 카메라
--------------------------------------------------------

  CREATE TABLE "카메라" 
   (	"카메라ID" VARCHAR2(10 BYTE), 
	"제조사" VARCHAR2(50 BYTE), 
	"모델명" VARCHAR2(150 BYTE), 
	"센서크기" VARCHAR2(30 BYTE)
   ) ;
--------------------------------------------------------
--  DDL for Table 태그
--------------------------------------------------------

  CREATE TABLE "태그" 
   (	"태그ID" VARCHAR2(10 BYTE), 
	"태그명" VARCHAR2(50 BYTE)
   ) ;
REM INSERTING into "렌즈"
SET DEFINE OFF;
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN001','Schneider','Schneider 28mm Digitar f/2.8','28mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN002','Mamiya','Mamiya 35mm f/3.5','35mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN003','Mamiya','Mamiya 80mm f/2.8','80mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN004','Mamiya','Mamiya 55-110mm f/4.5','55-110mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN005','Mamiya','35mm f/22.0-3.5','35mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN006','Mamiya','120mm f/32.0-4.0','120mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN007','Mamiya','150mm f/32.0-3.5','150mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN008','Schneider','Schneider 80mm Xenotar f/2.8','80mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN009','Schneider','Schneider LS 55mm f/2.8','55mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN010','Schneider','Schneider LS 80mm f/2.8','80mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN011','Schneider','Schneider LS 110mm f/2.8','110mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN012','GoPro','HD2 & compatibles','2.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN013','GoPro','GoPro Hero3+ black & compatibles','15mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN014','GoPro','HERO4','3mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN015','DJI','Phantom Vision FC200 & compatibles','5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN016','AEE','AEE SD19 & compatibles','5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN017','DJI','Phantom 3 Pro','3.6mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN018','GitUp','Git2 & compatibles','3mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN019','GoPro','HERO4 black','3mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN020','DJI','Mavic Pro FC220 & compatibles','4.7mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN021','DJI','FC6310 & compatibles','8.8mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN022','Hasselblad','L1D-20c & compatibles','10mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN023','Hasselblad','L2D-20c & compatibles','12.3mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN024','DJI','FC2103 & compatibles','4.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN025','DJI','FC3411 & compatibles','8.38-8.4mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN026','GoPro','HERO10 Black & compatibles','2.7mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN027','GoPro','HERO11 Black & compatibles','2.7mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN028','DJI','FC3582 & compatibles','6.7mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN029','DJI','FC6310R & compatibles','8.8mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN030','DJI','DJI MFT 15mm F1.7 ASPH','15mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN031','Canon','Canon PowerShot Pro1 & compatibles (Standard)','7.188-50.813mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN032','Canon','Canon PowerShot G3 & compatibles (Standard)','7.188-28.813mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN033','Canon','Canon PowerShot G3 & compatibles, with WC-DC58N','7.19-10.2mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN034','Canon','Canon PowerShot G2 & compatibles (Standard)','7-21mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN035','Canon','Canon PowerShot G2 & compatibles, with Geobartic 0.5x converter','7-12.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN036','Canon','Canon PowerShot G1 & compatibles (Standard)','7-21mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN037','Canon','Canon PowerShot G12 & compatibles (Standard)','6.1-30.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN038','Canon','Canon PowerShot G1X & compatibles (Standard)','15.1-60.4mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN039','Canon','Canon PowerShot G15 & compatibles (Standard)','6.1-30.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN040','Canon','Canon PowerShot SD500 & compatibles (Standard)','7.7-23.1mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN041','Canon','Canon PowerShot SD950 IS & compatibles (Standard)','7.7-28.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN042','Canon','Canon PowerShot SD200 & compatibles (Standard)','5.8-17.4mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN043','Canon','Canon DIGITAL IXUS II & compatibles (Standard)','5.406-10.813mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN044','Canon','Canon DIGITAL IXUS i & compatibles (Standard)','6.406mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN045','Canon','Canon DIGITAL IXUS 400 & compatibles (Standard)','7.406-22.219mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN046','Canon','Canon DIGITAL IXUS 400 & compatibles, with Tiffen MegaPlus 0.56 converter','7.406-22.219mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN047','Canon','Canon PowerShot S70 & compatibles (Standard)','5.813-20.688mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN048','Canon','Canon PowerShot S70 & compatibles, with TC-DC10 2x converter','13.156-20.688mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN049','Canon','Canon PowerShot S30 & compatibles (Standard)','7.094-21.313mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN050','Canon','Canon PowerShot A610 & compatibles (Standard)','7.3-29.2mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN051','Canon','Canon PowerShot A610 & compatibles, with CHDK''s DNG','7.3-29.2mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN052','Canon','Canon PowerShot A510 & compatibles (Standard)','5.813-23.188mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN053','Canon','Canon PowerShot A80 & compatibles (Standard)','7.813-23.406mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN054','Canon','Canon PowerShot A80 & compatibles, with Tiffen 0.56x converter','7.813-23.406mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN055','Canon','Canon PowerShot A80 & compatibles, with Tiffen 2x converter','11.438-23.406mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN056','Canon','Canon PowerShot A70 & compatibles (Standard)','5.406-16.219mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN057','Canon','Canon PowerShot S2 IS & compatibles (Standard)','6-72mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN058','Canon','Canon PowerShot S2 IS & compatibles, with TC-DC58B','16.4-72mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN059','Canon','Canon PowerShot S1 IS & compatibles (Standard)','5.8-58mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN060','Canon','Canon PowerShot Pro90 IS & compatibles (Standard)','7-70mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN061','Canon','Canon PowerShot S5 IS & compatibles (Standard)','6-72mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN062','Canon','Canon PowerShot S5 IS & compatibles, with TC-DC58B','16.4-72mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN063','Canon','Canon DIGITAL IXUS 80 IS & compatibles (Standard)','6.2-18.6mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN064','Canon','Canon PowerShot S90 & compatibles (Standard)','6-22.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN065','Canon','Canon PowerShot A650 IS & compatibles (Standard)','7.4-44.4mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN066','Canon','Canon PowerShot G11 & compatibles (Standard)','6.1-30.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN067','Canon','Canon PowerShot SX150 IS & compatibles (Standard)','5-60mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN068','Canon','Canon PowerShot SX150 IS & compatibles, with CHDK''s DNG','5-60mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN069','Canon','Canon PowerShot SX220 HS & compatibles, with CHDK''s DNG','5-70mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN070','Canon','Canon PowerShot SX220 HS & compatibles (Standard)','5-70mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN071','Canon','Canon PowerShot A1200 & compatibles (Standard)','5-20mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN072','Canon','Canon PowerShot A720 IS & compatibles (Standard)','5.8-34.8mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN073','Canon','Canon PowerShot A640 & compatibles','7.3-29.2mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN074','Canon','Canon PowerShot A640 & compatibles, with WC-DC58N','7.3-29.2mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN075','Canon','Canon PowerShot S120 & compatibles','5.2-26mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN076','Canon','Canon PowerShot SX260 HS & compatibles, with CHDK''s DNG','4.5-90mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN077','Canon','Canon PowerShot S95 & compatibles','6-22.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN078','Canon','Canon IXUS 220 HS & compatibles, with CHDK''s DNG','4.3-21.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN079','Canon','Canon PowerShot G1X Mark II & compatibles','12.5-62.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN080','Canon','Canon PowerShot G1 X Mark III & compatibles (Standard)','15-45mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN081','Canon','G5 X Mark II & compatibles','8.8-44mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN082','Canon','Canon PowerShot A4000 IS & compatibles, with CHDK''s DNG','5-40mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN083','Canon','Canon PowerShot G7 & compatibles (Standard)','7.4-44.4mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN084','Canon','Canon G7 X & compatibles','8.8-36.8mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN085','Canon','Canon PowerShot G9 X & compatibles','10.2-30.6mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN086','Canon','Canon PowerShot S100 & compatibles','5.2-26mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN087','Canon','Canon IXUS 125 HS & compatibles','4.3-21.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN088','Canon','Canon PowerShot SX510 HS & compatibles','4.3-129mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN089','Canon','Canon PowerShot SX510 HS & compatibles, with CHDK''s DNG','4.3-129mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN090','Canon','Canon PowerShot S110 & compatibles','5.2-26mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN091','Canon','Canon PowerShot SX160 IS & compatibles, with CHDK''s DNG','5-80mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN092','Canon','Canon PowerShot A495 & compatibles, with CHDK''s DNG','6.6-21.6mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN093','Canon','Canon PowerShot G16 & compatibles','6.1-30.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN094','Canon','Canon PowerShot SX10 IS','7.9-95.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN095','Canon','Canon PowerShot SX30 IS & compatibles, with CHDK''s DNG','4.3-150.5mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN096','Canon','Canon PowerShot SX50 HS & compatibles','4.3-171.6mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN097','Canon','Canon PowerShot SX60 HS & compatibles','3.8-247mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN098','Canon','Canon PowerShot SX710 HS & compatibles, with CHDK''s DNG','4.5-135mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN099','Canon','Canon PowerShot G3 X & compatibles','8.8-220mm');
Insert into "렌즈" ("렌즈ID","제조사","모델명","초점거리") values ('LEN100','Canon','Canon IXY 220F & compatibles','4.3-21.5mm');
REM INSERTING into "리뷰"
SET DEFINE OFF;
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV001','U001','LOC001',5,'야경이 정말 아름답습니다. 데이트 코스로 강추!',to_date('26/05/01','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV002','U002','LOC002',4.5,'사람이 좀 많긴 하지만 사진은 기가 막히게 나옵니다.',to_date('26/05/02','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV003','U003','LOC003',4,'주차 공간이 협소해서 대중교통 이용을 추천합니다.',to_date('26/05/03','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV004','U004','LOC001',5,'부산 출사지로 최고입니다. 탁 트인 뷰가 인상적이네요.',to_date('26/05/04','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV005','U005','LOC004',3.5,'경치는 좋은데 밤에는 조명이 부족해서 찍기 힘듭니다.',to_date('26/05/05','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV006','U006','LOC005',4.5,'흑백 감성으로 담기 딱 좋은 빈티지한 골목입니다.',to_date('26/05/06','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV007','U007','LOC006',5,'인생샷 건졌습니다! 날씨 좋은 날 무조건 가보세요.',to_date('26/05/07','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV008','U008','LOC001',4,'유명한 이유가 있네요. 렌즈는 광각 챙겨가시는 걸 추천해요.',to_date('26/05/08','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV009','U009','LOC007',4.5,'조용하게 셔터를 즐기며 산책하기 좋은 곳입니다.',to_date('26/05/09','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV010','U010','LOC008',3,'인스타에서 보고 갔는데 생각보다 규모가 작아서 실망했어요.',to_date('26/05/10','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV011','U011','LOC009',5,'햇빛이 예쁘게 떨어지는 오후 4시쯤 방문하는 것을 추천합니다.',to_date('26/05/11','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV012','U012','LOC010',4,'계절마다 다른 느낌이라 가을에 한 번 더 오고 싶네요.',to_date('26/05/12','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV013','U013','LOC001',5,'탁 트인 풍경 덕분에 가슴이 뻥 뚫리는 기분입니다.',to_date('26/05/13','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV014','U014','LOC002',4.5,'가족들과 주말 나들이 겸 사진 찍기 아주 좋습니다.',to_date('26/05/14','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV015','U015','LOC003',3.5,'찾아가는 길이 생각보다 험난했습니다. 편한 신발 필수!',to_date('26/05/15','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV016','U016','LOC004',4,'삼각대 세우고 장노출 찍기 좋은 포인트가 많습니다.',to_date('26/05/16','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV017','U017','LOC005',5,'오래된 건물이 주는 특유의 레트로한 느낌이 좋습니다.',to_date('26/05/17','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV018','U018','LOC006',4.5,'바닷바람이 시원하고 노을 질 때 색감이 정말 예뻐요.',to_date('26/05/18','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV019','U019','LOC007',4,'숲속에 온 듯한 몽환적인 분위기를 낼 수 있는 곳.',to_date('26/05/19','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV020','U020','LOC008',5,'커피도 맛있고 내부 인테리어가 예뻐서 어디서 찍든 화보입니다.',to_date('26/05/20','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV021','U001','LOC002',4.5,'데이트 하러 오기 참 좋은 장소입니다. 추천 꼭!',to_date('26/05/21','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV022','U002','LOC003',4,'생각보다 공간이 좁지만 아기자기한 맛이 있습니다.',to_date('26/05/22','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV023','U003','LOC004',3.5,'그늘이 없어서 여름엔 촬영하기 너무 힘들 것 같네요.',to_date('26/05/23','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV024','U004','LOC005',5,'구석구석 포토존이 숨어있어서 찾는 재미가 있습니다.',to_date('26/05/24','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV025','U005','LOC006',4.5,'뷰파인더로 들여다보는 풍경이 참 예쁜 해변입니다.',to_date('26/05/25','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV026','U006','LOC007',4,'가을에 단풍 들면 꼭 다시 와보고 싶은 공원이에요.',to_date('26/05/26','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV027','U007','LOC008',5,'인테리어 소품 하나하나가 다 감성적입니다.',to_date('26/05/27','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV028','U008','LOC009',4.5,'야경 촬영을 위해 갔는데 시야가 탁 트여 좋았습니다.',to_date('26/05/28','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV029','U009','LOC010',3.5,'유명세에 비해서는 그저 그랬어요. 한 번쯤 가볼 만한 정도?',to_date('26/05/29','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV030','U010','LOC001',5,'역시 명불허전. 부산 최고의 야경 스팟 인정합니다.',to_date('26/05/30','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV031','U011','LOC002',4,'망원렌즈 챙겨가면 재밌는 구도를 많이 찾을 수 있습니다.',to_date('26/05/31','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV032','U012','LOC003',4.5,'낡은 담벼락이 필름 카메라와 아주 잘 어울립니다.',to_date('26/06/01','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV033','U013','LOC004',5,'별 사진 찍으러 갔는데 은하수까지 눈으로 보고 왔습니다.',to_date('26/06/02','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV034','U014','LOC005',4,'골목길 출사 좋아하시는 분들이라면 무조건 만족하실 겁니다.',to_date('26/06/03','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV035','U015','LOC006',4.5,'바다 색깔이 너무 맑아서 해외에 온 듯한 기분이었어요.',to_date('26/06/04','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV036','U016','LOC007',3.5,'벌레가 많으니 산 모기 기피제 꼭 챙겨가세요!',to_date('26/06/05','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV037','U017','LOC008',5,'자연 채광이 너무 좋아서 쇼핑몰 촬영하시는 분들도 많네요.',to_date('26/06/06','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV038','U018','LOC009',4.5,'도심 한가운데 이런 평화로운 장소가 있다니 놀랍습니다.',to_date('26/06/07','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV039','U019','LOC010',4,'조용하게 힐링하면서 사진 찍기 좋은 곳입니다.',to_date('26/06/08','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV040','U020','LOC001',5,'다음에 올 때는 꼭 삼각대 챙겨와서 장노출 찍어야겠습니다.',to_date('26/06/09','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV041','U001','LOC003',4.5,'햇살 좋은 날 가면 정말 그림 같은 풍경이 펼쳐집니다.',to_date('26/06/01','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV042','U002','LOC004',3,'비 오는 날 갔더니 땅이 너무 질어서 고생만 했네요.',to_date('26/06/02','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV043','U003','LOC005',5,'시간이 멈춘 듯한 느낌을 주는 아주 매력적인 장소.',to_date('26/06/03','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV044','U004','LOC006',4.5,'갈매기들이 많아서 역동적인 사진 찍기 아주 좋습니다.',to_date('26/06/04','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV045','U005','LOC007',4,'나무 사이로 들어오는 빛내림이 예술입니다.',to_date('26/06/05','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV046','U006','LOC008',5,'창가 자리에 앉아서 커피 마시며 스냅 찍기 최고입니다.',to_date('26/06/06','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV047','U007','LOC009',4.5,'높은 곳이라 시내 전체가 파노라마로 다 보입니다.',to_date('26/06/07','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV048','U008','LOC010',3.5,'생각보다 외진 곳에 있어서 찾아가기가 조금 무서웠어요.',to_date('26/06/08','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV049','U009','LOC001',5,'야경 사진 입문자라면 이곳부터 와보시는 걸 추천합니다.',to_date('26/06/09','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV050','U010','LOC002',4,'아이들 뛰노는 모습 찍어주기 좋은 넓은 들판입니다.',to_date('26/05/15','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV051','U011','LOC003',4.5,'아무렇게나 찍어도 필름 느낌 물씬 나는 예쁜 동네.',to_date('26/05/16','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV052','U012','LOC004',5,'별 뚫린 하늘에 구름 흘러가는 거 찍어놓으니 엽서가 따로 없습니다.',to_date('26/05/17','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV053','U013','LOC005',4,'담쟁이 넝쿨이 벽을 감싸고 있어서 분위기가 참 독특합니다.',to_date('26/05/18','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV054','U014','LOC006',4.5,'드론 띄워서 항공샷 찍으면 기가 막히게 나오는 지형입니다.',to_date('26/05/19','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV055','U015','LOC007',3.5,'경사는 가파르지만 올라간 보람이 있는 뷰였습니다.',to_date('26/05/20','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV056','U016','LOC008',5,'디저트도 예쁘고 조명도 은은해서 인물 사진이 아주 잘 나와요.',to_date('26/05/21','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV057','U017','LOC009',4.5,'밤에 차 타고 드라이브 스냅 찍으러 가기 제일 좋은 코스.',to_date('26/05/22','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV058','U018','LOC010',4,'고요해서 물소리를 들으며 사진 찍고 쉬기 좋습니다.',to_date('26/05/23','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV059','U019','LOC001',5,'여기는 정말 언제 와도 실망시키지 않는 야경 1티어 장소입니다.',to_date('26/05/24','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV060','U020','LOC002',4.5,'반려견 데리고 와서 스냅 찍어주기 너무 좋은 환경이에요.',to_date('26/05/25','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV061','U001','LOC004',5,'은하수 관측 조건 맞는 날 꼭 다시 도전할 겁니다.',to_date('26/05/26','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV062','U002','LOC005',4,'재개발 들어가기 전에 부지런히 사진으로 남겨둬야 할 곳.',to_date('26/05/27','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV063','U003','LOC006',4.5,'파도 부서지는 거 장노출로 담아내면 정말 예술입니다.',to_date('26/05/28','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV064','U004','LOC007',3.5,'봄에 벚꽃 필 때는 예쁜데 지금은 그냥 평범한 산길이네요.',to_date('26/05/29','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV065','U005','LOC008',5,'소품 배치를 센스있게 해두셔서 막 찍어도 감성사진 완성!',to_date('26/05/30','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV066','U006','LOC009',4.5,'도시의 화려한 불빛 궤적을 담고 싶다면 여기 육교 위가 명당.',to_date('26/05/31','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV098','U018','LOC003',5,'벽화마을 특유의 색감이 살아있어 쨍한 필터가 잘 먹힙니다.',to_date('26/06/02','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV099','U019','LOC004',4.5,'바람이 꽤 불어서 타임랩스 걸어놓고 구름 흘러가는 거 찍기 좋습니다.',to_date('26/06/03','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV100','U020','LOC005',4,'밤이 되면 가로등 밑으로 특유의 쓸쓸한 감성이 묻어나는 장소.',to_date('26/06/04','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV067','U007','LOC010',4,'눈 쌓인 겨울에 오면 진짜 북유럽 숲 느낌 날 것 같습니다.',to_date('26/06/01','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV068','U008','LOC001',5,'오늘도 삼각대 부대가 줄을 서 있네요. 역시 인기 명소.',to_date('26/06/02','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV069','U009','LOC002',4.5,'피크닉 매트 깔아놓고 뒹굴거리며 스냅 남기기 좋아요.',to_date('26/06/03','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV070','U010','LOC003',3.5,'길이 너무 좁아서 광각 렌즈 없으면 건물 다 담기 힘듭니다.',to_date('26/06/04','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV071','U011','LOC004',5,'하늘이 맑은 날엔 별이 쏟아지는 걸 볼 수 있어요. 경이롭습니다.',to_date('26/06/05','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV072','U012','LOC005',4,'오래된 문방구, 세탁소 등 정겨운 간판 구경하는 재미가 쏠쏠합니다.',to_date('26/06/06','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV073','U013','LOC006',4.5,'물안개 피어오르는 새벽 시간대가 하이라이트입니다.',to_date('26/06/07','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV074','U014','LOC007',4,'따뜻한 차 마시며 천천히 숲길 걷다 보면 프레임이 절로 보입니다.',to_date('26/06/08','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV075','U015','LOC008',5,'자연광 맛집 카페 인정. 여기서 프사 많이 바꿨네요.',to_date('26/06/09','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV076','U016','LOC009',4.5,'건물 옥상 개방 시간에 맞춰서 올라가면 시원한 시티뷰가 반겨줍니다.',to_date('26/05/11','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV077','U017','LOC010',3.5,'물살이 세서 내려갈 땐 조심해야 해요. ND필터 챙겨가세요.',to_date('26/05/12','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV078','U018','LOC001',5,'카메라 샷을 찍을 때 무조건 첫 번째로 떠오르는 대표 야경 장소입니다.',to_date('26/05/13','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV079','U019','LOC002',4,'오후 5시쯤 애견동반 가면 따뜻한 색감 좋았습니다.',to_date('26/05/14','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV080','U020','LOC003',4.5,'담장에 핀 장미꽃이랑 인물 사진 찍으면 기가 막히게 예쁩니다.',to_date('26/05/15','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV081','U001','LOC005',4,'골목마다 옛 감성이 묻어나는 포인트가 많아 즐거웠습니다.',to_date('26/05/16','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV082','U002','LOC006',5,'윤슬 반짝이는 바다 찍으려면 무조건 오후에 오세요.',to_date('26/05/17','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV083','U003','LOC007',3.5,'단풍나무는 많은데 아직 잎이 안 물들어서 아쉬웠습니다. 가을에 다시 오고 싶어요.',to_date('26/05/18','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV084','U004','LOC008',4.5,'창틀을 액자 삼아 바깥 풍경 찍는 구도가 아주 매력적입니다.',to_date('26/05/19','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV085','U005','LOC009',5,'퇴근길에 들러 궤적 사진 찍고 나면 스트레스가 싹 풀립니다.',to_date('26/05/20','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV086','U006','LOC010',4,'사람의 손길이 덜 닿은 날것 그대로의 자연을 찍고 싶을 때 좋습니다.',to_date('26/05/21','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV087','U007','LOC001',4.5,'영롱한 빛이 돋보이는 야간 스트릿 스냅 명소입니다.',to_date('26/05/22','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV088','U008','LOC002',3.5,'그늘이 없어서 인물 사진 찍을 땐 조명이나 반사판이 필요할 듯.',to_date('26/05/23','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV089','U009','LOC003',5,'옛날 영화 포스터에 나올 법한 장소네요. 빈티지 렌즈 찰떡!',to_date('26/05/24','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV090','U010','LOC004',4.5,'안개가 자주 끼는 지역이라 아침 일찍 가면 신비로운 사진이 나옵니다.',to_date('26/05/25','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV091','U011','LOC006',4,'등대 배경으로 실루엣 찍으면 분위기 엄청납니다.',to_date('26/05/26','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV092','U012','LOC007',5,'비 온 다음 날 가면 이끼 낀 돌들이 아주 선명하게 나옵니다.',to_date('26/05/27','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV093','U013','LOC008',4.5,'라떼 아트도 예쁘고 접시도 독특해서 감성 소품 촬영하기 좋습니다.',to_date('26/05/28','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV094','U014','LOC009',3.5,'차량 통행이 많아서 매연 냄새가 좀 나는 게 아쉬웠어요.',to_date('26/05/29','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV095','U015','LOC010',5,'반딧불이 서식지로 유명한 곳이죠. 렌즈 밝은 거 꼭 챙기세요.',to_date('26/05/30','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV096','U016','LOC001',4.5,'연말 분위기 내기 딱 좋은 곳. 조명이 워낙 화려해서 대충 찍어도 좋습니다.',to_date('26/05/31','RR/MM/DD'));
Insert into "리뷰" ("리뷰ID","사용자ID","장소ID","평점","리뷰내용","작성일자") values ('REV097','U017','LOC002',4,'주말엔 돗자리 편 사람들이 많아서 평일 오전 추천드려요.',to_date('26/06/01','RR/MM/DD'));
REM INSERTING into "사용자"
SET DEFINE OFF;
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U100','pass100!','설동하','dongha100@example.com','010-1234-0100',to_date('25/09/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U001','pass001!','김민준','minjun001@example.com','010-1234-5678',to_date('25/01/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U002','pass002!','이서연','seoyeon002@example.com','010-2345-6789',to_date('25/01/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U003','pass003!','박도윤','doyun003@example.com','010-3456-7890',to_date('25/01/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U004','pass004!','최아린','arin004@example.com','010-4567-8901',to_date('25/01/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U005','pass005!','정예준','yejun005@example.com','010-5678-9012',to_date('25/01/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U006','pass006!','강서아','seoa006@example.com','010-6789-0123',to_date('25/01/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U007','pass007!','조하준','hajun007@example.com','010-7890-1234',to_date('25/01/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U008','pass008!','윤지아','jia008@example.com','010-8901-2345',to_date('25/01/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U009','pass009!','장주원','juwon009@example.com','010-9012-3456',to_date('25/02/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U010','pass010!','임윤아','yuna010@example.com','010-1234-0010',to_date('25/02/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U011','pass011!','한시우','siuw011@example.com','010-2345-0011',to_date('25/02/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U012','pass012!','오시아','sia012@example.com','010-3456-0012',to_date('25/02/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U013','pass013!','서지호','jiho013@example.com','010-4567-0013',to_date('25/02/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U014','pass014!','신시아','shinia014@example.com','010-5678-0014',to_date('25/02/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U015','pass015!','권준우','junwoo015@example.com','010-6789-0015',to_date('25/02/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U016','pass016!','황채원','chaewon016@example.com','010-7890-0016',to_date('25/02/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U017','pass017!','안건우','geonwoo017@example.com','010-8901-0017',to_date('25/02/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U018','pass018!','송다은','daeun018@example.com','010-9012-0018',to_date('25/02/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U019','pass019!','전우진','woojin019@example.com','010-1234-0019',to_date('25/02/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U020','pass020!','홍예은','yeeun020@example.com','010-2345-0020',to_date('25/02/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U021','pass021!','유선우','sunwoo021@example.com','010-3456-0021',to_date('25/03/02','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U022','pass022!','고수아','sua022@example.com','010-4567-0022',to_date('25/03/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U023','pass023!','문은우','eunwoo023@example.com','010-5678-0023',to_date('25/03/07','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U024','pass024!','양지유','jiyu024@example.com','010-6789-0024',to_date('25/03/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U025','pass025!','손유준','yujun025@example.com','010-7890-0025',to_date('25/03/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U026','pass026!','배하은','haeun026@example.com','010-8901-0026',to_date('25/03/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U027','pass027!','조현우','hyunwoo027@example.com','010-9012-0027',to_date('25/03/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U028','pass028!','백서윤','seoyun028@example.com','010-1234-0028',to_date('25/03/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U029','pass029!','허유찬','yuchan029@example.com','010-2345-0029',to_date('25/03/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U030','pass030!','유민서','minseon030@example.com','010-3456-0030',to_date('25/03/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U031','pass031!','남궁연','yeon031@example.com','010-4567-0031',to_date('25/03/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U032','pass032!','심지윤','jiyun032@example.com','010-5678-0032',to_date('25/04/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U033','pass033!','노민재','minjae033@example.com','010-6789-0033',to_date('25/04/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U034','pass034!','하윤서','yunseo034@example.com','010-7890-0034',to_date('25/04/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U035','pass035!','곽시윤','siyun035@example.com','010-8901-0035',to_date('25/04/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U036','pass036!','성하윤','hayun036@example.com','010-9012-0036',to_date('25/04/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U037','pass037!','차태양','taeyang037@example.com','010-1234-0037',to_date('25/04/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U038','pass038!','주서진','seojin038@example.com','010-2345-0038',to_date('25/04/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U039','pass039!','우정우','jungwoo039@example.com','010-3456-0039',to_date('25/04/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U040','pass040!','구수민','sumin040@example.com','010-4567-0040',to_date('25/04/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U041','pass041!','신민성','minsung041@example.com','010-5678-0041',to_date('25/04/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U042','pass042!','임지율','jiyul042@example.com','010-6789-0042',to_date('25/04/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U043','pass043!','전준서','junseo043@example.com','010-7890-0043',to_date('25/04/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U044','pass044!','민예원','yewon044@example.com','010-8901-0044',to_date('25/05/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U045','pass045!','유현준','hyunjun045@example.com','010-9012-0045',to_date('25/05/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U046','pass046!','진다인','dain046@example.com','010-1234-0046',to_date('25/05/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U047','pass047!','지승우','seungwoo047@example.com','010-2345-0047',to_date('25/05/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U048','pass048!','채다윤','dayun048@example.com','010-3456-0048',to_date('25/05/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U049','pass049!','엄지환','jihwan049@example.com','010-4567-0049',to_date('25/05/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U050','pass050!','원채은','chaeeun050@example.com','010-5678-0050',to_date('25/05/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U051','pass051!','천승민','seungmin051@example.com','010-6789-0051',to_date('25/05/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U052','pass052!','양소율','soyul052@example.com','010-7890-0052',to_date('25/05/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U053','pass053!','공유진','yujin053@example.com','010-8901-0053',to_date('25/05/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U054','pass054!','도민성','minsung054@example.com','010-9012-0054',to_date('25/05/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U055','pass055!','주예린','yerin055@example.com','010-1234-0055',to_date('25/05/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U056','pass056!','팽동하','dongha056@example.com','010-2345-0056',to_date('25/06/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U057','pass057!','설하은','haeun057@example.com','010-3456-0057',to_date('25/06/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U058','pass058!','곽도현','dohyun058@example.com','010-4567-0058',to_date('25/06/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U059','pass059!','조소연','soyeon059@example.com','010-5678-0059',to_date('25/06/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U060','pass060!','황진우','jinwoo060@example.com','010-6789-0060',to_date('25/06/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U061','pass061!','심지유','jiyu061@example.com','010-7890-0061',to_date('25/06/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U062','pass062!','지재민','jaemin062@example.com','010-8901-0062',to_date('25/06/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U063','pass063!','안하율','hayul063@example.com','010-9012-0063',to_date('25/06/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U064','pass064!','최진서','jinseo064@example.com','010-1234-0064',to_date('25/06/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U065','pass065!','정수진','sujin065@example.com','010-2345-0065',to_date('25/06/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U066','pass066!','박시환','sihwan066@example.com','010-3456-0066',to_date('25/06/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U067','pass067!','이서하','seoha067@example.com','010-4567-0067',to_date('25/06/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U068','pass068!','김태윤','taeyun068@example.com','010-5678-0068',to_date('25/07/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U069','pass069!','강유나','yuna069@example.com','010-6789-0069',to_date('25/07/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U070','pass070!','윤민우','minwoo070@example.com','010-7890-0070',to_date('25/07/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U071','pass071!','조수희','suhee071@example.com','010-8901-0071',to_date('25/07/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U072','pass072!','장민지','minji072@example.com','010-9012-0072',to_date('25/07/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U073','pass073!','한태호','taeho073@example.com','010-1234-0073',to_date('25/07/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U074','pass074!','오예지','yeji074@example.com','010-2345-0074',to_date('25/07/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U075','pass075!','서영우','youngwoo075@example.com','010-3456-0075',to_date('25/07/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U076','pass076!','송지원','jiwon076@example.com','010-4567-0076',to_date('25/07/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U077','pass077!','류한결','hangyeol077@example.com','010-5678-0077',to_date('25/07/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U078','pass078!','홍채은','chaeeun078@example.com','010-6789-0078',to_date('25/07/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U079','pass079!','고영준','youngjun079@example.com','010-7890-0079',to_date('25/07/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U080','pass080!','문미소','miso080@example.com','010-8901-0080',to_date('25/08/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U081','pass081!','손동현','donghyun081@example.com','010-9012-0081',to_date('25/08/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U082','pass082!','배수민','sumin082@example.com','010-1234-0082',to_date('25/08/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U083','pass083!','백재우','jaewoo083@example.com','010-2345-0083',to_date('25/08/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U084','pass084!','허효주','hyoju084@example.com','010-3456-0084',to_date('25/08/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U085','pass085!','노태은','taeeun085@example.com','010-4567-0085',to_date('25/08/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U086','pass086!','하승기','seunggi086@example.com','010-5678-0086',to_date('25/08/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U087','pass087!','성유리','yuri087@example.com','010-6789-0087',to_date('25/08/18','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U088','pass088!','차재혁','jaehyuk088@example.com','010-7890-0088',to_date('25/08/20','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U089','pass089!','구민아','mina089@example.com','010-8901-0089',to_date('25/08/22','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U090','pass090!','곽민석','minseok090@example.com','010-9012-0090',to_date('25/08/25','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U091','pass091!','민상우','sangwoo091@example.com','010-1234-0091',to_date('25/08/28','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U092','pass092!','진혜원','hyewon092@example.com','010-2345-0092',to_date('25/09/01','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U093','pass093!','임재윤','jaeyun093@example.com','010-3456-0093',to_date('25/09/03','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U094','pass094!','엄정아','junga094@example.com','010-4567-0094',to_date('25/09/05','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U095','pass095!','채현석','hyunseok095@example.com','010-5678-0095',to_date('25/09/08','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U096','pass096!','원서준','seojun096@example.com','010-6789-0096',to_date('25/09/10','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U097','pass097!','천나래','narae097@example.com','010-7890-0097',to_date('25/09/12','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U098','pass098!','도승기','seunggi098@example.com','010-8901-0098',to_date('25/09/15','RR/MM/DD'));
Insert into "사용자" ("사용자ID","비밀번호","이름","이메일","연락처","가입일자") values ('U099','pass099!','라희진','heejin099@example.com','010-9012-0099',to_date('25/09/18','RR/MM/DD'));
REM INSERTING into "사진"
SET DEFINE OFF;
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO001','U002','LOC001','CAM002','LEN002',to_date('26/05/10','RR/MM/DD'),200,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO002','U003','LOC001','CAM003','LEN003',to_date('26/05/10','RR/MM/DD'),400,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO003','U004','LOC001','CAM004','LEN004',to_date('26/05/10','RR/MM/DD'),800,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO004','U005','LOC005','CAM005','LEN005',to_date('26/05/13','RR/MM/DD'),1600,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO005','U006','LOC006','CAM001','LEN006',to_date('26/05/06','RR/MM/DD'),100,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO006','U007','LOC007','CAM002','LEN007',to_date('26/04/29','RR/MM/DD'),200,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO007','U008','LOC008','CAM003','LEN008',to_date('26/04/22','RR/MM/DD'),400,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO008','U009','LOC009','CAM004','LEN001',to_date('26/04/15','RR/MM/DD'),800,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO009','U010','LOC010','CAM005','LEN002',to_date('26/04/08','RR/MM/DD'),1600,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO010','U011','LOC001','CAM001','LEN003',to_date('26/04/01','RR/MM/DD'),100,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO011','U012','LOC002','CAM002','LEN004',to_date('26/03/25','RR/MM/DD'),200,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO012','U013','LOC003','CAM003','LEN005',to_date('26/03/18','RR/MM/DD'),400,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO013','U014','LOC004','CAM004','LEN006',to_date('26/03/11','RR/MM/DD'),800,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO014','U015','LOC005','CAM005','LEN007',to_date('26/03/04','RR/MM/DD'),1600,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO015','U016','LOC006','CAM001','LEN008',to_date('26/02/25','RR/MM/DD'),100,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO016','U017','LOC007','CAM002','LEN001',to_date('26/02/18','RR/MM/DD'),200,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO017','U018','LOC008','CAM003','LEN002',to_date('26/02/11','RR/MM/DD'),400,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO018','U019','LOC009','CAM004','LEN003',to_date('26/02/04','RR/MM/DD'),800,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO019','U020','LOC010','CAM005','LEN004',to_date('26/01/28','RR/MM/DD'),1600,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO020','U001','LOC001','CAM001','LEN005',to_date('26/01/21','RR/MM/DD'),100,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO021','U002','LOC002','CAM002','LEN006',to_date('26/01/14','RR/MM/DD'),200,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO022','U003','LOC003','CAM003','LEN007',to_date('26/01/07','RR/MM/DD'),400,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO023','U004','LOC004','CAM004','LEN008',to_date('25/12/31','RR/MM/DD'),800,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO024','U005','LOC005','CAM005','LEN001',to_date('25/12/24','RR/MM/DD'),1600,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO025','U006','LOC006','CAM001','LEN002',to_date('25/12/17','RR/MM/DD'),100,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO026','U007','LOC007','CAM002','LEN003',to_date('25/12/10','RR/MM/DD'),200,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO027','U008','LOC008','CAM003','LEN004',to_date('25/12/03','RR/MM/DD'),400,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO028','U009','LOC009','CAM004','LEN005',to_date('25/11/26','RR/MM/DD'),800,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO029','U010','LOC010','CAM005','LEN006',to_date('25/11/19','RR/MM/DD'),1600,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO030','U011','LOC001','CAM001','LEN007',to_date('25/11/12','RR/MM/DD'),100,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO031','U012','LOC002','CAM002','LEN008',to_date('25/11/05','RR/MM/DD'),200,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO032','U013','LOC003','CAM003','LEN001',to_date('25/10/29','RR/MM/DD'),400,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO033','U014','LOC004','CAM004','LEN002',to_date('25/10/22','RR/MM/DD'),800,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO034','U015','LOC005','CAM005','LEN003',to_date('25/10/15','RR/MM/DD'),1600,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO035','U016','LOC006','CAM001','LEN004',to_date('25/10/08','RR/MM/DD'),100,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO036','U017','LOC007','CAM002','LEN005',to_date('25/10/01','RR/MM/DD'),200,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO037','U018','LOC008','CAM003','LEN006',to_date('25/09/24','RR/MM/DD'),400,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO038','U019','LOC009','CAM004','LEN007',to_date('25/09/17','RR/MM/DD'),800,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO039','U020','LOC010','CAM005','LEN008',to_date('25/09/10','RR/MM/DD'),1600,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO040','U001','LOC001','CAM001','LEN001',to_date('25/09/03','RR/MM/DD'),100,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO041','U002','LOC002','CAM002','LEN002',to_date('25/08/27','RR/MM/DD'),200,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO042','U003','LOC003','CAM003','LEN003',to_date('25/08/20','RR/MM/DD'),400,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO043','U004','LOC004','CAM004','LEN004',to_date('25/08/13','RR/MM/DD'),800,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO044','U005','LOC005','CAM005','LEN005',to_date('25/08/06','RR/MM/DD'),1600,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO045','U006','LOC006','CAM001','LEN006',to_date('25/07/30','RR/MM/DD'),100,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO046','U007','LOC007','CAM002','LEN007',to_date('25/07/23','RR/MM/DD'),200,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO047','U008','LOC008','CAM003','LEN008',to_date('25/07/16','RR/MM/DD'),400,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO048','U009','LOC009','CAM004','LEN001',to_date('25/07/09','RR/MM/DD'),800,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO049','U010','LOC010','CAM005','LEN002',to_date('25/07/02','RR/MM/DD'),1600,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO050','U011','LOC001','CAM001','LEN003',to_date('25/06/25','RR/MM/DD'),100,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO051','U012','LOC002','CAM002','LEN004',to_date('25/06/18','RR/MM/DD'),200,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO052','U013','LOC003','CAM003','LEN005',to_date('25/06/11','RR/MM/DD'),400,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO053','U014','LOC004','CAM004','LEN006',to_date('26/06/04','RR/MM/DD'),800,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO054','U015','LOC005','CAM005','LEN007',to_date('26/05/28','RR/MM/DD'),1600,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO055','U016','LOC006','CAM001','LEN008',to_date('26/05/21','RR/MM/DD'),100,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO056','U017','LOC007','CAM002','LEN001',to_date('26/05/14','RR/MM/DD'),200,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO057','U018','LOC008','CAM003','LEN002',to_date('26/05/07','RR/MM/DD'),400,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO058','U019','LOC009','CAM004','LEN003',to_date('26/04/30','RR/MM/DD'),800,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO059','U020','LOC010','CAM005','LEN004',to_date('26/04/23','RR/MM/DD'),1600,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO060','U001','LOC001','CAM001','LEN005',to_date('26/04/16','RR/MM/DD'),100,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO061','U002','LOC002','CAM002','LEN006',to_date('26/04/09','RR/MM/DD'),200,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO062','U003','LOC003','CAM003','LEN007',to_date('26/04/02','RR/MM/DD'),400,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO063','U004','LOC004','CAM004','LEN008',to_date('26/03/26','RR/MM/DD'),800,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO064','U005','LOC005','CAM005','LEN001',to_date('26/03/19','RR/MM/DD'),1600,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO065','U006','LOC006','CAM001','LEN002',to_date('26/03/12','RR/MM/DD'),100,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO066','U007','LOC007','CAM002','LEN003',to_date('26/03/05','RR/MM/DD'),200,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO067','U008','LOC008','CAM003','LEN004',to_date('26/02/26','RR/MM/DD'),400,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO068','U009','LOC009','CAM004','LEN005',to_date('26/02/19','RR/MM/DD'),800,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO069','U010','LOC010','CAM005','LEN006',to_date('26/02/12','RR/MM/DD'),1600,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO070','U011','LOC001','CAM001','LEN007',to_date('26/02/05','RR/MM/DD'),100,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO071','U012','LOC002','CAM002','LEN008',to_date('26/01/29','RR/MM/DD'),200,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO072','U013','LOC003','CAM003','LEN001',to_date('26/01/22','RR/MM/DD'),400,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO073','U014','LOC004','CAM004','LEN002',to_date('26/01/15','RR/MM/DD'),800,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO074','U015','LOC005','CAM005','LEN003',to_date('26/01/08','RR/MM/DD'),1600,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO075','U016','LOC006','CAM001','LEN004',to_date('26/01/01','RR/MM/DD'),100,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO076','U017','LOC007','CAM002','LEN005',to_date('25/12/25','RR/MM/DD'),200,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO077','U018','LOC008','CAM003','LEN006',to_date('25/12/18','RR/MM/DD'),400,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO078','U019','LOC009','CAM004','LEN007',to_date('25/12/11','RR/MM/DD'),800,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO079','U020','LOC010','CAM005','LEN008',to_date('25/12/04','RR/MM/DD'),1600,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO080','U001','LOC001','CAM001','LEN001',to_date('25/11/27','RR/MM/DD'),100,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO081','U002','LOC002','CAM002','LEN002',to_date('25/11/20','RR/MM/DD'),200,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO082','U003','LOC003','CAM003','LEN003',to_date('25/11/13','RR/MM/DD'),400,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO083','U004','LOC004','CAM004','LEN004',to_date('25/11/06','RR/MM/DD'),800,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO084','U005','LOC005','CAM005','LEN005',to_date('25/10/30','RR/MM/DD'),1600,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO085','U006','LOC006','CAM001','LEN006',to_date('25/10/23','RR/MM/DD'),100,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO086','U007','LOC007','CAM002','LEN007',to_date('25/10/16','RR/MM/DD'),200,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO087','U008','LOC008','CAM003','LEN008',to_date('25/10/09','RR/MM/DD'),400,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO088','U009','LOC009','CAM004','LEN001',to_date('25/10/02','RR/MM/DD'),800,1.4,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO089','U010','LOC010','CAM005','LEN002',to_date('25/09/25','RR/MM/DD'),1600,2.8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO090','U011','LOC001','CAM001','LEN003',to_date('25/09/18','RR/MM/DD'),100,5.6,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO091','U012','LOC002','CAM002','LEN004',to_date('25/09/11','RR/MM/DD'),200,8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO092','U013','LOC003','CAM003','LEN005',to_date('25/09/04','RR/MM/DD'),400,1.4,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO093','U014','LOC004','CAM004','LEN006',to_date('25/08/28','RR/MM/DD'),800,2.8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO094','U015','LOC005','CAM005','LEN007',to_date('25/08/21','RR/MM/DD'),1600,5.6,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO095','U016','LOC006','CAM001','LEN008',to_date('25/08/14','RR/MM/DD'),100,8,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO096','U017','LOC007','CAM002','LEN001',to_date('25/08/07','RR/MM/DD'),200,1.4,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO097','U018','LOC008','CAM003','LEN002',to_date('25/07/31','RR/MM/DD'),400,2.8,'1/250');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO098','U019','LOC009','CAM004','LEN003',to_date('25/07/24','RR/MM/DD'),800,5.6,'1/60');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO099','U020','LOC010','CAM005','LEN004',to_date('25/07/17','RR/MM/DD'),1600,8,'1/1000');
Insert into "사진" ("사진ID","사용자ID","장소ID","카메라ID","렌즈ID","촬영일시",ISO,"조리개값","셔터스피드") values ('PHO100','U001','LOC001','CAM001','LEN005',to_date('25/07/10','RR/MM/DD'),100,1.4,'1/250');
REM INSERTING into "사진_태그"
SET DEFINE OFF;
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO001','1');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO001','94');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO002','12');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO002','2');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO003','3');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO003','49');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO004','13');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO004','4');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO005','5');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO005','9');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO006','39');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO006','6');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO007','46');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO007','7');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO008','21');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO008','8');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO009','10');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO009','96');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO010','11');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO010','95');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO011','14');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO011','48');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO012','15');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO012','99');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO013','16');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO013','17');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO014','19');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO014','24');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO015','22');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO015','25');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO016','23');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO016','26');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO017','28');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO017','50');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO018','29');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO018','30');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO019','31');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO019','95');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO020','32');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO020','33');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO021','34');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO021','56');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO022','40');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO022','41');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO023','43');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO023','44');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO024','45');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO024','90');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO025','51');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO025','52');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO026','1');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO026','35');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO027','2');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO027','41');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO028','5');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO028','80');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO029','12');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO029','58');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO030','50');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO030','57');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO031','61');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO031','62');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO032','63');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO032','64');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO033','66');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO033','67');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO034','68');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO034','69');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO035','71');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO035','72');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO036','73');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO036','74');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO037','76');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO037','77');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO038','78');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO038','99');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO039','79');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO039','82');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO040','84');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO040','85');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO041','16');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO041','86');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO042','88');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO042','89');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO043','90');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO043','91');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO044','1');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO044','94');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO045','2');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO045','3');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO046','4');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO046','5');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO047','6');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO047','7');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO048','8');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO048','9');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO049','10');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO049','11');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO050','12');
Insert into "사진_태그" ("사진ID","태그ID") values ('PHO050','13');
REM INSERTING into "촬영장소"
SET DEFINE OFF;
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC076','대구 앞산전망대','대구 남구 앞산순환로','대구','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC077','울산 태화강국가정원','울산 중구 태화강국가정원길 154','울산','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC078','협재해수욕장','제주 제주시 한림읍 한림로 329-10','제주','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC079','섭지코지','제주 서귀포시 성산읍 고성리','제주','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC080','카멜리아힐','제주 서귀포시 안덕면 병악로 166','제주','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC081','동대문디자인플라자','서울 중구 을지로 281','서울','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC082','북촌한옥마을','서울 종로구 가회동','서울','인물','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC083','을왕리해수욕장','인천 중구 을왕로 13번길','인천','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC084','파주 임진각 평화누리','경기 파주시 문산읍 임진각로 148-39','경기','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC085','안성팜랜드','경기 안성시 공도읍 대신두길 28','경기','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC086','춘천 의암호 스카이워크','강원 춘천시 칠전동','강원','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC087','속초 영금정','강원 속초시 영금정로 43','강원','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC088','단양 만천하스카이워크','충북 단양군 적성면 옷바위길 10','충북','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC089','태안 안면도자연휴양림','충남 태안군 안면읍 안면대로 175-133','충남','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC090','고창 읍성','전북 고창군 고창읍 모양성로 1','전북','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC091','담양 관방제림','전남 담양군 담양읍 객사리','전남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC092','여수 향일암','전남 여수시 돌산읍 향일암로 60','전남','일출','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC093','경주 황리단길','경북 경주시 포석로 1080','경북','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC094','포항 스페이스워크','경북 포항시 북구 두호동','경북','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC095','남해 다랭이마을','경남 남해군 남면 남면로 679번길 21','경남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC096','부산 송도해상케이블카','부산 서구 송도해변로 171','부산','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC097','대구 이월드','대구 달서구 두류공원로 200','대구','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC098','제주 우도','제주 제주시 우도면','제주','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC099','제주 천지연폭포','제주 서귀포시 천지동','제주','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC100','제주 비자림','제주 제주시 구좌읍 비자숲길 55','제주','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC001','남산타워','서울 용산구','서울','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC002','한강공원','서울 영등포구','서울','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC003','경복궁','서울 종로구 사직로 161','서울','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC004','해운대해수욕장','부산 해운대구 우동','부산','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC005','광안대교','부산 수영구 수영동','부산','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC006','성산일출봉','제주 서귀포시 성산읍 일출로 284-12','제주','일출','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC007','오설록티뮤지엄','제주 서귀포시 안덕면 신화역사로 15','제주','감성사진','실내','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC008','아침고요수목원','경기 가평군 상면 수목원로 432','경기','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC009','인천차이나타운','인천 중구 차이나타운로59번길 12','인천','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC010','월미도','인천 중구 북성동1가','인천','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC011','북한산국립공원','서울 강북구 삼양로173길 116','서울','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC012','롯데월드타워 전망대','서울 송파구 올림픽로 300','서울','야경','실내','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC013','담양 메타세쿼이아길','전남 담양군 담양읍 학동리 633','전남','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC014','순천만국가정원','전남 순천시 국가정원1호길 47','전남','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC015','안동 하회마을','경북 안동시 풍천면 하회종가길 2-1','경북','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC016','간절곶','울산 울주군 서생면 간절곶1길 39-2','울산','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC017','대관령 양떼목장','강원 평창군 대관령면 대관령마루길 483-32','강원','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC018','정동진해변','강원 강릉시 강동면 정동진리','강원','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC019','수원화성','경기 수원시 팔달구 정조로 825','경기','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC020','아르떼뮤지엄 제주','제주 제주시 애월읍 어림비로 478','제주','감성사진','실내','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC021','보문호수','경북 경주시 보문로 424-33','경북','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC022','죽녹원','전남 담양군 담양읍 죽녹원로 119','전남','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC023','태종대','부산 영도구 전망로 24','부산','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC024','외도 보타니아','경남 거제시 일운면 외도길 17','경남','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC025','무등산국립공원','광주 북구 무등로 1550','광주','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC026','동궁과 월지','경북 경주시 원화로 102','경북','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC027','선유도공원','서울 영등포구 선유로 343','서울','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC028','청산도','전남 완도군 청산면','전남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC029','독립기념관','충남 천안시 동남구 목천읍 독립기념관로 1','충남','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC030','용두암','제주 제주시 용두암길 15','제주','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC031','창덕궁','서울 종로구 율곡로 99','서울','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC032','인왕산','서울 종로구 무악동','서울','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC033','낙산공원','서울 종로구 낙산길 41','서울','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC034','덕수궁 돌담길','서울 중구 세종대로99','서울','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC035','하늘공원','서울 마포구 하늘공원로 95','서울','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC036','송도센트럴파크','인천 연수구 컨벤시아대로 160','인천','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC037','소래포구','인천 남동구 논현동','인천','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC038','에버랜드','경기 용인시 처인구 포곡읍 에버랜드로 199','경기','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC039','두물머리','경기 양평군 양서면 두물머리길','경기','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC040','헤이리 예술마을','경기 파주시 탄현면 헤이리마을길 70-21','경기','감성사진','실내','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC041','제부도','경기 화성시 서신면 제부리','경기','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC042','광명동굴','경기 광명시 가학로85번길 142','경기','야경','실내','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC043','남이섬','강원 춘천시 남산면 남이섬길 1','강원','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC044','설악산국립공원','강원 속초시 설악산로 833','강원','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC045','인제 자작나무숲','강원 인제군 인제읍 자작나무숲길 760','강원','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC046','경포대','강원 강릉시 경포로 365','강원','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC047','안목해변 커피거리','강원 강릉시 창해로14번길 20-1','강원','인물','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC048','추암 촛대바위','강원 동해시 촛대바위길 28','강원','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC049','단양 도담삼봉','충북 단양군 매포읍 삼봉로 644','충북','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC050','청주 청남대','충북 청주시 상당구 문의면 청남대길 646','충북','인물','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC051','제천 의림지','충북 제천시 의림지로 33','충북','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC052','꽃지해수욕장','충남 태안군 안면읍 꽃지해안로','충남','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC053','공주 공산성','충남 공주시 웅진로 280','충남','야경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC054','부여 궁남지','충남 부여군 부여읍 동남리','충남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC055','대전 한밭수목원','대전 서구 둔산대로 169','대전','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC056','장태산자연휴양림','대전 서구 장안로 461','대전','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC057','전주 한옥마을','전북 전주시 완산구 기린대로 99','전북','인물','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC058','군산 철길마을','전북 군산시 구암3길 64','전북','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC059','내장산국립공원','전북 정읍시 내장산로 1207','전북','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC060','부안 채석강','전북 부안군 변산면 격포리','전북','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC061','여수 돌산공원','전남 여수시 돌산읍 돌산로 3600-1','전남','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC062','보성 녹차밭','전남 보성군 보성읍 녹차로 763-65','전남','풍경','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC063','신안 퍼플섬','전남 신안군 안좌면 박지리','전남','감성사진','실외','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC064','포항 호미곶','경북 포항시 남구 구룡포읍','경북','일출','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC065','경주 첨성대','경북 경주시 인왕동 839-1','경북','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC066','울릉도 독도','경북 울릉군 울릉읍독도리 1-96','경북','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC067','문경새재 도립공원','경북 문경시 문경읍 새재로 932','경북','인물','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC068','통영 디피랑','경남 통영시 남망공원길 29','경남','야경','실내','유료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC069','거제 바람의언덕','경남 거제시 남부면 갈곶리 산14-47','경남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC070','남해 독일마을','경남 남해군 삼동면 독일로 89-7','경남','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC071','진해 여좌천','경남 창원시 진해구 여좌동','경남','풍경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC072','감천문화마을','부산 사하구 감내2로 203','부산','감성사진','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC073','흰여울문화마을','부산 영도구 영선동4가 1044-5','부산','일몰','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC074','더베이101','부산 해운대구 동백로 52','부산','야경','실외','무료');
Insert into "촬영장소" ("장소ID","장소명","주소","지역","촬영유형","실내외여부","이용요금") values ('LOC075','대구 김광석다시그리기길','대구 중구 달구벌대로450길','대구','인물','실외','무료');
REM INSERTING into "카메라"
SET DEFINE OFF;
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM001','Mamiya','Mamiya 645','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM002','Mamiya','Mamiya ZD','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM003','Phase One','IQ180','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM004','Phase One','IQ140','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM005','Phase One','P 25','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM006','Rolleiflex','2.8E','풀프레임');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM007','GoPro','HD2','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM008','GoPro','Hero3+ black','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM009','GoPro','HERO4 Silver','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM010','GoPro','HERO4 Black','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM011','GoPro','HERO5 Black','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM012','GoPro','Hero10 black','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM013','GoPro','Hero11 Black','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM014','DJI','Phantom Vision FC200','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM015','DJI','Phantom 3 Pro FC300X','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM016','AEE DV','AEE DV','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM017','GitUp','Git2','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM018','DJI','Mavic Pro FC220','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM019','DJI','FC6310','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM020','DJI','FC3411','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM021','Hasselblad','L1D-20c','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM022','Hasselblad','L2D-20c','마이크로포서드');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM023','DJI','Mavic Air FC2103','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM024','DJI','FC3582','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM025','DJI','FC6310R','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM026','Canon','Canon PowerShot Pro1','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM027','Canon','Canon PowerShot Pro70','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM028','Canon','Canon PowerShot G6','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM029','Canon','Canon PowerShot G5','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM030','Canon','Canon PowerShot G3','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM031','Canon','Canon PowerShot G2','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM032','Canon','Canon PowerShot G1','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM033','Canon','Canon PowerShot G7','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM034','Canon','Canon PowerShot G3 X','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM035','Canon','Canon PowerShot G5 X','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM036','Canon','Canon PowerShot G5 X 4:3','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM037','Canon','Canon PowerShot G5 X 16:9','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM038','Canon','Canon PowerShot G7 X','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM039','Canon','Canon PowerShot G7 X 4:3','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM040','Canon','Canon PowerShot G7 X 16:9','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM041','Canon','Canon PowerShot G7 X Mark II','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM042','Canon','Canon PowerShot G7 X Mark II 4:3','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM043','Canon','Canon PowerShot G7 X Mark II 16:9','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM044','Canon','Canon PowerShot G7 X Mark III','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM045','Canon','Canon PowerShot G9','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM046','Canon','Canon PowerShot G9 X','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM047','Canon','Canon PowerShot G9 X Mark II','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM048','Canon','Canon PowerShot G10','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM049','Canon','Canon PowerShot G11','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM050','Canon','Canon PowerShot G12','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM051','Canon','Canon PowerShot G1 X','마이크로포서드');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM052','Canon','Canon PowerShot G1 X Mark II','마이크로포서드');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM053','Canon','Canon PowerShot G1 X Mark III','APS-C');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM054','Canon','Canon PowerShot G5 X Mark II','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM055','Canon','Canon PowerShot G15','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM056','Canon','Canon PowerShot G16','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM057','Canon','Canon PowerShot SD550','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM058','Canon','Canon PowerShot SD950 IS','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM059','Canon','Canon DIGITAL IXUS 750','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM060','Canon','IXY Digital 700','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM061','Canon','Canon PowerShot SD500','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM062','Canon','Canon DIGITAL IXUS 700','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM063','Canon','IXY Digital 600','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM064','Canon','Canon PowerShot SD450','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM065','Canon','Canon DIGITAL IXUS 55','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM066','Canon','Canon PowerShot SD400','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM067','Canon','Canon IXY DIGITAL 55','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM068','Canon','Canon DIGITAL IXUS 50','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM069','Canon','Canon DIGITAL IXUS 70','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM070','Canon','Canon PowerShot SD300','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM071','Canon','Canon IXY DIGITAL 50','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM072','Canon','Canon DIGITAL IXUS 40','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM073','Canon','Canon PowerShot SD200','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM074','Canon','Canon IXY DIGITAL 40','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM075','Canon','Canon DIGITAL IXUS 30','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM076','Canon','Canon PowerShot S200','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM077','Canon','Canon DIGITAL IXUS v2','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM078','Canon','Canon IXY DIGITAL 200a','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM079','Canon','Canon PowerShot SD110','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM080','Canon','Canon DIGITAL IXUS II','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM081','Canon','Canon IXY DIGITAL 30','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM082','Canon','Canon PowerShot SD100','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM083','Canon','Canon DIGITAL IXUS i','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM084','Canon','Canon PowerShot SD10','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM085','Canon','Canon PowerShot S500','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM086','Canon','Canon DIGITAL IXUS 500','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM087','Canon','Canon IXY DIGITAL 500','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM088','Canon','Canon PowerShot S410','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM089','Canon','Canon DIGITAL IXUS 430','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM090','Canon','Canon IXY DIGITAL 450','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM091','Canon','Canon PowerShot S400','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM092','Canon','Canon DIGITAL IXUS 400','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM093','Canon','Canon IXY DIGITAL 400','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM094','Canon','Canon PowerShot S80','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM095','Canon','Canon PowerShot S70','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM096','Canon','Canon PowerShot S60','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM097','Canon','Canon PowerShot S50','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM098','Canon','Canon PowerShot S45','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM099','Canon','Canon PowerShot S40','소형센서');
Insert into "카메라" ("카메라ID","제조사","모델명","센서크기") values ('CAM100','Canon','Canon PowerShot S30','소형센서');
REM INSERTING into "태그"
SET DEFINE OFF;
Insert into "태그" ("태그ID","태그명") values ('22','가을');
Insert into "태그" ("태그ID","태그명") values ('43','가족');
Insert into "태그" ("태그ID","태그명") values ('50','감성');
Insert into "태그" ("태그ID","태그명") values ('18','강아지');
Insert into "태그" ("태그ID","태그명") values ('15','건축');
Insert into "태그" ("태그ID","태그명") values ('93','게스트하우스');
Insert into "태그" ("태그ID","태그명") values ('23','겨울');
Insert into "태그" ("태그ID","태그명") values ('100','계곡');
Insert into "태그" ("태그ID","태그명") values ('17','고양이');
Insert into "태그" ("태그ID","태그명") values ('13','골목길');
Insert into "태그" ("태그ID","태그명") values ('65','공연');
Insert into "태그" ("태그ID","태그명") values ('83','공원');
Insert into "태그" ("태그ID","태그명") values ('54','광각');
Insert into "태그" ("태그ID","태그명") values ('74','궁궐');
Insert into "태그" ("태그ID","태그명") values ('19','꽃');
Insert into "태그" ("태그ID","태그명") values ('95','노을');
Insert into "태그" ("태그ID","태그명") values ('85','놀이공원');
Insert into "태그" ("태그ID","태그명") values ('26','눈');
Insert into "태그" ("태그ID","태그명") values ('25','단풍');
Insert into "태그" ("태그ID","태그명") values ('47','데일리');
Insert into "태그" ("태그ID","태그명") values ('99','도심');
Insert into "태그" ("태그ID","태그명") values ('16','동물');
Insert into "태그" ("태그ID","태그명") values ('86','동물원');
Insert into "태그" ("태그ID","태그명") values ('78','드라이브');
Insert into "태그" ("태그ID","태그명") values ('51','드론');
Insert into "태그" ("태그ID","태그명") values ('80','등산');
Insert into "태그" ("태그ID","태그명") values ('58','디저트');
Insert into "태그" ("태그ID","태그명") values ('48','레트로');
Insert into "태그" ("태그ID","태그명") values ('61','룩북');
Insert into "태그" ("태그ID","태그명") values ('55','망원');
Insert into "태그" ("태그ID","태그명") values ('34','매크로');
Insert into "태그" ("태그ID","태그명") values ('69','미술관');
Insert into "태그" ("태그ID","태그명") values ('8','바다');
Insert into "태그" ("태그ID","태그명") values ('70','박물관');
Insert into "태그" ("태그ID","태그명") values ('24','벚꽃');
Insert into "태그" ("태그ID","태그명") values ('32','별사진');
Insert into "태그" ("태그ID","태그명") values ('28','보케');
Insert into "태그" ("태그ID","태그명") values ('20','봄');
Insert into "태그" ("태그ID","태그명") values ('27','비');
Insert into "태그" ("태그ID","태그명") values ('49','빈티지');
Insert into "태그" ("태그ID","태그명") values ('30','빛갈림');
Insert into "태그" ("태그ID","태그명") values ('75','사찰');
Insert into "태그" ("태그ID","태그명") values ('9','산');
Insert into "태그" ("태그ID","태그명") values ('82','산책');
Insert into "태그" ("태그ID","태그명") values ('96','새벽');
Insert into "태그" ("태그ID","태그명") values ('60','쇼핑몰');
Insert into "태그" ("태그ID","태그명") values ('88','수족관');
Insert into "태그" ("태그ID","태그명") values ('7','스냅');
Insert into "태그" ("태그ID","태그명") values ('38','스튜디오');
Insert into "태그" ("태그ID","태그명") values ('14','스트릿');
Insert into "태그" ("태그ID","태그명") values ('63','스포츠');
Insert into "태그" ("태그ID","태그명") values ('87','식물원');
Insert into "태그" ("태그ID","태그명") values ('36','실내');
Insert into "태그" ("태그ID","태그명") values ('31','실루엣');
Insert into "태그" ("태그ID","태그명") values ('44','아기');
Insert into "태그" ("태그ID","태그명") values ('97','아침');
Insert into "태그" ("태그ID","태그명") values ('89','아쿠아리움');
Insert into "태그" ("태그ID","태그명") values ('64','액션');
Insert into "태그" ("태그ID","태그명") values ('35','야간촬영');
Insert into "태그" ("태그ID","태그명") values ('1','야경맛집');
Insert into "태그" ("태그ID","태그명") values ('71','야시장');
Insert into "태그" ("태그ID","태그명") values ('37','야외');
Insert into "태그" ("태그ID","태그명") values ('21','여름');
Insert into "태그" ("태그ID","태그명") values ('45','여행');
Insert into "태그" ("태그ID","태그명") values ('42','우정');
Insert into "태그" ("태그ID","태그명") values ('40','웨딩');
Insert into "태그" ("태그ID","태그명") values ('33','은하수');
Insert into "태그" ("태그ID","태그명") values ('57','음식');
Insert into "태그" ("태그ID","태그명") values ('6','인물');
Insert into "태그" ("태그ID","태그명") values ('2','인생샷');
Insert into "태그" ("태그ID","태그명") values ('11','일몰');
Insert into "태그" ("태그ID","태그명") values ('46','일상');
Insert into "태그" ("태그ID","태그명") values ('10','일출');
Insert into "태그" ("태그ID","태그명") values ('79','자전거');
Insert into "태그" ("태그ID","태그명") values ('29','장노출');
Insert into "태그" ("태그ID","태그명") values ('68','전시회');
Insert into "태그" ("태그ID","태그명") values ('72','전통시장');
Insert into "태그" ("태그ID","태그명") values ('56','접사');
Insert into "태그" ("태그ID","태그명") values ('59','제품');
Insert into "태그" ("태그ID","태그명") values ('77','차박');
Insert into "태그" ("태그ID","태그명") values ('12','카페투어');
Insert into "태그" ("태그ID","태그명") values ('76','캠핑');
Insert into "태그" ("태그ID","태그명") values ('41','커플');
Insert into "태그" ("태그ID","태그명") values ('66','콘서트');
Insert into "태그" ("태그ID","태그명") values ('84','테마파크');
Insert into "태그" ("태그ID","태그명") values ('81','트래킹');
Insert into "태그" ("태그ID","태그명") values ('53','파노라마');
Insert into "태그" ("태그ID","태그명") values ('62','패션');
Insert into "태그" ("태그ID","태그명") values ('67','페스티벌');
Insert into "태그" ("태그ID","태그명") values ('92','펜션');
Insert into "태그" ("태그ID","태그명") values ('91','풀빌라');
Insert into "태그" ("태그ID","태그명") values ('5','풍경');
Insert into "태그" ("태그ID","태그명") values ('39','프로필');
Insert into "태그" ("태그ID","태그명") values ('94','피크닉');
Insert into "태그" ("태그ID","태그명") values ('3','필름감성');
Insert into "태그" ("태그ID","태그명") values ('73','한옥');
Insert into "태그" ("태그ID","태그명") values ('52','항공샷');
Insert into "태그" ("태그ID","태그명") values ('98','해변');
Insert into "태그" ("태그ID","태그명") values ('90','호캉스');
Insert into "태그" ("태그ID","태그명") values ('4','흑백사진');
--------------------------------------------------------
--  DDL for Index 렌즈_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "렌즈_PK" ON "렌즈" ("렌즈ID") 
  ;
--------------------------------------------------------
--  DDL for Index 리뷰_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "리뷰_PK" ON "리뷰" ("리뷰ID") 
  ;
--------------------------------------------------------
--  DDL for Index 사용자_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "사용자_PK" ON "사용자" ("사용자ID") 
  ;
--------------------------------------------------------
--  DDL for Index 사용자_이메일_UK
--------------------------------------------------------

  CREATE UNIQUE INDEX "사용자_이메일_UK" ON "사용자" ("이메일") 
  ;
--------------------------------------------------------
--  DDL for Index 사진_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "사진_PK" ON "사진" ("사진ID") 
  ;
--------------------------------------------------------
--  DDL for Index 사진_태그_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "사진_태그_PK" ON "사진_태그" ("사진ID", "태그ID") 
  ;
--------------------------------------------------------
--  DDL for Index 촬영장소_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "촬영장소_PK" ON "촬영장소" ("장소ID") 
  ;
--------------------------------------------------------
--  DDL for Index 카메라_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "카메라_PK" ON "카메라" ("카메라ID") 
  ;
--------------------------------------------------------
--  DDL for Index 태그_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "태그_PK" ON "태그" ("태그ID") 
  ;
--------------------------------------------------------
--  DDL for Index 태그명_UK
--------------------------------------------------------

  CREATE UNIQUE INDEX "태그명_UK" ON "태그" ("태그명") 
  ;
--------------------------------------------------------
--  Constraints for Table 렌즈
--------------------------------------------------------

  ALTER TABLE "렌즈" MODIFY ("제조사" NOT NULL ENABLE);
  ALTER TABLE "렌즈" MODIFY ("모델명" NOT NULL ENABLE);
  ALTER TABLE "렌즈" MODIFY ("초점거리" NOT NULL ENABLE);
  ALTER TABLE "렌즈" ADD CONSTRAINT "렌즈_PK" PRIMARY KEY ("렌즈ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 리뷰
--------------------------------------------------------

  ALTER TABLE "리뷰" MODIFY ("사용자ID" NOT NULL ENABLE);
  ALTER TABLE "리뷰" MODIFY ("장소ID" NOT NULL ENABLE);
  ALTER TABLE "리뷰" MODIFY ("평점" NOT NULL ENABLE);
  ALTER TABLE "리뷰" MODIFY ("리뷰내용" NOT NULL ENABLE);
  ALTER TABLE "리뷰" ADD CONSTRAINT "리뷰_평점_CK" CHECK ("평점" >= 1 AND "평점" <= 5) ENABLE;
  ALTER TABLE "리뷰" ADD CONSTRAINT "리뷰_PK" PRIMARY KEY ("리뷰ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 사용자
--------------------------------------------------------

  ALTER TABLE "사용자" MODIFY ("비밀번호" NOT NULL ENABLE);
  ALTER TABLE "사용자" MODIFY ("이름" NOT NULL ENABLE);
  ALTER TABLE "사용자" MODIFY ("이메일" NOT NULL ENABLE);
  ALTER TABLE "사용자" ADD CONSTRAINT "사용자_PK" PRIMARY KEY ("사용자ID")
  USING INDEX  ENABLE;
  ALTER TABLE "사용자" ADD CONSTRAINT "사용자_이메일_UK" UNIQUE ("이메일")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 사진
--------------------------------------------------------

  ALTER TABLE "사진" MODIFY ("사용자ID" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("장소ID" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("카메라ID" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("렌즈ID" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("촬영일시" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("ISO" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("조리개값" NOT NULL ENABLE);
  ALTER TABLE "사진" MODIFY ("셔터스피드" NOT NULL ENABLE);
  ALTER TABLE "사진" ADD CONSTRAINT "사진_PK" PRIMARY KEY ("사진ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 사진_태그
--------------------------------------------------------

  ALTER TABLE "사진_태그" MODIFY ("사진ID" NOT NULL ENABLE);
  ALTER TABLE "사진_태그" MODIFY ("태그ID" NOT NULL ENABLE);
  ALTER TABLE "사진_태그" ADD CONSTRAINT "사진_태그_PK" PRIMARY KEY ("사진ID", "태그ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 촬영장소
--------------------------------------------------------

  ALTER TABLE "촬영장소" MODIFY ("장소명" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" MODIFY ("주소" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" MODIFY ("지역" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" MODIFY ("촬영유형" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" MODIFY ("실내외여부" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" MODIFY ("이용요금" NOT NULL ENABLE);
  ALTER TABLE "촬영장소" ADD CONSTRAINT "촬영유형_CK" CHECK ("촬영유형" IN ('야경', '풍경', '인물', '일출', '일몰', '감성사진')) ENABLE;
  ALTER TABLE "촬영장소" ADD CONSTRAINT "실내외_CK" CHECK ("실내외여부" IN ('실내', '실외')) ENABLE;
  ALTER TABLE "촬영장소" ADD CONSTRAINT "이용요금_CK" CHECK ("이용요금" IN ('무료', '유료')) ENABLE;
  ALTER TABLE "촬영장소" ADD CONSTRAINT "촬영장소_PK" PRIMARY KEY ("장소ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 카메라
--------------------------------------------------------

  ALTER TABLE "카메라" MODIFY ("제조사" NOT NULL ENABLE);
  ALTER TABLE "카메라" MODIFY ("모델명" NOT NULL ENABLE);
  ALTER TABLE "카메라" MODIFY ("센서크기" NOT NULL ENABLE);
  ALTER TABLE "카메라" ADD CONSTRAINT "카메라_PK" PRIMARY KEY ("카메라ID")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Constraints for Table 태그
--------------------------------------------------------

  ALTER TABLE "태그" MODIFY ("태그명" NOT NULL ENABLE);
  ALTER TABLE "태그" ADD CONSTRAINT "태그_PK" PRIMARY KEY ("태그ID")
  USING INDEX  ENABLE;
  ALTER TABLE "태그" ADD CONSTRAINT "태그명_UK" UNIQUE ("태그명")
  USING INDEX  ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 리뷰
--------------------------------------------------------

  ALTER TABLE "리뷰" ADD CONSTRAINT "리뷰_사용자_FK" FOREIGN KEY ("사용자ID")
	  REFERENCES "사용자" ("사용자ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "리뷰" ADD CONSTRAINT "리뷰_촬영장소_FK" FOREIGN KEY ("장소ID")
	  REFERENCES "촬영장소" ("장소ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 사진
--------------------------------------------------------

  ALTER TABLE "사진" ADD CONSTRAINT "사진_카메라_FK" FOREIGN KEY ("카메라ID")
	  REFERENCES "카메라" ("카메라ID") ENABLE;
  ALTER TABLE "사진" ADD CONSTRAINT "사진_렌즈_FK" FOREIGN KEY ("렌즈ID")
	  REFERENCES "렌즈" ("렌즈ID") ENABLE;
  ALTER TABLE "사진" ADD CONSTRAINT "사진_사용자_FK" FOREIGN KEY ("사용자ID")
	  REFERENCES "사용자" ("사용자ID") ENABLE;
  ALTER TABLE "사진" ADD CONSTRAINT "사진_촬영장소_FK" FOREIGN KEY ("장소ID")
	  REFERENCES "촬영장소" ("장소ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 사진_태그
--------------------------------------------------------

  ALTER TABLE "사진_태그" ADD CONSTRAINT "사진_태그_사진_FK" FOREIGN KEY ("사진ID")
	  REFERENCES "사진" ("사진ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "사진_태그" ADD CONSTRAINT "사진_태그_태그_FK" FOREIGN KEY ("태그ID")
	  REFERENCES "태그" ("태그ID") ON DELETE CASCADE ENABLE;
