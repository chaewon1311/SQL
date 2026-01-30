-- join으로 여러 테이블 연결하기

-- [1] inner join
-- 공통된 값에 해당하는 데이터만 반환

-- 예시 : world 데이터베이스
-- city + country
-- 1 : N 관계

DESC city;
DESC country;

SELECT city.`Name` AS 도시명, 
        country.`Name` AS 국가명,
        country.`Continent` AS 대륙명
FROM
    city
    INNER JOIN
    country
    ON city.`CountryCode` = country.`Code`;

-- 예시 2 : world 데이터베이스
SELECT
    co.`Name` AS 나라명,
    ct.`Name` AS 수도명
FROM
    country AS co -- country가 기준 테이블
    LEFT JOIN
    city AS ct
    ON co.`Capital` = ct.`ID` -- 수도id 와 도시id 가 같은 경우에

-- 결측 발생할 수 있음
--  Left 를 기준으로 우측 테이블에 존재하지 않을 수 없다.
SELECT
    co.`Name` AS 나라명,
    ct.`Name` AS 수도명,
        ct.`Population` AS 도시,
    ct.`District` AS
FROM
    country AS co -- country가 기준 테이블
    LEFT JOIN
    city AS ct
    ON co.`Capital` = ct.`ID`

-- sakila 비디오 대여점 예시
USE sakila;
SHOW TABLES;

-- 질문 고객의 대여내역을 보고 싶다
--  대상 테이블
-- 고객
-- 대여내역
-- 우리는 자세히 무엇을 원하는가?
--1) 모든 고객의 정보 > left

DESC customer;
DESC rental;

-- 모든 고객 중 아직 반납 안한 사람의 대여 내역
SELECT
    c.first_name,
    c.last_name,
    r.rental_date,
    r.return_date
FROM
    customer AS c
    LEFT JOIN
    rental AS r
    ON c.customer_id = r.customer_id
WHERE r.return_date IS NULL;

SELECT COUNT(*)
FROM
    customer AS c
    LEFT JOIN
    rental AS r
    ON c.customer_id = r.customer_id
WHERE r.return_date IS NULL;