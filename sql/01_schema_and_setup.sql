-- Pizza Sales Analysis | MySQL 8.0+
-- Creates the relational schema. Import source CSV data after running this file.

CREATE DATABASE IF NOT EXISTS pizza_sales;
USE pizza_sales;

CREATE TABLE IF NOT EXISTS pizza_types (
    pizza_type_id VARCHAR(20) PRIMARY KEY,
    name          VARCHAR(120) NOT NULL,
    category      VARCHAR(50) NOT NULL,
    ingredients   TEXT
);

CREATE TABLE IF NOT EXISTS pizzas (
    pizza_id      VARCHAR(30) PRIMARY KEY,
    pizza_type_id VARCHAR(20) NOT NULL,
    size          VARCHAR(10) NOT NULL,
    price         DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_pizzas_type
        FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id),
    CONSTRAINT chk_pizza_price CHECK (price >= 0)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id   INT PRIMARY KEY,
    order_date DATE NOT NULL,
    order_time TIME NOT NULL
);

CREATE TABLE IF NOT EXISTS order_details (
    order_details_id INT PRIMARY KEY,
    order_id         INT NOT NULL,
    pizza_id         VARCHAR(30) NOT NULL,
    quantity         INT NOT NULL,
    CONSTRAINT fk_details_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_details_pizza
        FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id),
    CONSTRAINT chk_order_quantity CHECK (quantity > 0)
);

CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_time ON orders(order_time);
CREATE INDEX idx_details_order ON order_details(order_id);
CREATE INDEX idx_details_pizza ON order_details(pizza_id);

-- CSV import is intentionally left to the user because file paths and
-- LOCAL INFILE settings differ by machine. See dataset/README.md.
