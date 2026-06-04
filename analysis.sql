-- ================================================
-- Supply Chain Performance Analysis
-- Dataset: DataCo Global Supply Chain Dataset
-- Author: Kimia Bahrololoomi
-- Date: June 2026
-- Tools: SQLite, DB Browser for SQLite
-- ================================================


-- ------------------------------------------------
-- QUERY 0: Overview of delivery status
-- Question: What is the overall delivery performance?
-- ------------------------------------------------
SELECT "Delivery Status", 
       COUNT(*) AS total_orders
FROM supply_chain
GROUP BY "Delivery Status"
ORDER BY total_orders DESC;


-- ------------------------------------------------
-- QUERY 1: Late delivery rate by region
-- Question: Which regions have the worst late delivery rates?
-- ------------------------------------------------
SELECT "Order Region",
       COUNT(*) AS total_orders,
       SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) AS late_orders,
       ROUND(100.0 * SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_rate_percent
FROM supply_chain
GROUP BY "Order Region"
ORDER BY late_rate_percent DESC;


-- ------------------------------------------------
-- QUERY 2: Late delivery rate by shipping mode
-- Question: Which shipping mode causes the most delays?
-- ------------------------------------------------
SELECT "Shipping Mode",
       COUNT(*) AS total_orders,
       SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) AS late_orders,
       ROUND(100.0 * SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_rate_percent,
       ROUND(AVG(CAST("Days for shipping (real)" AS REAL) - CAST("Days for shipment (scheduled)" AS REAL)), 2) AS avg_delay_days
FROM supply_chain
GROUP BY "Shipping Mode"
ORDER BY late_rate_percent DESC;


-- ------------------------------------------------
-- QUERY 3: Late delivery rate by product category
-- Question: Which product categories have the most late deliveries?
-- ------------------------------------------------
SELECT "Category Name",
       COUNT(*) AS total_orders,
       SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) AS late_orders,
       ROUND(100.0 * SUM(CASE WHEN "Delivery Status" = 'Late delivery' THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_rate_percent,
       ROUND(AVG(CAST("Days for shipping (real)" AS REAL)), 2) AS avg_actual_shipping_days
FROM supply_chain
GROUP BY "Category Name"
ORDER BY late_rate_percent DESC
LIMIT 10;


-- ------------------------------------------------
-- QUERY 4: Average shipping delay by region
-- Question: Which regions experience the longest delays?
-- ------------------------------------------------
SELECT "Order Region",
       ROUND(AVG(CAST("Days for shipping (real)" AS REAL) - CAST("Days for shipment (scheduled)" AS REAL)), 2) AS avg_delay_days,
       ROUND(AVG(CAST("Days for shipping (real)" AS REAL)), 2) AS avg_actual_days,
       ROUND(AVG(CAST("Days for shipment (scheduled)" AS REAL)), 2) AS avg_scheduled_days,
       COUNT(*) AS total_orders
FROM supply_chain
GROUP BY "Order Region"
ORDER BY avg_delay_days DESC;


-- ------------------------------------------------
-- QUERY 5: Cancellation rate by region
-- Question: Which regions have the highest order cancellation rates?
-- ------------------------------------------------
SELECT "Order Region",
       COUNT(*) AS total_orders,
       SUM(CASE WHEN "Order Status" = 'CANCELED' THEN 1 ELSE 0 END) AS cancelled_orders,
       ROUND(100.0 * SUM(CASE WHEN "Order Status" = 'CANCELED' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_percent
FROM supply_chain
GROUP BY "Order Region"
ORDER BY cancellation_rate_percent DESC
LIMIT 10;