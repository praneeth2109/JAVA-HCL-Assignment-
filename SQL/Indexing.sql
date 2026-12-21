USE food_del_db;

-- Indexing
-- Improves the speed of data retrieval.
-- Reduces the need for full table scans.
-- Requires additional storage and maintenance.


-- 1. Single Column Index
-- Creates an index on a single column

CREATE INDEX idx_customer_city
ON customers(city);

SELECT *
FROM customers
WHERE city = 'Guntur';


-- 2. Index on Order Status

CREATE INDEX idx_order_status
ON orders(status);

SELECT *
FROM orders
WHERE status = 'Delivered';


-- 3. Composite Index
-- Creates an index on multiple columns

CREATE INDEX idx_order_date_status
ON orders(order_date, status);

SELECT *
FROM orders
WHERE order_date = '2026-12-20'
AND status = 'Delivered';


-- Leftmost Prefix Rule
-- Index (order_date, status) supports searches on:
-- order_date
-- order_date and status
-- Searches on status alone generally cannot use
-- this index for a direct lookup.


-- 4. Unique Index
-- Prevents duplicate non-NULL values

-- Example syntax
-- Phone already has a UNIQUE constraint in our table.

-- CREATE UNIQUE INDEX idx_customer_phone
-- ON customers(phone);

SELECT *
FROM customers
WHERE phone = '9182063357';


-- 5. Clustered Index
-- InnoDB uses the primary key as the clustered index
-- when a primary key exists.
-- Its leaf nodes contain the complete row data.
-- Only one clustered index per table.

SELECT *
FROM customers
WHERE customer_id = 3;


-- 6. Non-Clustered Index (Secondary Index)
-- Stores indexed values and primary key values in InnoDB.
-- Multiple secondary indexes are allowed per table.

CREATE INDEX idx_customer_name
ON customers(customer_name);

SELECT *
FROM customers
WHERE customer_name = 'Praneeth';


-- 7. Index on Price
-- Useful for range-based searching

CREATE INDEX idx_menu_price
ON menu_items(price);

SELECT *
FROM menu_items
WHERE price BETWEEN 100 AND 300;


-- 8. Index with LIKE Operator

-- Can use an index for prefix searching

SELECT *
FROM customers
WHERE customer_name LIKE 'P%';


-- A leading wildcard prevents a normal B-tree
-- prefix lookup.

SELECT *
FROM customers
WHERE customer_name LIKE '%eth';


-- 9. SHOW INDEX
-- Displays existing indexes of a table

SHOW INDEX FROM customers;

SHOW INDEX FROM orders;

SHOW INDEX FROM menu_items;

SHOW INDEX FROM payments;


-- 10. EXPLAIN
-- Displays the query execution plan

EXPLAIN
SELECT *
FROM customers
WHERE customer_name = 'Praneeth';


-- EXPLAIN Output Columns

-- table         : Table being accessed
-- type          : Access method
-- possible_keys : Available candidate indexes
-- key           : Selected index
-- key_len       : Length of index used
-- rows          : Estimated rows examined
-- filtered      : Estimated percentage of rows retained
-- Extra         : Additional execution information


-- 11. EXPLAIN Before and After Indexing

-- Before creating an index

EXPLAIN
SELECT *
FROM restaurants
WHERE restaurant_name = 'Paradise';


-- Create index

CREATE INDEX idx_restaurant_name
ON restaurants(restaurant_name);


-- After creating an index

EXPLAIN
SELECT *
FROM restaurants
WHERE restaurant_name = 'Paradise';


-- 12. EXPLAIN ANALYZE
-- Executes the query and displays actual performance

EXPLAIN ANALYZE
SELECT *
FROM menu_items
WHERE price > 200;



-- 13. Index Using ALTER TABLE

ALTER TABLE restaurants
ADD INDEX idx_restaurant_city (city);


-- 14. DROP INDEX
-- Removes an index without deleting table records

-- DROP INDEX idx_customer_city ON customers;

-- DROP INDEX idx_order_status ON orders;

-- DROP INDEX idx_menu_price ON menu_items;


-- 15. Display All Indexes in the Database

SELECT
    table_name,
    index_name,
    column_name,
    non_unique,
    index_type
FROM information_schema.statistics
WHERE table_schema = 'food_del_db'
ORDER BY table_name, index_name, seq_in_index;


-- Advantages of Indexing

-- Faster searching
-- Improves filtering performance
-- Can improve JOIN performance
-- Can improve ORDER BY and GROUP BY performance
-- Unique indexes prevent duplicate values


-- Disadvantages of Indexing

-- Requires additional storage
-- Can slow down INSERT operations
-- Can slow down UPDATE operations
-- Can slow down DELETE operations
-- Requires additional maintenance
