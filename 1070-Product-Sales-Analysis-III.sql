-- Write your PostgreSQL query statement below
WITH fr AS (
    SELECT
        product_id,
        year,
        MIN(year) OVER(PARTITION BY product_id) AS first_year,
        quantity,
        price
    FROM Sales
)
SELECT
    product_id,
    first_year,
    quantity,
    price
FROM fr
WHERE first_year = year;
