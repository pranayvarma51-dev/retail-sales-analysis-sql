
-- =====================================================
-- PROJECT: RETAIL SALES ANALYSIS
-- DATABASE: retail_analytics_project
-- DBMS: PostgreSQL
-- DATASET: Simulated retail sales data
-- =====================================================


-- =====================================================
-- 1. OVERALL SALES PERFORMANCE
-- =====================================================

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT CASE
        WHEN o.order_status = 'Completed'
        THEN o.order_id
    END) AS completed_orders,

    COUNT(DISTINCT CASE
        WHEN o.order_status = 'Pending'
        THEN o.order_id
    END) AS pending_orders,

    COUNT(DISTINCT CASE
        WHEN o.order_status = 'Cancelled'
        THEN o.order_id
    END) AS cancelled_orders,

    SUM(CASE
        WHEN o.order_status = 'Completed'
        THEN oi.quantity * oi.unit_price
    END) AS completed_sales_revenue

FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id;


-- =====================================================
-- 2. PRODUCT PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue

FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'Completed'

GROUP BY p.product_name
ORDER BY total_revenue DESC;


-- =====================================================
-- 3. CATEGORY PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue

FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'Completed'

GROUP BY p.category
ORDER BY total_revenue DESC;


-- =====================================================
-- 4. CITY-WISE SALES ANALYSIS
-- =====================================================

-- Revenue by city

SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY c.city
ORDER BY total_revenue DESC;


-- Completed orders by city

SELECT
    c.city,
    COUNT(DISTINCT o.order_id) AS completed_orders

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_status = 'Completed'

GROUP BY c.city
ORDER BY completed_orders DESC;


-- Registered customers by city

SELECT
    city,
    COUNT(*) AS total_customers

FROM customers

GROUP BY city
ORDER BY total_customers DESC;


-- =====================================================
-- 5. CUSTOMER PURCHASE ANALYSIS
-- =====================================================

-- Top 5 customers by completed spending

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spending

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;


-- =====================================================
-- 6. MONTHLY SALES TREND
-- =====================================================

SELECT
    TO_CHAR(o.order_date, 'Mon YYYY') AS month_sales,

    COUNT(DISTINCT CASE
        WHEN o.order_status = 'Completed'
        THEN o.order_id
    END) AS completed_orders,

    SUM(CASE
        WHEN o.order_status = 'Completed'
        THEN oi.quantity * oi.unit_price
    END) AS completed_revenue

FROM order_items oi
JOIN orders o
    ON o.order_id = oi.order_id

GROUP BY TO_CHAR(o.order_date, 'Mon YYYY')
ORDER BY MIN(o.order_date) ASC;


-- =====================================================
-- 7. AVERAGE ORDER VALUE (AOV)
-- =====================================================

SELECT
    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity * oi.unit_price) AS completed_revenue,

    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS average_order_value

FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed';


-- =====================================================
-- 8. PAYMENT METHOD ANALYSIS
-- =====================================================

SELECT
    o.payment_method,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity * oi.unit_price) AS completed_revenue

FROM order_items oi
JOIN orders o
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY o.payment_method
ORDER BY completed_revenue DESC;


-- =====================================================
-- 9. ORDER CANCELLATION ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS total_orders,

    COUNT(CASE
        WHEN order_status = 'Cancelled'
        THEN 1
    END) AS cancelled_orders,

    ROUND(
        COUNT(CASE
            WHEN order_status = 'Cancelled'
            THEN 1
        END)::NUMERIC
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS cancellation_rate

FROM orders;


-- =====================================================
-- 10. REPEAT CUSTOMER ANALYSIS
-- =====================================================

SELECT
    c.customer_name,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity * oi.unit_price) AS completed_spending

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY c.customer_id, c.customer_name

HAVING COUNT(DISTINCT o.order_id) > 1;


-- =====================================================
-- 11. INACTIVE CUSTOMER ANALYSIS
-- Reference date: June 20, 2026
-- Inactivity period: 90 days
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_purchase_date

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.order_status = 'Completed'

GROUP BY c.customer_id, c.customer_name

HAVING
    MAX(o.order_date) < DATE '2026-03-22'
    OR MAX(o.order_date) IS NULL;


-- =====================================================
-- 12. FREQUENTLY PURCHASED PRODUCTS
-- =====================================================

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_units_sold

FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY p.product_name
ORDER BY total_units_sold DESC;
