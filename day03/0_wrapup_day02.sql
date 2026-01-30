-- select

USE world;
SELECT DATABASE(); -- 현재 내가 보고 있는 데이터베이스의 이름 확인
SHOW TABLES;
DESC city;

-- select 필수요소
-- 1. select 뒤, 내가 보고 싶은 열 혹은 수식
-- 2. from 대상 테이블
SELECT `Name`, `CountryCode`, `Population`
FROM city;

-- [2] ALias 별칭
-- AS 키워드 사용

-- (1) 테이블 별칭
-- select 나 다른 위치에서 테이블을 쉽게 부르기 위함
SELECT ct.`Name`, ct.`CountryCode`, ct.`Population`
FROM city AS ct;


-- (2) 컬럼명 별칭 가능
-- 조회단에서 컬럼에 대한 이름을 바꾸어서 볼 수 있다.
-- 수식의 결과를 표현하느 경우, 유용하게 사용된다.
SELECT 
    city.`Name` AS 도시명, 
    city.`CountryCode` AS 국가코드, 
    city.`Population` AS 인구수
FROM city;

SELECT co.`Continent` AS 대륙별 , COUNT(*) AS 나라수 -- 수식이 그대로 표현이 된다.
FROM country AS co
GROUP BY co.`Continent`;

-- 쿼리의 논리적 실행
-- 작성 순서 : select > from (join) > where > group by > having > order by
-- 실행 순서 : from (join) > where > group by > having > "select" > order by

-- select 실행 순서가 생각보가 후단이다

-- where 실행 순서가 먼저 옴에 따라, select 문에서의 alias 는 where 절에서 사용할 수 없다.
SELECT ct.`Name`, ct.`CountryCode`, ct.`Population`
FROM city AS ct
WHERE 국가코드 = 'KOR';

-- where 절
-- where 조건식
-- 조건을 취하는 대상? "행", > 각각의 레코드
-- 조건식의 결과가 TRUE인 행들만 남기도록 명령한다

SELECT ct.`Name`, ct.`CountryCode`, ct.`Population`
FROM city AS ct
WHERE 국가코드 = 'KOR';

-- [1] 비교연산
--  대소비교 <,>,<=, >=
--  일치비교 =, <>

SELECT *
FROM city
WHERE city.`Population` >= 1000000;


--[2] 논리연산
-- 조건을 여러 개
-- AND OR NOT
SELECT *
FROM city AS ct
WHERE
    city.`CountryCode` IN ('KOR', 'JPN', 'CHN');



---[3] 범위 
-- beteen A and B 사이에 있으면 TRUE 아니면 FALSE
SELECT *
FROM city AS ct
WHERE 
    ct.`Population` BETWEEN 50000 AND 100000;

-- [4] null 여부
-- IS NULL
SELECT CITY;
DESC country;

SELECT *
FROM country as co
WHERE co.`IndepYear`

--[5] 패턴매칭
-- LIKE '"패턴"
SELECT *
FROM country AS co
WHERE co.`Name` LIKE '%A';

-- group by
-- 그룹별 집계를 위한 목적

-- 예시 : 대륙별 국가수, 총인구수, 평균인구
SELECT 
    ct.`Continent` AS 대륙별,
    -- ct.`Name` AS 나라명, --,groupby 에서 사용하지 않은 칼럼은 오류남
    COUNT(*) AS 나라수,
    SUM(ct.`Population`) AS 총인구수,
    AVG(ct.`Population`) AS 평균인구
FROM country AS ct
GROUP BY ct.`Continent`;

-- having
-- 목적 : 필터링
-- 필터링의 대상 : 그룹화하여 집계한 값을 다시 필터링한다
-- having 에는 그룹화를 위한 기준 혹은 집계값만 올 수 있다.
SELECT 
    ct.`Continent` AS 대륙별,
    COUNT(*) AS 나라수,
    SUM(ct.`Population`) AS 총인구수,
    AVG(ct.`Population`) AS 평균인구
FROM country AS ct
GROUP BY ct.`Continent`
HAVING 나라수 BETWEEN 10 AND 50;