ALTER session set "_ORACLE_SCRIPT"=true;
DROP USER CAMERA CASCADE; -- 기존 사용자 삭제(현재 접속되어 있으면 삭제 안 됨)
	-- CASCADE option : 관련 스키마 개체들도 함께 삭제.  Default는 No Action
CREATE USER CAMERA IDENTIFIED BY 1234  -- 사용자 ID : camera, 비밀번호 : 1234
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP;
GRANT connect, resource, dba TO CAMERA;