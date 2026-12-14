# Pizza Sales Analysis | SQL Portfolio Project

A relational SQL project that explores pizza-order data to answer practical questions about revenue, product mix, ordering behaviour and sales trends.

**Author:** Krish Srivastava  
**GitHub:** [@krish30-10](https://github.com/krish30-10)  
**Database:** MySQL 8.0+

---

## Project objective

The goal is to turn transactional pizza-sales data into useful business metrics. The analysis covers order volume, revenue, product and size preferences, category performance, hourly demand, daily averages and cumulative sales.

This repository is an independently organized learning and portfolio implementation. The analysis questions are inspired by a public pizza-sales SQL exercise; the SQL organization, explanations, setup notes and business framing here are developed for this repository. Reference: [PizzaHouse-SQL-Project](https://github.com/Kshitij3627/PizzaHouse-SQL-Project).

## Repository map

```text
.
├── README.md
├── dataset/
│   └── README.md
├── sql/
│   ├── 01_schema_and_setup.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_core_business_metrics.sql
│   ├── 04_product_and_demand_analysis.sql
│   └── 05_revenue_trends_and_rankings.sql
└── results/
    └── README.md
```

## Dataset

The commonly used Pizza Sales dataset is organized around four tables:

| Table | Purpose | Key fields |
|---|---|---|
| `orders` | One row per order | `order_id`, `order_date`, `order_time` |
| `order_details` | Items within each order | `order_details_id`, `order_id`, `pizza_id`, `quantity` |
| `pizzas` | Sellable size/price variants | `pizza_id`, `pizza_type_id`, `size`, `price` |
| `pizza_types` | Pizza product descriptions | `pizza_type_id`, `name`, `category`, `ingredients` |

The dataset files are not bundled in this repository yet. Add the four original CSV files to `dataset/` after obtaining permission to use them from the dataset publisher. See [dataset/README.md](dataset/README.md) for expected columns and loading guidance. No sample or fabricated sales figures are presented as actual results.

## Getting started

1. Install MySQL 8.0 or a compatible MySQL client.
2. Obtain the dataset CSV files and place them in `dataset/`.
3. Open a MySQL session and run the schema script:

   ```bash
   mysql -u YOUR_USER -p < sql/01_schema_and_setup.sql
   ```

4. Import the CSV files into the matching tables. The exact import method depends on your MySQL `LOCAL INFILE` configuration and file paths. Column order and date/time formats should match the table definitions.
5. Run the checks and analysis scripts in numerical order:

   ```bash
   mysql -u YOUR_USER -p pizza_sales < sql/02_data_quality_checks.sql
   mysql -u YOUR_USER -p pizza_sales < sql/03_core_business_metrics.sql
   mysql -u YOUR_USER -p pizza_sales < sql/04_product_and_demand_analysis.sql
   mysql -u YOUR_USER -p pizza_sales < sql/05_revenue_trends_and_rankings.sql
   ```

> The scripts assume the standard four-table column names documented above. Review the source CSV headers before importing.

## Analysis questions

### Core business metrics
- How many distinct orders were placed?
- What is the gross menu-price revenue represented by the order lines?
- What is the average order value?
- How many pizzas were sold?

### Product and demand
- Which pizza size is ordered most often?
- Which pizza types lead by quantity?
- Which categories generate the highest unit volume?
- How does order volume vary by hour?
- How many products are available in each category?
- What is the average number of pizzas sold per active sales day?

### Revenue performance
- Which pizza types generate the most revenue?
- What share of revenue comes from each category?
- How does revenue accumulate over time?
- Which three pizza types lead revenue within each category?

## SQL concepts demonstrated

Joins, aggregations, conditional aggregation, scalar subqueries, common table expressions (CTEs), date/time functions, window functions (`SUM OVER`, `RANK`), null checks and data-quality validation.

## Metric definitions and interpretation

- **Gross menu-price revenue:** `quantity × listed pizza price`, summed across order lines. It is not necessarily recognized revenue; discounts, taxes, refunds and delivery fees are outside this dataset model.
- **Order count:** distinct `order_id` values, not the number of item rows.
- **Average daily quantity:** average pizzas sold across dates that appear in the orders table. Dates with zero orders are not included.
- **Category revenue share:** category gross menu-price revenue divided by total gross menu-price revenue.

## Results

Query outputs depend on the dataset version loaded locally. The [results folder](results/README.md) is reserved for verified outputs and findings; it intentionally contains no invented KPI values.

## Future extensions

- Add a reproducible CSV import workflow.
- Export query outputs for a dashboard.
- Compare weekday/weekend and month-over-month demand.
- Evaluate discount scenarios when promotion data is available.
- Add automated SQL checks for key constraints.

## Attribution

This portfolio implementation is inspired by the publicly available [PizzaHouse-SQL-Project](https://github.com/Kshitij3627/PizzaHouse-SQL-Project). The repository is independently structured and documented. Dataset ownership and licensing remain with the dataset's original publisher; obtain and follow its terms before redistributing data.


---

## SQL solutions — 13 analysis tasks

The following questions and query layout provide a step-by-step walkthrough of the pizza-sales analysis. Run these queries after loading the four dataset tables described above.

### Task 1: Retrieve the total number of orders placed.

```sql
SELECT
    COUNT(order_id) AS total_orders
FROM orders;
```

### Task 2: Calculate the total revenue generated from pizza sales.

```sql
SELECT
    ROUND(SUM(order_details.quantity * pizzas.price), 2) AS total_sales
FROM order_details
JOIN pizzas
    ON order_details.pizza_id = pizzas.pizza_id;
```

### Task 3: Identify the highest-priced pizza.

```sql
SELECT
    pizza_types.name,
    pizzas.price
FROM pizza_types
JOIN pizzas
    ON pizzas.pizza_type_id = pizza_types.pizza_type_id
ORDER BY price DESC
LIMIT 1;
```

### Task 4: Identify the most common pizza size ordered.

```sql
SELECT
    pizzas.size,
    COUNT(order_details.order_details_id) AS order_count
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC
LIMIT 1;
```

### Task 5: List the top 5 most ordered pizza types along with their quantities.

```sql
SELECT
    pizza_types.name,
    SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;
```

### Task 6: Find the total quantity of each pizza category ordered.

```sql
SELECT
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity;
```

### Task 7: Determine the distribution of orders by hour of the day.

```sql
SELECT
    HOUR(order_time) AS hour,
    COUNT(order_id) AS orders
FROM orders
GROUP BY HOUR(order_time);
```

### Task 8: Find the category-wise distribution of pizza types.

```sql
SELECT
    category,
    COUNT(name) AS pizza_type_count
FROM pizza_types
GROUP BY category;
```

### Task 9: Calculate the average number of pizzas ordered per day.

```sql
SELECT
    ROUND(AVG(quantity), 0) AS avg_pizzas_ordered
FROM (
    SELECT
        orders.order_date,
        SUM(order_details.quantity) AS quantity
    FROM orders
    JOIN order_details
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS data;
```

### Task 10: Determine the top 3 most ordered pizza types based on revenue.

```sql
SELECT
    pizza_types.name,
    SUM(order_details.quantity * pizzas.price) AS revenue
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;
```

### Task 11: Calculate the percentage contribution of each pizza category to total revenue.

```sql
SELECT
    pizza_types.category,
    ROUND(
        SUM(order_details.quantity * pizzas.price) /
        (
            SELECT SUM(order_details.quantity * pizzas.price)
            FROM order_details
            JOIN pizzas
                ON order_details.pizza_id = pizzas.pizza_id
        ) * 100,
        2
    ) AS revenue
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;
```

### Task 12: Analyze the cumulative revenue generated over time.

```sql
SELECT
    order_date,
    SUM(revenue) OVER (ORDER BY order_date) AS cum_revenue
FROM (
    SELECT
        orders.order_date,
        SUM(order_details.quantity * pizzas.price) AS revenue
    FROM order_details
    JOIN pizzas
        ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS sales;
```

### Task 13: Determine the top 3 pizza types by revenue for each pizza category.

```sql
SELECT
    category,
    name,
    revenue
FROM (
    SELECT
        category,
        name,
        revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS rn
    FROM (
        SELECT
            pizza_types.category,
            pizza_types.name,
            SUM(order_details.quantity * pizzas.price) AS revenue
        FROM pizza_types
        JOIN pizzas
            ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN order_details
            ON order_details.pizza_id = pizzas.pizza_id
        GROUP BY pizza_types.category, pizza_types.name
    ) AS a
) AS b
WHERE rn <= 3;
```

### Query interpretation notes

- Task 4 counts order-detail rows by size, rather than summing the item quantities. It therefore measures line frequency.
- Task 6 sorts category quantities in ascending order as written. Use `ORDER BY quantity DESC` if the goal is to show the largest category first.
- Task 8 counts pizza type records in each category; it does not count units sold.
- Task 11 calculates category-level revenue share (the query groups by `pizza_types.category`), not individual pizza-type share.
- Task 13 uses `RANK()`, so ties can result in more than three pizza types being returned for a category.


---
*Built as a practical SQL analytics portfolio project.*
