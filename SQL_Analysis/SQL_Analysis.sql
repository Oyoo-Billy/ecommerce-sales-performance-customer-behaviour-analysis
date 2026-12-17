USE maven_fuzzy_factory;
SHOW TABLES;

-- Unique orders
ALTER TABLE orders_cleaned
RENAME COLUMN `ï»¿order_id` TO order_id;

SELECT COUNT(DISTINCT order_id) AS total_unique_orders
FROM orders_cleaned;

-- Total revenue
SELECT SUM(price_usd) AS total_revenue
FROM orders_cleaned;

-- tv rounded
SELECT round(SUM(price_usd), 2) AS total_revenue
FROM orders_cleaned;

-- 5 products that generate highest values
DESCRIBE order_items_cleaned;

SELECT
	 product_id,
     ROUND(SUM(price_usd),2) as total_revenue
FROM order_items_cleaned
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 5;

DESCRIBE products_cleaned;

ALTER TABLE products_cleaned
RENAME COLUMN `ï»¿product_id` TO product_id;

SHOW COLUMNS FROM products_cleaned;

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(oi.price_usd), 2) AS total_revenue
FROM order_items_cleaned AS oi
JOIN products_cleaned AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


DESCRIBE products_cleaned;

-- marketing sources that generate the most website sessions
SHOW columns FROM website_sessions_cleaned;

SELECT
    utm_source,
    COUNT(*) AS total_sessions
FROM website_sessions_cleaned
GROUP BY utm_source
ORDER BY total_sessions DESC;

-- device type that generates most traffic
SHOW COLUMNS FROM website_sessions_cleaned;

SELECT
 device_type,
 COUNT(*) AS total_sessions
FROM website_sessions_cleaned
GROUP BY device_type
ORDER BY total_sessions DESC;
 
-- website session-to-order conversion rate
DESCRIBE website_sessions_cleaned;

SELECT
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        COUNT(DISTINCT o.order_id) * 100.0 /
        COUNT(DISTINCT ws.website_session_id), 2
    ) AS conversion_rate
FROM website_sessions_cleaned AS ws
LEFT JOIN orders_cleaned AS o
    ON ws.website_session_id = o.website_session_id;
    
SHOW COLUMNS FROM website_sessions_cleaned;

ALTER TABLE website_sessions_cleaned
RENAME COLUMN `ï»¿website_session_id` TO website_session_id;


-- total number and value of refunds
SELECT
    COUNT(*) AS total_refund_records,
    ROUND(SUM(refund_amount_usd), 2) AS total_refund_value
FROM order_item_refunds_cleaned;

-- highest and lowest revenue months
SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS order_month,
    ROUND(SUM(price_usd), 2) AS monthly_revenue
FROM orders_cleaned
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY monthly_revenue DESC;

-- Average order value
SELECT
    ROUND(AVG(price_usd), 2) AS average_order_value
FROM orders_cleaned;


-- ALTER TABLE website_pageviews_cleaned
-- RENAME COLUMN `ï»¿website_pageview_id` TO webiste_pageview_id;

-- ALTER TABLE order_item_refunds_cleaned
-- RENAME COLUMN `ï»¿order_item_refund_id` TO order_item_refund_id;

-- ALTER TABLE order_items_cleaned
-- RENAME COLUMN `ï»¿order_item_id` TO order_item_id