-- Product mix and order-demand analysis
USE pizza_sales;

-- 1. Most frequently ordered size (by item-line count)
SELECT p.size, COUNT(*) AS order_line_count,
       SUM(od.quantity) AS units_sold
FROM order_details AS od
JOIN pizzas AS p ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY order_line_count DESC, units_sold DESC;

-- 2. Top five pizza types by units sold
SELECT pt.name, SUM(od.quantity) AS units_sold
FROM order_details AS od
JOIN pizzas AS p ON p.pizza_id = od.pizza_id
JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
GROUP BY pt.pizza_type_id, pt.name
ORDER BY units_sold DESC, pt.name
LIMIT 5;

-- 3. Units sold by category
SELECT pt.category, SUM(od.quantity) AS units_sold
FROM order_details AS od
JOIN pizzas AS p ON p.pizza_id = od.pizza_id
JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
GROUP BY pt.category
ORDER BY units_sold DESC;

-- 4. Orders by hour of day
SELECT HOUR(order_time) AS order_hour,
       COUNT(*) AS orders_placed
FROM orders
GROUP BY HOUR(order_time)
ORDER BY order_hour;

-- 5. Number of pizza types listed in each category
SELECT category, COUNT(*) AS product_types
FROM pizza_types
GROUP BY category
ORDER BY product_types DESC;

-- 6. Average pizzas sold per active calendar day
WITH daily_units AS (
    SELECT o.order_date, SUM(od.quantity) AS units_sold
    FROM orders AS o
    JOIN order_details AS od ON od.order_id = o.order_id
    GROUP BY o.order_date
)
SELECT ROUND(AVG(units_sold), 2) AS avg_units_per_active_day
FROM daily_units;
