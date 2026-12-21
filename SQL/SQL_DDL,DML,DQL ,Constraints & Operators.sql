-- Active: 1797835071680@@127.0.0.1@3306
-- Create database
CREATE DATABASE food_del_db;
-- Select database
USE food_del_db;

-- Create customers table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Create restaurants table
CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Create menu items table
CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    -- Link menu items to restaurants
    CONSTRAINT fk_menu_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- Create orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,

    -- Link orders to customers
    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    -- Link orders to restaurants
    CONSTRAINT fk_orders_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- Create order items table
CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,

    -- Composite primary key
    PRIMARY KEY (order_id, item_id),

    -- Link order items to orders
    CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    -- Link order items to menu items
    CONSTRAINT fk_orderitems_item
    FOREIGN KEY (item_id)
    REFERENCES menu_items(item_id)
);

-- Create payments table
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(40) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,

    -- Link payments to orders
    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);

-- Show all tables
SHOW TABLES;

-- Insert customer details
INSERT INTO customers (customer_name, phone, city)
VALUES
('Prudhvi', '9182063355', 'Patna'),
('Raghu', '9182063356', 'Patna'),
('Praneeth', '9876543210', 'Hyderabad'),
('Rahul', '9876543211', 'Pune'),
('Kiran', '9876543212', 'Chennai');

-- Insert restaurant details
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

-- Insert order details
INSERT INTO orders
(customer_id, restaurant_id, order_date, status, total_amount)
VALUES
(3, 1, '2026-12-20', 'Delivered', 430.00),
(4, 2, '2026-12-20', 'Pending', 298.00),
(5, 3, '2026-12-21', 'Delivered', 350.00);

-- Insert order items
INSERT INTO order_items (order_id, item_id, quantity)
VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 1),
(2, 5, 1),
(3, 6, 1);

-- Insert payment details
INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Success', 430.00),
(2, 'Cash', 'Pending', 298.00),
(3, 'Credit Card', 'Success', 350.00);

-- Display all customers
SELECT * FROM customers;

-- Display all restaurants
SELECT * FROM restaurants;

-- Display all menu items
SELECT * FROM menu_items;

-- Display all orders
SELECT * FROM orders;

-- Display all order items
SELECT * FROM order_items;

-- Display all payments
SELECT * FROM payments;

-- IN operator
SELECT *
FROM customers
WHERE city IN ('Patna', 'Pune', 'earth515');

-- NOT IN operator
SELECT *
FROM customers
WHERE city NOT IN ('Patna', 'Pune', 'earth515');

-- BETWEEN operator
SELECT *
FROM menu_items
WHERE price BETWEEN 100 AND 500;

-- Find items containing 65
SELECT *
FROM menu_items
WHERE item_name LIKE '%65%';

-- Find items with e as the second character
SELECT *
FROM menu_items
WHERE item_name LIKE '_e%';

-- Find items starting with C
SELECT *
FROM menu_items
WHERE item_name LIKE 'C%';

-- Find items ending with a
SELECT *
FROM menu_items
WHERE item_name LIKE '%a';

-- Update customer city
UPDATE customers
SET city = 'Vijayawada'
WHERE customer_id = 1;

-- Delete a customer
DELETE FROM customers
WHERE customer_id = 2;

-- Display updated customers
SELECT * FROM customers;
