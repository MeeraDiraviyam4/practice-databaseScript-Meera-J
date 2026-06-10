DROP DATABASE IF EXISTS practice_db;
CREATE DATABASE practice_db;
USE practice_db;

START TRANSACTION;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_order_items_orders
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers (first_name, last_name, email) VALUES
('Meera', 'Jayapal', 'meera.jayapal@example.com'),
('John', 'Doe', 'john.doe@example.com'),
('Mia', 'Brown', 'mia.brown@example.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2026-06-10', 59.98),
(2, '2026-06-10', 24.99),
(1, '2026-06-11', 15.50);

INSERT INTO order_items (order_id, product_name, quantity, unit_price) VALUES
(1, 'Wireless Mouse', 1, 29.99),
(1, 'Keyboard', 1, 29.99),
(2, 'Notebook', 5, 4.99),
(3, 'USB Cable', 1, 15.50);

COMMIT;