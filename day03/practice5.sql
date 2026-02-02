-- Active: 1769567410503@@127.0.0.1@3306@sakila
USE sakila; -- 데이터베이스 선택
SELECT DATABASE(); -- 데이터베이스 확인
SHOW TABLES; -- 테이블 목록 확인

-- 고객 이름과 주소 함께 보기
SELECT customer.first_name, customer.last_name, address.address
FROM customer
    INNER JOIN
    address
    ON customer.address_id = address.address_id;


-- 영화 제목과 언어 이름 조회하기
SELECT f.title, l.name
FROM film AS f
    INNER JOIN
    language AS l
    ON f.language_id = l.language_id;

-- 모든 고객과 각 고객의 최근 대여일 조회하기
SELECT c.first_name, c.last_name, MAX(r.rental_date)
FROM customer AS c
    LEFT JOIN
    rental AS r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id;

-- 특정 도시에 사는 고객 찾기
SELECT c.first_name, c.last_name, a.city_id, c.email
FROM customer AS c
    INNER JOIN
    address AS a
    ON c.address_id = a.address_id
WHERE a.city_id = 312;


-- 직원별로 처리한 총 결제 건수 구하기
SELECT s.first_name, COUNT(p.amount)
FROM staff AS s
    LEFT JOIN
    payment AS p
    ON s.staff_id = p.staff_id
GROUP BY s.first_name;

-- 결제액 합계가 높은 우수 고객 찾기
SELECT c.first_name, SUM(p.amount)
FROM customer AS c
    INNER JOIN
    payment AS p
    ON c.customer_id = p.customer_id
GROUP BY c.first_name
HAVING SUM(p.amount) >= 180
ORDER BY SUM(p.amount) DESC;
