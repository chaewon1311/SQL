-- select 구문의 이해
use world;

USE world;
SELECT * FROM city;

SHOW tables;

-- SELECT 구문의 순서
-- 작성 순서 : SELECT > FROM > WHERE > GROUP BY > HAVING > ORDER BY
-- 순서를 지키지 않으면, 실행 자체가 안 된다
- 올바른 순서
SELECT NAme, Population
FROM city;

-- 잘못된 순서
-- 작동이 되지 않음 
-- FROM city
-- SELECT Name, Population;

--[2] SELECT 구문의 필수요소
-- 조회의 목적 : '하나 이상의 테이블'에서 '원하는 데이터'를 선택하여 검색
-- 필수 요소 : 
-- 1. select 원하는 필스
-- 2. from 데이터를 가져올 테이블

-- 테이블명 생략 없이 특정 필드 조회
SELECT city.Name, city.Population
FROM city;

-- [3] 자주 쓰는 기능
-- (1) 축약 (Alias)
-- 키워드 AS를 통해 테이블명 혹은 컬럼명을 축약합니다.

SELECT c.`Name`, c.`Continent`, c.`LIfeExpectancy`
FROM country AS c;

-- 컬럼명 축약
-- 선택한 컬럼의 이름을 바꾸어서 조회할 수 있는 장점

SELECT c.`Name` AS 국가, c.`Continent` AS 대륙명, c.`LIfeExpectancy` AS 기대수명
FROM country AS c;

-- 축약의 경우는 생략이 가능
SELECT c.`Name` 국가, c.`Continent` 대륙명, c.`Population` 인구수
FROM country c;

-- (2) 중복 제거 : DISTINCT
SELECT DISTINCT c.Continent
FROM country AS c;

