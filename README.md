-- ============================================================
-- FoodHub: Conditional Logic in SQL (IF and CASE) - MySQL
-- Database: foodhub | Tables: restaurants, customers, orders
-- Run foodhub_seed.sql first (once) to create and fill the tables.
-- ============================================================

USE foodhub;

-- ------------------------------------------------------------
-- Request 1: Flag every order by size and by value (IF)
-- Bulk Order = quantity > 2; High Value = price > 20.
-- Expected: 20 rows; 4 Bulk Orders (orders 3, 10, 15, 20); 3 High Value (orders 3, 14, 18).
-- Boundary checks: quantity = 2 stays Standard; order 5 (price 20.00) stays Regular.
-- ------------------------------------------------------------
SELECT order_id,
       item_name,
       quantity,
       price,
       -- Flags the order as Bulk when more than 2 items were ordered, otherwise Standard
       IF(quantity > 2, 'Bulk Order', 'Standard Order') AS 'Order Size',
       -- Flags the order as High Value when the price is above 20.00, otherwise Regular
       IF(price > 20.00, 'High Value', 'Regular') AS 'Value Tier'
FROM orders;

-- ------------------------------------------------------------
-- Request 2: Performance label for every restaurant (CASE)
-- Four outcomes, so CASE is used instead of nested IF().
-- Expected: 10 rows; 3 Excellent, 4 Good, 3 Acceptable, 0 Needs Improvement.
-- Boundary checks: 4.5 = Excellent, 4.0 = Good, 3.5 = Acceptable.
-- ------------------------------------------------------------
SELECT name,
       cuisine,
       avg_rating,
       -- Labels each restaurant by its rating band
       CASE
           WHEN avg_rating >= 4.5 THEN 'Excellent'
           WHEN avg_rating >= 4.0 AND avg_rating < 4.5 THEN 'Good'
           WHEN avg_rating >= 3.5 AND avg_rating < 4.0 THEN 'Acceptable'
           WHEN avg_rating < 3.5 THEN 'Needs Improvement'
       END AS 'Performance Label'
FROM restaurants
ORDER BY avg_rating DESC;

-- ------------------------------------------------------------
-- Request 3: Board summary by price tier (CASE + GROUP BY)
-- Premium: price > 20 | Mid-Range: 10 to 20 inclusive | Budget: below 10.
-- Revenue = quantity * price (assumes price is the price of one item).
-- Expected: Mid-Range 11 orders / 295.00; Premium 3 / 171.50; Budget 6 / 83.00.
-- Reconciliation: 20 orders in total, revenue 549.50.
-- GROUP BY uses the CASE result, because the tier is not a column in the table.
-- ------------------------------------------------------------
SELECT
    -- Classifies each order into a price tier based on its price
    CASE
        WHEN price > 20 THEN 'Premium'
        WHEN price BETWEEN 10 AND 20 THEN 'Mid-Range'
        ELSE 'Budget'
    END AS 'Price Tier',
    COUNT(*) AS 'Total Orders',
    ROUND(SUM(quantity * price), 2) AS 'Total Revenue'
FROM orders
GROUP BY `Price Tier`
ORDER BY `Total Revenue` DESC;
