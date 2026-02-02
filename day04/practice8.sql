USE sakila; -- 데이터베이스 선택
SELECT DATABASE(); -- 데이터베이스 확인
SHOW TABLES; -- 테이블 목록 확인

-- 카테고리 기반 영화 목록 조회 (기준 목록이 먼저 필요한 경우)

SELECT f1.title, f1.description
FROM film AS f1
WHERE f1.film_id IN (
    SELECT fc.film_id
    FROM film_category AS fc
    INNER JOIN category AS c
    ON c.category_id = fc.category_id
    WHERE c.name = 'Action'
    );

-- 고객별 최신 상태 요약 조회 (행마다 기준이 달라지는 경우)

SELECT
    c.first_name,
    c.last_name,
    (
        SELECT MAX(r.rental_date)
        FROM rental AS r
        WHERE r.customer_id = c.customer_id
    ) AS last_rental_date
FROM customer AS c;


-- 특정 행동 이력 존재 여부 확인 (있다 / 없다만 중요한 경우)
