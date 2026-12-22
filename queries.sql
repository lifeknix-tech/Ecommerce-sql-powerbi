-- Project 2: E-Commerce Sales, Profitability & Retention Analysis
-- Database: ecommerce_portfolio (MySQL)
-- Tables: regions, customers, products, sales

USE ecommerce_portfolio;

-- 1. Top spending customers by net revenue (after discounts)
SELECT
    c.customer_id,
    c.full_name,
    COUNT(s.sale_id) AS total_orders,
    SUM((p.unit_price * s.quantity) - COALESCE(s.discount_amount, 0)) AS net_revenue
FROM customers AS c
INNER JOIN sales AS s
    ON c.customer_id = s.customer_id
INNER JOIN products AS p
    ON p.product_id = s.product_id
GROUP BY c.customer_id, c.full_name
ORDER BY net_revenue DESC;

-- 2. Best-selling products by units sold
SELECT
    p.product_id,
    p.product_name,
    SUM(s.quantity) AS total_units_sold
FROM products AS p
INNER JOIN sales AS s
    ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_units_sold DESC;

-- 3. Most profitable products by net profit (after product cost and discounts)
SELECT
    p.product_id,
    p.product_name,
    SUM(((p.unit_price - p.cost_price) * s.quantity) - COALESCE(s.discount_amount, 0)) AS net_profit
FROM products AS p
INNER JOIN sales AS s
    ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY net_profit DESC;

-- 4. Gross revenue by product category
SELECT
    p.category,
    COALESCE(SUM(p.unit_price * s.quantity), 0) AS gross_revenue
FROM products AS p
LEFT JOIN sales AS s
    ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY gross_revenue DESC;

-- 5. Regional sales performance (orders and gross revenue)
SELECT
    r.region_name,
    COUNT(s.sale_id) AS total_orders,
    SUM(p.unit_price * s.quantity) AS gross_revenue
FROM customers AS c
INNER JOIN regions AS r
    ON c.region_id = r.region_id
INNER JOIN sales AS s
    ON c.customer_id = s.customer_id
INNER JOIN products AS p
    ON p.product_id = s.product_id
GROUP BY r.region_name
ORDER BY gross_revenue DESC;

-- 6. Monthly gross revenue and month-over-month growth percentage
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(s.sale_date, '%Y-%m') AS sale_month,
        SUM(p.unit_price * s.quantity) AS monthly_revenue
    FROM sales AS s
    INNER JOIN products AS p
        ON s.product_id = p.product_id
    GROUP BY DATE_FORMAT(s.sale_date, '%Y-%m')
)
SELECT
    sale_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY sale_month) AS prev_month_revenue,
    ROUND(
        ((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY sale_month))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY sale_month), 0)) * 100,
        1
    ) AS mom_growth_pct
FROM monthly_sales
ORDER BY sale_month ASC;

-- 7. Inactive registered customers with zero orders
SELECT
    c.customer_id,
    c.full_name,
    c.signup_date
FROM customers AS c
LEFT JOIN sales AS s
    ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
ORDER BY c.signup_date ASC;
