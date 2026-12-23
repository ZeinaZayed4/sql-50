-- Write your PostgreSQL query statement below
WITH last_change AS (
    SELECT DISTINCT ON (product_id)
        product_id,
        new_price
    FROM Products
    WHERE change_date <= '2019-08-16'
    ORDER BY product_id, change_date DESC
)
SELECT
    p.product_id,
    COALESCE(lc.new_price, 10) AS price
FROM (SELECT DISTINCT product_id FROM Products) p
LEFT JOIN last_change lc
ON p.product_id = lc.product_id;
