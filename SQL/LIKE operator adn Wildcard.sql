-- Topic 10: LIKE Operator and Wildcards

-- Wildcard Characters
-- %  : Zero or more characters
-- _  : Exactly one character

-- LIKE Patterns
-- 'A%'     : Starts with A
-- '%A'     : Ends with A
-- '%A%'    : Contains A anywhere
-- '_A%'    : Second character is A
-- '__A%'   : Third character is A
-- '%A_'    : Second-last character is A
-- 'A%B'    : Starts with A and ends with B
-- 'A_B'    : Exactly 3 characters, starts with A and ends with B
-- '____'   : Exactly 4 characters
-- '____%'  : At least 4 characters
-- 'A__%'   : Starts with A and has at least 3 characters

-- Contains 65
SELECT *
FROM menu_items
WHERE item_name LIKE '%65%';

-- Second character is e
SELECT *
FROM menu_items
WHERE item_name LIKE '_e%';

-- Starts with C
SELECT *
FROM menu_items
WHERE item_name LIKE 'C%';

-- Ends with a
SELECT *
FROM menu_items
WHERE item_name LIKE '%a';
