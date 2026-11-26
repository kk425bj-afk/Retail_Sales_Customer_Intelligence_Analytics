-- ==========================================
-- Retail Sales & Customer Intelligence Analytics
-- Day 3: Advanced SQL Analysis
-- ==========================================


-- 1. INNER JOIN
SELECT
    orders.order_id,
    orders.customer_id,
    customers.customer_name,
    orders.sales,
    customers.country
FROM orders
INNER JOIN customers
    ON orders.customer_id = customers.customer_id
LIMIT 10;


-- 2. LEFT JOIN
SELECT
    orders.order_id,
    orders.customer_id,
    customers.customer_name,
    orders.sales
FROM orders
LEFT JOIN customers
    ON orders.customer_id = customers.customer_id
LIMIT 10;


-- 3. LEFT JOIN: Matched and Unmatched Records
SELECT
    COUNT(*) AS total_order_records,
    COUNT(customers.customer_id) AS matched_records,
    COUNT(*) FILTER (
        WHERE customers.customer_id IS NULL
    ) AS unmatched_records
FROM orders
LEFT JOIN customers
    ON orders.customer_id = customers.customer_id;


-- 4. CTE: Top 10 Customers by Sales
WITH customer_sales AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY customer_id, customer_name
)
SELECT *
FROM customer_sales
ORDER BY total_sales DESC
LIMIT 10;


-- 5. ROW_NUMBER(): Customer Sales Ranking
SELECT
    customer_id,
    customer_name,
    total_sales,
    ROW_NUMBER() OVER (
        ORDER BY total_sales DESC
    ) AS row_num
FROM (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY customer_id, customer_name
) AS customer_sales
LIMIT 10;


-- 6. RANK(): Customer Sales Ranking
SELECT
    customer_id,
    customer_name,
    total_sales,
    RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY customer_id, customer_name
) AS customer_sales
LIMIT 20;


-- 7. DENSE_RANK(): Customer Sales Ranking
SELECT
    customer_id,
    customer_name,
    total_sales,
    DENSE_RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY customer_id, customer_name
) AS customer_sales
LIMIT 20;