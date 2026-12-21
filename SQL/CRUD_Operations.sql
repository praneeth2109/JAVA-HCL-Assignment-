USE food_del_db;

-- CRUD Operations

-- C - CREATE : Insert new records
-- R - READ   : Retrieve existing records
-- U - UPDATE : Modify existing records
-- D - DELETE : Remove existing records


-- 1. INSERT (DML)

-- Insert Customers

INSERT INTO customers (customer_name, phone, city)
VALUES
('Prudhvi', '9182063355', 'Patna'),
('Raghu', '9182063356', 'Pune'),
('Praneeth', '9182063357', 'Hyderabad'),
('Rahul', '9182063358', 'Chennai'),
('Kiran', '9182063359', 'Guntur');


-- Insert Restaurants

INSERT INTO restaurants (restaurant_name, city)
VALUES
('Paradise', 'Hyderabad'),
('KFC', 'Pune'),
('Dominos', 'Chennai');


-- Insert Menu Items

INSERT INTO menu_items (restaurant_id, item_name, price)
VALUES
(1, 'Chicken Biryani', 250.00),
(1, 'Chicken 65', 180.00),
(1, 'Paneer 65', 150.00),
(2, 'Zinger Burger', 199.00),
(2, 'French Fries', 99.00),
(3, 'Veg Pizza', 350.00),
(3, 'Cheese Pizza', 550.00);


-- Insert Orders

INSERT INTO orders
(customer_id, restaurant_id, order_date, status, total_amount)
VALUES
(3, 1, '2026-12-18', 'Delivered', 430.00),
(2, 2, '2026-12-19', 'Pending', 298.00),
(4, 3, '2026-12-20', 'Delivered', 350.00),
(3, 1, '2026-12-20', 'Delivered', 250.00),
(2, 2, '2026-12-21', 'Delivered', 199.00);


-- Insert Order Items

INSERT INTO order_items (order_id, item_id, quantity)
VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 1),
(2, 5, 1),
(3, 6, 1),
(4, 1, 1),
(5, 4, 1);


-- Insert Payments

INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Success', 430.00),
(2, 'Cash', 'Pending', 298.00),
(3, 'Credit Card', 'Success', 350.00),
(4, 'UPI', 'Success', 250.00),
(5, 'Debit Card', 'Success', 199.00);


-- 2. SELECT (DQL)
-- Retrieves records from a table

SELECT * FROM customers;

SELECT * FROM restaurants;

SELECT * FROM menu_items;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;


-- Select specific columns

SELECT customer_name, phone
FROM customers;

SELECT item_name, price
FROM menu_items;


-- WHERE filters records

SELECT *
FROM customers
WHERE city = 'Guntur';

SELECT *
FROM menu_items
WHERE price > 200;


-- DISTINCT removes duplicate results

SELECT DISTINCT city
FROM customers;


-- AS creates a temporary column name (Alias)

SELECT
    customer_name AS name,
    phone AS mobile_number
FROM customers;


-- 3. UPDATE (DML)
-- Modifies existing records

-- Update single column

UPDATE customers
SET phone = '9999999999'
WHERE customer_id = 1;


-- Update multiple columns

UPDATE customers
SET customer_name = 'Sai',
    city = 'Vijayawada'
WHERE customer_id = 2;


-- Update order status

UPDATE orders
SET status = 'Delivered'
WHERE order_id = 2;


-- Increase price by 10 percent

-- UPDATE menu_items
-- SET price = price * 1.10
-- WHERE restaurant_id = 1;


-- 4. DELETE (DML)
-- Removes selected records

-- Delete a specific menu item

-- DELETE FROM menu_items
-- WHERE item_id = 7;


-- Delete customers from a specific city

-- DELETE FROM customers
-- WHERE city = 'Guntur';


-- Delete all records

-- DELETE FROM payments;


-- 5. TRUNCATE (DDL)
-- Removes all records
-- Keeps the table structure
-- Resets AUTO_INCREMENT in MySQL
-- Does not support WHERE

-- TRUNCATE TABLE payments;


-- 6. DROP (DDL)
-- Removes the entire table including its structure

-- DROP TABLE payments;


-- DELETE vs TRUNCATE vs DROP

-- DELETE
-- Removes selected or all records
-- Supports WHERE
-- Keeps table structure
-- Can be rolled back before commit in InnoDB

-- TRUNCATE
-- Removes all records
-- Does not support WHERE
-- Keeps table structure
-- Resets AUTO_INCREMENT
-- Cannot be rolled back in MySQL

-- DROP
-- Removes records and table structure
-- Does not support WHERE
-- Cannot be rolled back in MySQL
