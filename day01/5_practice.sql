CREATE DATABASE practice;

CREATE TABLE practice(student_id INT PRIMARY KEY,
                    name VARCHAR(20) NOT NULL,
                    grade INT);

SELECT *
FROM practice;

INSERT into practice (student_id, name, grade)
VALUES (1, '홍길동', 3),
       (2, '김철수', 2),
       (3, '박병철', 1),
       (4, '안새싹', 3);

UPDATE practice
set grade = 4
WHERE name = '안새싹';

select *
from practice;

DELETE from practice
WHERE grade = 2;

SELECT *
from practice;

DROP TABLE practice;

SHOW TABLES;

DROP DATABASE practice;