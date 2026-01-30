USE sakila; -- 데이터베이스 선택
SELECT DATABASE(); -- 데이터베이스 확인
SHOW TABLES; -- 테이블 목록 확인

-- 고객의 기본 정보, 주소, 도시 조회
SELECT
    c.first_name,
    c.last_name,
    c.email,
    a.address,
    ct.city
FROM customer AS c
    INNER JOIN
    address AS a
    USING (address_id)
    INNER JOIN
    city AS ct
    USING (city_id);


--특정 지역 고객 타겟팅: London 거주 고객 조회
SELECT
    c.first_name,
    c.last_name,
    c.email,
    a.address,
    ct.city
FROM customer AS c
    INNER JOIN
    address AS a
    USING (address_id)
    INNER JOIN
    city AS ct
    USING (city_id)
WHERE ct.city = 'London';

--도시별 고객 수 조회
SELECT
    ct.city,
    count(*)
FROM customer AS c
    INNER JOIN
    address AS a
    USING (address_id)
    INNER JOIN
    city AS ct
    USING (city_id)
GROUP BY ct.city
ORDER BY count(*) DESC;

--고객 전체 주소 정보 조회 (주소 + 도시 + 국가)
SELECT
    c.first_name,
    c.last_name,
    c.email,
    a.address,
    ct.city,
    co.country
FROM customer AS c
    INNER JOIN
    address AS a
    USING (address_id)
    INNER JOIN
    city AS ct
    USING (city_id)
    INNER JOIN
    country AS co
    USING (country_id);

--배우가 출연한 영화 조회
SELECT
    a.actor_id,
    f.title
FROM
    actor AS a
    INNER JOIN
    film_actor AS fa
    USING (actor_id)
    INNER JOIN
    film AS f
    USING (film_id);

--특정 배우가 출연한 영화의 제목을 조회
SELECT
    a.first_name,
    f.title
FROM
    actor AS a
    INNER JOIN
    film_actor AS fa
    USING (actor_id)
    INNER JOIN
    film AS f
    USING (film_id)
WHERE a.first_name = 'PENELOPE';


DESC film_actor;