USE food_del_db;

-- ALTER TABLE
-- Used to modify the structure of an existing table.


-- 1. ADD COLUMN
-- Adds a new column to an existing table

ALTER TABLE customers
ADD COLUMN email VARCHAR(100);


-- 2. ADD Multiple Columns

ALTER TABLE customers
ADD COLUMN age INT,
ADD COLUMN address VARCHAR(200);


-- 3. MODIFY COLUMN
-- Changes the datatype or size of a column

ALTER TABLE customers
MODIFY COLUMN email VARCHAR(150);


-- 4. RENAME COLUMN
-- Changes the column name

ALTER TABLE customers
RENAME COLUMN address TO customer_address;


-- 5. CHANGE COLUMN
-- Changes both column name and datatype

ALTER TABLE customers
CHANGE COLUMN customer_address location VARCHAR(250);


-- 6. ADD UNIQUE Constraint
-- Prevents duplicate non-NULL email addresses

ALTER TABLE customers
ADD CONSTRAINT uq_customer_email
UNIQUE (email);


-- 7. ADD CHECK Constraint
-- Validates the customer's age

ALTER TABLE customers
ADD CONSTRAINT chk_customer_age
CHECK (age >= 18);


-- 8. ADD NOT NULL Constraint
-- Existing records must not contain NULL values

-- UPDATE customers
-- SET age = 20
-- WHERE age IS NULL;

-- ALTER TABLE customers
-- MODIFY COLUMN age INT NOT NULL;


-- 9. SET DEFAULT
-- Assigns a default value for future records

ALTER TABLE customers
ALTER COLUMN city SET DEFAULT 'Guntur';


-- 10. DROP DEFAULT
-- Removes the default value

ALTER TABLE customers
ALTER COLUMN city DROP DEFAULT;


-- 11. ADD PRIMARY KEY
-- A table can have only one primary key

-- Example using a separate table

CREATE TABLE delivery_agents (
    agent_id INT NOT NULL,
    agent_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL
);

ALTER TABLE delivery_agents
ADD PRIMARY KEY (agent_id);


-- 12. ADD FOREIGN KEY
-- Establishes a relationship between existing tables

ALTER TABLE orders
ADD COLUMN agent_id INT;

ALTER TABLE orders
ADD CONSTRAINT fk_orders_agent
FOREIGN KEY (agent_id)
REFERENCES delivery_agents(agent_id)
ON DELETE SET NULL
ON UPDATE CASCADE;


-- 13. ADD INDEX
-- Creates an index on an existing table

ALTER TABLE delivery_agents
ADD INDEX idx_agent_name (agent_name);


-- 14. DROP UNIQUE Constraint

-- ALTER TABLE customers
-- DROP INDEX uq_customer_email;


-- 15. DROP CHECK Constraint

-- ALTER TABLE customers
-- DROP CHECK chk_customer_age;


-- 16. REMOVE NOT NULL Constraint
-- Allows NULL values

-- ALTER TABLE customers
-- MODIFY COLUMN age INT NULL;


-- 17. DROP FOREIGN KEY

-- ALTER TABLE orders
-- DROP FOREIGN KEY fk_orders_agent;


-- 18. DROP PRIMARY KEY
-- Remove dependent foreign keys first

-- ALTER TABLE delivery_agents
-- DROP PRIMARY KEY;


-- 19. DROP INDEX

-- ALTER TABLE delivery_agents
-- DROP INDEX idx_agent_name;


-- 20. DROP COLUMN
-- Removes a column and its stored data

-- ALTER TABLE customers
-- DROP COLUMN location;


-- 21. RENAME TABLE
-- Changes the table name

-- ALTER TABLE delivery_agents
-- RENAME TO delivery_partners;


-- 22. Change Column Position

-- FIRST places the column at the beginning

-- ALTER TABLE customers
-- MODIFY COLUMN email VARCHAR(150) FIRST;


-- AFTER places the column after another column

-- ALTER TABLE customers
-- MODIFY COLUMN email VARCHAR(150) AFTER phone;


-- 23. Display Table Structure

DESC customers;

DESC orders;

DESC delivery_agents;


-- 24. Display Complete Table Definition

SHOW CREATE TABLE customers;

SHOW CREATE TABLE orders;


-- 25. Display All Constraints

SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'food_del_db'
ORDER BY table_name, constraint_type;


-- 26. Display Foreign Key Relationships

SELECT
    table_name,
    column_name,
    constraint_name,
    referenced_table_name,
    referenced_column_name
FROM information_schema.key_column_usage
WHERE table_schema = 'food_del_db'
AND referenced_table_name IS NOT NULL;


-- ALTER vs UPDATE

-- ALTER  : Modifies table structure (DDL)
-- UPDATE : Modifies existing records (DML)
