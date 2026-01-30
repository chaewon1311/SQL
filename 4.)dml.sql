USE lecture;
SHOW TABLES; -- 테이블 정보 확인
DESCRIBE user_info; -- 테이블 요약 확인

SELECT *
FROM `user_info`; -- 현재 비어있는 테이블

-- DML : 데이터 조작
-- [1] INSERT : 데이터 삽입

-- (1) 단일행 입력
INSERT INTO user_info (user_id, name, email, birthday)
VALUES (101,'alex','alex@example.com','2002.01.01');

-- 입력 확인
SELECT *
FROM user_info;

-- (2) 다중행 입력
INSERT INTO user_info (user_id, name, email, birthday)
VALUES (102,'jun','jun@example.com','1996.10.30'),
        (103,'chealsea','chealsea@example.com','1990.01.20');

SELECT *
FROM user_info;

-- 혹시 결측이 있어도 될까?
INSERT INTO user_info (user_id, name)
VALUES (104,'ken'); --불가능 (birthday가 NULL이 올 수 없음)

INSERT INTO user_info (user_id, name, birthday)
VALUES (104,'KEN','1997.10.30');

SELECT *
FROM user_info;

-- 어려운 케이스
-- INSERT INTO user_info (user_id, name, birthday)
-- VALUES (104,'heather','2003.01.30');

-- [2] SELECT : 데이터 조회
SELECT *
FROM user_info
WHERE name = 'jun';

-- [3] UPDATE : 값 수정
UPDATE user_info
SET birthday = '1933-10-11'
WHERE name = 'jun';

SELECT *
FROM user_info;

-- [4] DELETE : 데이터 삭제
DELETE FROM user_info
WHERE user_id = 101;

SELECT *
FROM user_info;

DELETE FROM user_info
WHERE email IS NULL;

SELECT *
FROM user_info;