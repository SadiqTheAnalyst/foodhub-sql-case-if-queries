USE foodhub;
SELECT COUNT(*) FROM orders;
SELECT order_id, item_name, quantity, price,
       -- Flags the order as Bulk when more than 2 items were ordered, otherwise Standard
       IF(quantity > 2, 'Bulk Order', 'Standard Order') AS 'Order Size',
       -- Flags the order as High Value when the price is above 20.00, otherwise Regular
       IF(price > 20.00, 'High Value', 'Regular') AS 'Value Tier'
FROM orders;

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