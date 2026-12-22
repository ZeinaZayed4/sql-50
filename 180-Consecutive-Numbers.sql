-- Write your PostgreSQL query statement below
WITH prev_numbers AS (
    SELECT
        num,
        LAG(num, 1) OVER(ORDER BY id) AS prev_num,
        LAG(num, 2) OVER(ORDER BY id) AS second_prev_num
    FROM Logs
)
SELECT DISTINCT num AS ConsecutiveNums
FROM prev_numbers
WHERE
    num = prev_num
    AND prev_num = second_prev_num;
