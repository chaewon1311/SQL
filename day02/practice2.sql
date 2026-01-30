USE world;
SHOW TABLES;
DESC country;


-- 대륙별 총 인구수를 구하시오.
SELECT co.`Continent` AS 대륙명 ,SUM(co.`Population`) AS 총인구수
FROM country AS co
GROUP BY co.`Continent`;

-- Region별로 GNP가 가장 높은 지역을 찾으시오.
SELECT co.`Region`, MAX(co.`GNP`)
FROM country AS co
GROUP BY co.`Region`;

-- 대륙별 평균 GNP와 평균 인구를 구하시오.
SELECT co.`Continent` AS 대륙, AVG(co.`GNP`), AVG(co.`Population`) AS 평균인구
FROM country AS co
GROUP BY co.`Continent`;

-- 인구가 50만에서 100만 사이인 도시들에 대해, District별 도시 수를 구하시오
SELECT ct.`District`, COUNT(*) AS 도시수
FROM city AS ct
WHERE ct.`Population` BETWEEN 500000 AND 1000000
GROUP BY ct.`District`;

-- 아시아 대륙 국가들의 Region별 총 GNP를 구하세요
SELECT con.`Region`, SUM(con.`GNP`)
FROM country AS con
WHERE con.`Continent` = "Asia"
GROUP BY con.`Region`;