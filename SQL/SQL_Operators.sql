
USE food_del_db;

-- 1. Arithmetic Operators

-- +  Addition
-- -  Subtraction
-- *  Multiplication
-- /  Division
-- %  Modulus

SELECT item_name,
       price,
       price + 50 AS increased_price,
       price - 50 AS discounted_price,
       price * 2 AS double_price,
       price / 2 AS half_price,
       price % 10 AS remainder
FROM menu_items;


-- 2. Comparison Operators

-- =   Equal to
-- !=  Not equal to
-- <>  Not equal to
-- >   Greater than
-- <   Less than
-- >=  Greater than or equal to
-- <=  Less than or equal to

SELECT *
FROM customers
WHERE city = 'Guntur';

SELECT *
FROM customers
WHERE city != 'Chennai';

SELECT *
FROM menu_items
WHERE price > 200;

SELECT *
FROM menu_items
WHERE price < 300;

SELECT *
FROM menu_items
WHERE price >= 250;

SELECT *
FROM menu_items
WHERE price <= 500;


-- 3. Logical Operators

-- AND: All conditions must be true
-- OR: At least one condition must be true
-- NOT: Reverses a condition


-- AND Operator

SELECT *
FROM menu_items
WHERE price > 100 AND price < 300;


-- OR Operator

SELECT *
FROM customers
WHERE city = 'Guntur' OR city = 'Hyderabad';


-- NOT Operator

SELECT *
FROM orders
WHERE NOT status = 'Pending';


-- Combining AND and OR

SELECT *
FROM menu_items
WHERE (restaurant_id = 1 OR restaurant_id = 2)
AND price > 150;


-- 4. IN Operator
-- Matches any value from the given list

SELECT *
FROM customers
WHERE city IN ('Guntur', 'Pune', 'Hyderabad');

SELECT *
FROM menu_items
WHERE restaurant_id IN (1, 2);


-- 5. NOT IN Operator
-- Excludes values from the given list

SELECT *
FROM customers
WHERE city NOT IN ('Guntur', 'Pune', 'Hyderabad');

SELECT *
FROM orders
WHERE status NOT IN ('Cancelled', 'Pending');


-- 6. BETWEEN Operator
-- Includes both starting and ending values

SELECT *
FROM menu_items
WHERE price BETWEEN 100 AND 500;


-- BETWEEN with dates

SELECT *
FROM orders
WHERE order_date BETWEEN '2026-12-18' AND '2026-12-20';


-- 7. NOT BETWEEN Operator
-- Returns values outside the given range

SELECT *
FROM menu_items
WHERE price NOT BETWEEN 100 AND 500;


-- 8. LIKE Operator
-- Used for pattern matching

-- %  : Zero or more characters
-- _  : Exactly one character

-- 'A%'     : Starts with A
-- '%A'     : Ends with A
-- '%A%'    : Contains A anywhere
-- '_A%'    : Second character is A
-- '__A%'   : Third character is A
-- '%A_'    : Second-last character is A
-- 'A%B'    : Starts with A and ends with B
-- 'A_B'    : Exactly 3 characters, starts A, ends B
-- '____'   : Exactly 4 characters
-- '____%'  : At least 4 characters
-- 'A__%'   : Starts with A and at least 3 characters


-- Starts with C

SELECT *
FROM menu_items
WHERE item_name LIKE 'C%';


-- Ends with a

SELECT *
FROM menu_items
WHERE item_name LIKE '%a';


-- Contains 65

SELECT *
FROM menu_items
WHERE item_name LIKE '%65%';


-- Second character is e

SELECT *
FROM menu_items
WHERE item_name LIKE '_e%';


-- Third character is i

SELECT *
FROM menu_items
WHERE item_name LIKE '__i%';


-- Second-last character is z

SELECT *
FROM menu_items
WHERE item_name LIKE '%z_';


-- Starts with C and ends with a

SELECT *
FROM menu_items
WHERE item_name LIKE 'C%a';


-- Exactly 5 characters

SELECT *
FROM customers
WHERE customer_name LIKE '_____';


-- At least 5 characters

SELECT *
FROM customers
WHERE customer_name LIKE '_____%';


-- 9. NOT LIKE Operator
-- Excludes matching patterns

SELECT *
FROM menu_items
WHERE item_name NOT LIKE '%65%';

SELECT *
FROM customers
WHERE customer_name NOT LIKE 'P%';


-- 10. IS NULL Operator
-- Checks for missing values

SELECT *
FROM customers
WHERE phone IS NULL;


-- 11. IS NOT NULL Operator
-- Checks for non-NULL values

SELECT *
FROM customers
WHERE phone IS NOT NULL;


-- 12. Operator Precedence

-- Priority 1: Parentheses ()
-- Priority 2: Comparison operators
-- Priority 3: NOT
-- Priority 4: AND
-- Priority 5: OR

SELECT *
FROM menu_items
WHERE (price BETWEEN 100 AND 300)
AND (item_name LIKE 'C%' OR item_name LIKE 'P%');
