-- ==========================================
-- Retail Sales & Customer Intelligence Analytics
-- Day 3: SQL Business Analysis
-- ==========================================

-- 1. Overall Business Performance
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- 2. Category-wise Sales
SELECT
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;


-- 3. Region-wise Sales
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;


-- 4. Category-wise Profit
SELECT
    category,
    SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;


-- 5. Top 10 Products by Sales
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Top 10 Customers by Sales
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- 7. Discount vs Profit Analysis
SELECT
    discount,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY discount
ORDER BY discount;


-- 8. Monthly Sales Trend
SELECT
    TO_CHAR(
        CASE
            WHEN order_date LIKE '%-%'
            THEN TO_DATE(order_date, 'DD-MM-YYYY')
            ELSE TO_DATE(order_date, 'MM/DD/YYYY')
        END,
        'YYYY-MM'
    ) AS month,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY month
ORDER BY month;


-- 9. Repeat Customer Analysis
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE order_count > 1) AS repeat_customers,
    COUNT(*) FILTER (WHERE order_count = 1) AS one_time_customers
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) AS customer_orders;