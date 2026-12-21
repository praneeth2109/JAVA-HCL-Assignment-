-- Part 1: Database Creation and Constraints

CREATE DATABASE IF NOT EXISTS food_del_db;

USE food_del_db;

-- Constraints

-- PRIMARY KEY: Uniquely identifies each record
-- FOREIGN KEY: Establishes relationships between tables
-- NOT NULL: Prevents NULL values
-- UNIQUE: Prevents duplicate non-NULL values
-- CHECK: Validates a condition
-- DEFAULT: Assigns a default value
-- AUTO_INCREMENT: Automatically generates IDs
-- COMPOSITE KEY: Combination of multiple columns

-- Customers Table

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
);

-- Restaurants Table

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Menu Items Table

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),

    CONSTRAINT fk_menu_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- Orders Table

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount > 0),

    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    CONSTRAINT fk_orders_restaurant
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Order Items Table

CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),

    -- Composite Primary Key
    PRIMARY KEY (order_id, item_id),

    CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_orderitems_item
    FOREIGN KEY (item_id)
    REFERENCES menu_items(item_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Payments Table

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(40) NOT NULL DEFAULT 'Pending',
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),

    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Cascading

-- ON DELETE CASCADE: Deletes related child records
-- ON UPDATE CASCADE: Updates related foreign key values
-- SET NULL: Sets related foreign key values to NULL
-- RESTRICT: Prevents changes when dependent records exist
-- NO ACTION: Same as RESTRICT in MySQL InnoDB

-- Display Databases and Tables

SHOW DATABASES;

SHOW TABLES;

-- Table Structure

DESC customers;
DESC restaurants;
DESC menu_items;
DESC orders;
DESC order_items;
DESC payments;

-- Display Constraints

SHOW CREATE TABLE orders;

SELECT table_name, constraint_name, constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'food_del_db';


-- 1. NOT NULL
-- Customer name cannot be NULL

-- Valid
INSERT INTO customers (customer_name, phone, city)
VALUES ('Praneeth', '9876543210', 'Guntur');

-- Invalid: NULL customer name
-- INSERT INTO customers (customer_name, phone, city)
-- VALUES (NULL, '9876543211', 'Guntur');




