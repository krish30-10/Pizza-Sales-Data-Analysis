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
*Built as a practical SQL analytics portfolio project.*
