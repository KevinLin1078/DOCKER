WITH RECURSIVE cte AS (
        SELECT
                house_id,
                refer_id,
                start_time,
                end_time,
                'Y' as use_me
        FROM person 
        WHERE refer_id = 'L888' 

        UNION ALL

        SELECT
                p1.house_id,
                p1.refer_id,
                p1.start_time,
                p1.end_time,
                'Y' as use_me
        FROM cte r 
        where 
)
SELECT * FROM cte;




CREATE TABLE student (
    id INT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    count INT(10),
    rand INT(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

INSERT INTO student (first_name, last_name, count, rand) VALUES ('John',  'Lin', 20, 100);
INSERT INTO student (first_name, last_name, count, rand) VALUES ('Samantha','King', 15, 200);
INSERT INTO student (first_name, last_name, count, rand) VALUES ('Michael','King', 10, 300);
INSERT INTO student (first_name, last_name, count, rand) VALUES ('Emily','Tree', 12, 400);
INSERT INTO student (first_name, last_name, count, rand) VALUES ('Daniel','Lin', 18, 500);



select  first_name, last_name, rand, count, 
        sum(count) over(partition by last_name order by first_name desc) 
from student;


select  first_name, last_name, rand, count, 
        max(count) over(order by rand) 
from student;


DELETE FROM student WHERE id = 5;


CREATE TABLE person (
    house_id VARCHAR(255),
    refer_id VARCHAR(255),
    start_time DATE,
    end_time DATE
);

INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L888', '2023-03-23', '2023-06-23');
INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L900', '2023-05-16', '2023-08-16');
INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L950', '2023-06-16', '2023-10-16');
INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L990', '2023-06-26', '2023-10-16');
INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L999', '2023-11-26', '2023-12-16');

INSERT INTO person (house_id, refer_id, start_time, end_time) VALUES ('H123', 'L999', '2023-05-01', '2023-04-30');



WITH RECURSIVE cte AS (
    SELECT
        p.house_id,
        p.refer_id,
        p.start_time,
        p.end_time,
        'Y' as use_me
    FROM person p
    WHERE p.refer_id = 'L888' 

    UNION ALL

    SELECT
        p1.house_id,
        p1.refer_id,
        p1.start_time,
        p1.end_time,
        CASE WHEN (
            SELECT COUNT(*)
            FROM person t1
            WHERE r.start_time < t1.start_time
                AND r.house_id = t1.house_id
                AND r.refer_id != t1.refer_id
                AND t1.start_time NOT BETWEEN r.start_time AND r.end_time
        ) > 0 THEN 'Y' ELSE 'N' END as use_me
    FROM cte r 
    JOIN person p1 ON p1.house_id = r.house_id
    WHERE use_me = 'Y'
    limit 11
)
SELECT * FROM cte;





WITH RECURSIVE cte AS (
        SELECT
                p.house_id,
                p.refer_id,
                p.start_time,
                p.end_time,
                'Y' as use_me
        FROM person p
        WHERE p.refer_id = 'L888' 

        UNION ALL

        SELECT
                p1.house_id,
                p1.refer_id,
                p1.start_time,
                p1.end_time,
        FROM cte r
        JOIN person p1
        ON p1.house_id = r.house_id
        WHERE use_me = 'Y'
)
SELECT * FROM cte;
