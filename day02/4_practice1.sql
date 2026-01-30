USE world;
SHOW TABLES;

--인구가 800만 이상인 도시의 Name, Population을 조회하시오
SELECT c.`Name`, c.`Population`
FROM city AS c
WHERE c.`Population` >= 8000000;

--한국(KOR)에 있는 도시의 Name, CountryCode를 조회하시오

SELECT c.`Name`, c.`CountryCode`
FROM city AS c
WHERE c.`CountryCode` = 'KOR';


--이름이 'San'으로 시작하는 도시의 Name을 조회하시오
SELECT c.`Name`
FROM city AS c
WHERE c.`Name` LIKE 'San%';

--인구가 100만에서 200만 사이인 한국 도시의 Name을 조회하시오
SELECT c.`Name`
FROM city AS c
WHERE c.`Population` BETWEEN 1000000 AND 2000000
    AND c.`CountryCode` = 'KOR';


--인구가 500만 이상인 한국, 일본, 중국의 도시의 Name, CountryCode, Population 을 조회하시오

SELECT c.`Name`, c.`CountryCode`, c.`Population`
FROM city AS c
WHERE c.`Population` >= 5000000
    AND c.`CountryCode` IN ('KOR','JPN','CHN');

--오세아니아 대륙에서 예상 수명의 데이터가 없는 나라의 Name, LifeExpectancy, Continent를 조회하시오.
SELECT c.`Name`, c.`LifeExpectancy`,c.`Continent`
FROM country AS c
WHERE c.`LifeExpectancy` IS NULL
    AND c.`Continent` = 'Oceania';
