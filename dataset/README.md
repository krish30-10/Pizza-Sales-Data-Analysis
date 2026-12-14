# Dataset files

Place the four CSV files from the dataset publisher in this directory:

- `orders.csv`: `order_id, order_date, order_time`
- `order_details.csv`: `order_details_id, order_id, pizza_id, quantity`
- `pizzas.csv`: `pizza_id, pizza_type_id, size, price`
- `pizza_types.csv`: `pizza_type_id, name, category, ingredients`

The data is not redistributed here. Download it from its legitimate publisher and check the applicable license/terms. Before importing, inspect the headers, date format, decimal separator and encoding. The SQL scripts target MySQL 8.0 and the columns listed above.
