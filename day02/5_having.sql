-- HAVING 추가 필터링하기

-- 예시 1 : 대륙 별 국가 수가 20개가 넘는 대륙, 국가 수 조회
SELECT con.`Continent` , COUNT(*)
FROM country AS con
GROUP BY con.`Continent`
HAVING COUNT(*) > 30; -- 집계함수에 대한 결과로 그룹을 다시 필터링

-- 예시 2 : 
SELECT co.`Region` AS 지역, AVG(co.`Population`) AS 평균인구
FROM country AS co
GROUP BY co.`Region`
HAVING 평균인구>100000000;

-- 예시 3 
SELECT co.`Continent` , COUNT(*) AS big_countrie
FROM country AS co
WHERE co.`Population` >= 10000000
GROUP BY co.`Continent`
HAVING big_countrie >= 20;

-- 예시 4 : 평균 인구수가 10000000 이 넘는 대륙 의 국가 수 
SELECT co.`Continent`,COUNT(*)
FROM country AS co
GROUP BY co.`Continent`
HAVING AVG(co.`Population`) > 10000000;