-- Run after importing the four CSV files.
USE pizza_sales;

-- 1. Row counts
SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL SELECT 'order_details', COUNT(*) FROM order_details
UNION ALL SELECT 'pizzas', COUNT(*) FROM pizzas
UNION ALL SELECT 'pizza_types', COUNT(*) FROM pizza_types;

-- 2. Null checks on required fields
SELECT
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(order_date IS NULL) AS null_order_dates,
    SUM(order_time IS NULL) AS null_order_times
FROM orders;

SELECT
    SUM(order_details_id IS NULL) AS null_line_ids,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(pizza_id IS NULL) AS null_pizza_ids,
    SUM(quantity IS NULL OR quantity <= 0) AS invalid_quantities
FROM order_details;

-- 3. Orphan references (expected result: zero rows)
SELECT od.*
FROM order_details AS od
LEFT JOIN orders AS o ON o.order_id = od.order_id
WHERE o.order_id IS NULL;

SELECT od.*
FROM order_details AS od
LEFT JOIN pizzas AS p ON p.pizza_id = od.pizza_id
WHERE p.pizza_id IS NULL;

SELECT p.*
FROM pizzas AS p
LEFT JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
WHERE pt.pizza_type_id IS NULL;

-- 4. Duplicate identifiers (expected result: zero rows)
SELECT order_id, COUNT(*) AS occurrences
FROM orders GROUP BY order_id HAVING COUNT(*) > 1;

SELECT order_details_id, COUNT(*) AS occurrences
FROM order_details GROUP BY order_details_id HAVING COUNT(*) > 1;

-- 5. Basic domain checks
SELECT * FROM pizzas WHERE price < 0 OR size IS NULL OR size = '';
SELECT * FROM orders WHERE order_date > CURRENT_DATE();
