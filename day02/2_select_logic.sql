-- Active: 1769567410503@@127.0.0.1@3306@world
-- SELECT 구문의 논리적 실행

USE world;

SHOW TABLES;

-- 작성 순서 : "SELECT" > FROM > WHERE > GROUP BY > HAVING > ORDER BY 
-- 실행 순서 : FROM > WHERE > GROUP BY > HAVING > "SELECT" > ORDER BY

-- 논리적 실행 순서에 따른 예시
SELECT c.`Continent` AS 대륙, c. `Name` AS 국가, c.`Population` AS 인구
FROM country AS c;

DESCRIBE counytry;

-- SELECT c.`Continent` AS 대륙, c. `Name` AS 국가, c.`Population` AS 인구
-- FROM country AS c
-- WHERE 대륙 = 'Asia'; -- 쿼리의 실행 순서 상 WHERE 절이 select 절보다 앞서 있기 때문에 select 절의 별칭을 인식하지 못함

SELECT c.`Continent` AS 대륙, c. `Name` AS 국가, c.`Population` AS 인구
FROM country AS c
WHERE `Continent` = 'Asia'; 

-- 예시 3 : 올바른 실행 순서
SELECT c.`Continent` AS 대륙, c. `Name` AS 국가, c.`Population` AS 인구
FROM country AS c
WHERE `Continent` = 'Asia'
ORDER BY 인구;

-- ORDER BY 실행 순서가 SELECT 보다 뒤에 있기 때문에
-- SELECT 절의 별칭을 인식할 수 있음