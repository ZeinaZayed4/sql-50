-- Write your PostgreSQL query statement below
WITH orders AS(
    SELECT
        customer_id,
        order_date,
        customer_pref_delivery_date,
        ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date)
        AS rn
    FROM Delivery
)
SELECT
    ROUND(
        AVG(
            CASE WHEN customer_pref_delivery_date = order_date THEN 1
            ELSE 0
            END
        ) * 100.0, 2
    ) AS immediate_percentage
FROM orders
WHERE rn = 1;
