--- 1일차 복습
-- 데이터베이스들 > 데이터벵이스 > 테이블들 > 테일블

SHOW DATABASES;

-- 데이터베이스 사용하기
USE lecture;


-- 데이터베이스 내 테이블의 목록 살펴보기
SHOW TABLES;

DESCRIBE user_info;

-- DDL 
-- data definition language = 설계자으 언어 
--  생성, 변경, 삭제, 객체 이름 변경

-- [1] create : 객체 생성
-- 데이버베이스, 테이블 생성
CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(10),
    grade INT NOT NULL, -- 정수 & 결측 발생 x 
    maor VARCHAR(20) -- 가변 길이 문자열
)

SHOW TABLES;
DESC student;

-- 예시 2 : 외래키가 있는 테이블

CREATE TABLE attendeace (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT REFERENCES student(student_id), -- 외래키 참조 연걸
    date DATETIME,
    status ENUM('출석', '미출석')
);

DESC attendeace;

-- [2] ALTER : 구조 변경
-- 기존 구조 수정, 혹은 추가

-- (1) 추가

ALTER TABLE student
ADD phone VARCHAR(20);

DESC student;

-- (2) 컬럼 수정

ALTER TABLE student
MODIFY grade ENUM('1학년', '2학년', '3학년', '4학년');

DESC student;

-- [3] DROP : 객체 삭제
-- 데이터베이스, 테이블, 뷰 등의 객체를 완전 삭제
SHOW TABLES;

DROP Table IF EXISTS attendeace;

SHOW TABLES;

-- [4] RENAME : 객체 이름 변경
RENAME TABLE student
TO students;

SHOW TABLES;

--> 데이터를 담을 그릇과 규칙을 만든다

-- DML
-- data manipulation language = 분석가를 위한 언어
-- 구조는 건들지 않고, 데이터값만 넣고, 보고, 고침

-- [1] 데이터 삽입 : INSERT
SELECT *
FROM students;

DESC students;
INSERT INTO students (name, grade, maor)
VALUES ('alex','1학년', '경제학과'),
        ('jun','4학년', '컴퓨터공학과'),
        ('ken','3학년', '경영학과');

-- 구조 제약조건 위배항, 값 삽입 불가능
-- INSERT INTO students (name, grade)
-- VALUES ('chelse','예비입학생');

SELECT *
FROM students;

-- [2] 데이터 조회 : SELECT
-- 데이터에 영향을 미치지 않음
SELECT name, maor, grade
FROM students;
WHERE grade = '4학년';

UPDATE students
SET maor = '자율전공'
WHERE grade = '1학년';

SELECT name, grade, maor
FROM students;

-- [4] 데이터 삭제 : DELETE
DELETE FROM students
WHERE student_id = 3;

SELECT *
FROM students;

DELETE FROM students
WHERE phone IS NULL;

SELECT *
FROM students;

-- 오늘 이후로 조회만 한다
-- 삭제
DROP DATABASE lecture;

SHOW DATABASES;