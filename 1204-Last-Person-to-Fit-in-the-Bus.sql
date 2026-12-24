-- Write your PostgreSQL query statement below
WITH ordered_queue AS (
    SELECT
        turn,
        person_name,
        SUM(weight) OVER(ORDER BY turn) AS total_weight
    FROM Queue
)
SELECT
    person_name
FROM ordered_queue
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;
