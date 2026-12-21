USE food_del_db;

-- Views
-- A view is a virtual table based on a SELECT query.
-- It stores the query definition.
-- It simplifies complex queries and can restrict data access.


-- 1. CREATE VIEW
-- Create a simple view from a single table

CREATE VIEW customer_details AS
SELECT
    customer_id,
    customer_name,
    city
FROM customers;


-- 2. Display View

SELECT * FROM customer_details;


-- 3. View with WHERE Condition
-- Display food items above 200

CREATE VIEW expensive_food AS
SELECT
    item_id,
    item_name,
    price
FROM menu_items
WHERE price > 200;

SELECT * FROM expensive_food;


-- 4. Simple View
-- Created using a single table without aggregation

CREATE VIEW restaurant_details AS
SELECT
    restaurant_id,
    restaurant_name,
    city
FROM restaurants;

SELECT * FROM restaurant_details;


-- 5. Complex View
-- Created using multiple tables or aggregate functions

CREATE VIEW order_summary AS
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    r.restaurant_name,
    o.status,
    o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;

SELECT * FROM order_summary;


-- 6. View with Aggregate Functions and GROUP BY
-- Display restaurant revenue from successful payments

CREATE VIEW restaurant_revenue AS
SELECT
    r.restaurant_id,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders,
    SUM(p.amount) AS total_revenue
FROM restaurants r
INNER JOIN orders o
ON r.restaurant_id = o.restaurant_id
INNER JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY r.restaurant_id, r.restaurant_name;

SELECT * FROM restaurant_revenue;


-- 7. View with LEFT JOIN
-- Display customers including those without orders

CREATE VIEW customer_order_count AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT * FROM customer_order_count;


-- 8. Filtering Data from a View

SELECT *
FROM order_summary
WHERE total_amount > 300;


-- 9. ORDER BY with View

SELECT *
FROM customer_order_count
ORDER BY total_orders DESC;

--FROM restaurant_revenue
--ORDER BY total_revenue DESC;


-- 10. LIMIT with View
-- Top 3 restaurants based on revenue

SELECT *
FROM restaurant_revenue
ORDER BY total_revenue DESC
LIMIT 3;


-- 11. CREATE OR REPLACE VIEW
-- Creates a new view or replaces an existing view

CREATE OR REPLACE VIEW customer_details AS
SELECT
    customer_id,
    customer_name,
    phone,
    city
FROM customers;

SELECT * FROM customer_details;


-- 12. ALTER VIEW
-- Modifies an existing view definition

ALTER VIEW customer_details AS
SELECT
    customer_id,
    customer_name,
    city
FROM customers
WHERE city = 'Guntur';

SELECT * FROM customer_details;


-- 13. Updatable View
-- Changes made through an updatable view
-- affect the original table

CREATE VIEW customer_info AS
SELECT
    customer_id,
    customer_name,
    phone,
    city
FROM customers;


-- UPDATE through View

-- UPDATE customer_info
-- SET city = 'Vijayawada'
-- WHERE customer_id = 1;


-- INSERT through View

-- INSERT INTO customer_info (customer_name, phone, city)
-- VALUES ('Arjun', '9876501234', 'Hyderabad');


-- DELETE through View
-- May fail if foreign key constraints prevent deletion

-- DELETE FROM customer_info
-- WHERE customer_id = 1;


-- Verify original table

SELECT * FROM customers;


-- 14. Non-Updatable View
-- Views containing GROUP BY, DISTINCT or aggregate
-- functions are generally not updatable in MySQL

CREATE VIEW average_food_price AS
SELECT
    restaurant_id,
    AVG(price) AS average_price
FROM menu_items
GROUP BY restaurant_id;

SELECT * FROM average_food_price;


-- Invalid: Cannot update an aggregate view

-- UPDATE average_food_price
-- SET average_price = 500
-- WHERE restaurant_id = 1;


-- 15. WITH CHECK OPTION
-- Prevents inserts and updates through the view
-- that violate its WHERE condition

CREATE VIEW guntur_customers AS
SELECT
    customer_id,
    customer_name,
    phone,
    city
FROM customers
WHERE city = 'Guntur'
WITH CHECK OPTION;


-- Valid: City matches the view condition

-- INSERT INTO guntur_customers (customer_name, phone, city)
-- VALUES ('Sai', '9876501235', 'Guntur');


-- Invalid: City violates the view condition

-- INSERT INTO guntur_customers (customer_name, phone, city)
-- VALUES ('Ram', '9876501236', 'Chennai');


-- 16. View Based on Another View
-- Also called a nested view

CREATE VIEW delivered_orders AS
SELECT *
FROM order_summary
WHERE status = 'Delivered';

SELECT * FROM delivered_orders;


-- 17. SHOW CREATE VIEW
-- Displays the view definition

SHOW CREATE VIEW order_summary;


-- 18. Display All Views

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


-- 19. Check Whether Views Are Updatable

SELECT
    table_name,
    is_updatable
FROM information_schema.views
WHERE table_schema = 'food_del_db';


-- 20. DROP VIEW
-- Removes the view without deleting original table data

-- DROP VIEW customer_details;

-- DROP VIEW IF EXISTS expensive_food;


-- Advantages of Views

-- Simplifies complex queries
-- Supports query reusability
-- Can restrict access to sensitive columns
-- Provides data abstraction


-- Disadvantages of Views

-- Complex views may affect performance
-- Some views cannot be updated
-- Depends on underlying tables
-- Ordinary views do not independently store query results
