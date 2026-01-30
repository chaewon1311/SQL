USE world;
SHOW TABLES;
DESC city;

-- 각 국가별 도시가 10개 이상인 국가의 CountryCode, 도시 수를 조회하시오.
SELECT ct.`CountryCode` AS 국가, COUNT(*) AS 국가별도시수
FROM city AS ct
GROUP BY ct.`CountryCode`
HAVING COUNT(*) >= 10;

-- District별 평균 인구가 100만 이상이면서 도시 수가 3개 이상인 District,  도시 수, 총 인구를 구하시오
SELECT ct.`District`, COUNT(*), SUM(ct.`Population`)
FROM city AS ct
GROUP BY ct.`District`
HAVING AVG(ct.`Population`) >= 1000000
    AND COUNT(*) >= 3;

-- 아시아 대륙의 국가들 중에서, Region별 평균 GNP가 1000 이상인 Region,  평균 GNP를 조회하시오
SELECT ct.`Region` , AVG(ct.`GNP`)
FROM country AS ct
WHERE ct.Continent = 'Asia'
GROUP BY ct.`Region`
HAVING AVG(ct.`GNP`) >= 1000;

-- 독립년도가 1900년 이후인 국가들 중에서, 대륙별 평균 기대수명이 70세 이상인 Continent, 평균 기대수명을 조회하시오.
SELECT co.`Continent` , AVG(co.`LifeExpectancy`) AS 평균수명
FROM country AS co
WHERE co.`IndepYear` >= 1900
GROUP BY co.`Continent`
HAVING AVG(co.`LifeExpectancy`) >= 70;

-- CountryCode별 도시 평균 인구가 100만 이상이고
--도시 최소 인구가 50만 이상인 CountryCode, 총 도시수, 총 인구수를 조회하시오.
SELECT ct.`CountryCode`, COUNT(*), SUM(ct.`Population`)
FROM city AS ct
GROUP BY ct.`CountryCode`
HAVING MIN(ct.`Population`) >= 500000
    AND AVG(ct.`Population`) >= 1000000;

