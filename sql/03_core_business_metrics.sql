-- Core business metrics
USE pizza_sales;

-- 1. Number of distinct orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;

-- 2. Total pizzas sold and gross menu-price revenue
SELECT
    SUM(od.quantity) AS pizzas_sold,
    ROUND(SUM(od.quantity * p.price), 2) AS gross_menu_revenue
FROM order_details AS od
JOIN pizzas AS p ON p.pizza_id = od.pizza_id;

-- 3. Average order value (based on gross menu-price revenue)
WITH order_revenue AS (
    SELECT
        od.order_id,
        SUM(od.quantity * p.price) AS order_value
    FROM order_details AS od
    JOIN pizzas AS p ON p.pizza_id = od.pizza_id
    GROUP BY od.order_id
)
SELECT ROUND(AVG(order_value), 2) AS average_order_value
FROM order_revenue;

-- 4. Largest listed pizza price (returns ties)
SELECT pt.name, p.size, p.price
FROM pizzas AS p
JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
WHERE p.price = (SELECT MAX(price) FROM pizzas)
ORDER BY pt.name, p.size;

-- 5. Product variants available by size
SELECT size, COUNT(*) AS number_of_variants
FROM pizzas
GROUP BY size
ORDER BY number_of_variants DESC, size;
