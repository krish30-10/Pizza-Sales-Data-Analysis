-- Revenue trends, contribution and category rankings
USE pizza_sales;

-- 1. Top three pizza types by gross menu-price revenue
SELECT pt.name,
       ROUND(SUM(od.quantity * p.price), 2) AS gross_revenue
FROM order_details AS od
JOIN pizzas AS p ON p.pizza_id = od.pizza_id
JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
GROUP BY pt.pizza_type_id, pt.name
ORDER BY gross_revenue DESC
LIMIT 3;

-- 2. Category contribution to total gross menu-price revenue
WITH category_revenue AS (
    SELECT pt.category,
           SUM(od.quantity * p.price) AS revenue
    FROM order_details AS od
    JOIN pizzas AS p ON p.pizza_id = od.pizza_id
    JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
    GROUP BY pt.category
)
SELECT category,
       ROUND(revenue, 2) AS gross_revenue,
       ROUND(100 * revenue / NULLIF(SUM(revenue) OVER (), 0), 2)
           AS revenue_share_pct
FROM category_revenue
ORDER BY revenue DESC;

-- 3. Daily revenue and running cumulative revenue
WITH daily_revenue AS (
    SELECT o.order_date,
           SUM(od.quantity * p.price) AS revenue
    FROM orders AS o
    JOIN order_details AS od ON od.order_id = o.order_id
    JOIN pizzas AS p ON p.pizza_id = od.pizza_id
    GROUP BY o.order_date
)
SELECT order_date,
       ROUND(revenue, 2) AS daily_revenue,
       ROUND(SUM(revenue) OVER (
           ORDER BY order_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ), 2) AS cumulative_revenue
FROM daily_revenue
ORDER BY order_date;

-- 4. Top three pizza types by revenue within each category.
-- DENSE_RANK preserves ties at the cutoff, so a category may return >3 rows.
WITH product_revenue AS (
    SELECT pt.category, pt.name,
           SUM(od.quantity * p.price) AS revenue
    FROM order_details AS od
    JOIN pizzas AS p ON p.pizza_id = od.pizza_id
    JOIN pizza_types AS pt ON pt.pizza_type_id = p.pizza_type_id
    GROUP BY pt.category, pt.pizza_type_id, pt.name
),
ranked_products AS (
    SELECT category, name, revenue,
           DENSE_RANK() OVER (
               PARTITION BY category ORDER BY revenue DESC
           ) AS revenue_rank
    FROM product_revenue
)
SELECT category, name,
       ROUND(revenue, 2) AS gross_revenue,
       revenue_rank
FROM ranked_products
WHERE revenue_rank <= 3
ORDER BY category, revenue_rank, name;
