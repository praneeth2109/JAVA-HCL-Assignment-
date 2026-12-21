-- Topic 1: Database Creation (DDL)

CREATE DATABASE IF NOT EXISTS food_del_db;

USE food_del_db;


-- Customers table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Restaurants table
CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Menu items table
CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_menu_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- Orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- Order items table
CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    -- Composite primary key
    PRIMARY KEY (order_id, item_id),
     CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    CONSTRAINT fk_orderitems_item
    FOREIGN KEY (item_id)
    REFERENCES menu_items(item_id)
);

-- Payments table
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(40) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);



SHOW DATABASES;

SHOW TABLES;

DESC customers;

DESC restaurants;

DESC menu_items;

DESC orders;

DESC order_items;

DESC payments;

-- Topic 4: Insert Data (DML)

-- Insert customers
INSERT INTO customers (customer_name, phone, city)
VALUES
('Prudhvi', '9182063355', 'Patna'),
('Raghu', '9182063356', 'Pune'),
('Praneeth', '9876543210', 'Hyderabad'),
('Rahul', '9876543211', 'Chennai'),
('Kiran', '9876543212', 'Guntur');

-- Insert restaurants
INSERT INTO restaurants (restaurant_name, city)
VALUES
('Paradise', 'Hyderabad'),
('KFC', 'Pune'),
('Dominos', 'Chennai');

-- Insert menu items
INSERT INTO menu_items (restaurant_id, item_name, price)
VALUES
(1, 'Chicken Biryani', 250.00),
(1, 'Chicken 65', 180.00),
(1, 'Paneer 65', 150.00),
(2, 'Zinger Burger', 199.00),
(2, 'French Fries', 99.00),
(3, 'Veg Pizza', 350.00),
(3, 'Cheese Pizza', 550.00);

-- Insert orders
INSERT INTO orders
(customer_id, restaurant_id, order_date, status, total_amount)
VALUES
(3, 1, '2026-12-20', 'Delivered', 430.00),
(2, 2, '2026-12-20', 'Pending', 298.00),
(4, 3, '2026-12-21', 'Delivered', 350.00);

-- Insert order items
INSERT INTO order_items (order_id, item_id, quantity)
VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 1),
(2, 5, 1),
(3, 6, 1);

-- Insert payments
INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Success', 430.00),
(2, 'Cash', 'Pending', 298.00),
(3, 'Credit Card', 'Success', 350.00);

-- Topic 5: SELECT Statement (DQL)

SELECT * FROM customers;

SELECT * FROM restaurants;

SELECT * FROM menu_items;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;

-- Topic 6: WHERE Clause

SELECT *
FROM customers
WHERE city = 'Hyderabad';

SELECT *
FROM menu_items
WHERE price > 200;

-- Topic 7: IN Operator

SELECT *
FROM customers
WHERE city IN ('Patna', 'Pune', 'Guntur');

-- Topic 8: NOT IN Operator

SELECT *
FROM customers
WHERE city NOT IN ('Patna', 'Pune', 'Guntur');

-- Topic 9: BETWEEN Operator

SELECT *
FROM menu_items
WHERE price BETWEEN 100 AND 500;

-- Topic 11: UPDATE Statement (DML)

UPDATE customers
SET phone = '9876543000'
WHERE customer_id = 1;

SELECT * FROM customers;

-- Topic 12: DELETE Statement (DML)

DELETE FROM menu_items
WHERE item_id = 7;

SELECT * FROM menu_items;

-- Topic 13: TRUNCATE Statement (DDL)

-- Removes all records from a table
-- TRUNCATE TABLE customers;

-- Topic 14: DROP Statement (DDL)

-- Removes the entire table
-- DROP TABLE customers;

-- Topic 15: INNER JOIN with Two Tables

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- Topic 16: INNER JOIN with Three Tables

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    r.restaurant_name,
    o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;

-- Topic 17: LEFT JOIN

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- Topic 18: RIGHT JOIN

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

-- Topic 19: UNION

-- Removes duplicate results
SELECT city FROM customers

UNION

SELECT city FROM restaurants;

-- Topic 20: UNION ALL

-- Includes duplicate results
SELECT city FROM customers

UNION ALL

SELECT city FROM restaurants;

-- Topic 21: FULL OUTER JOIN using UNION ALL

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id

UNION ALL

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

