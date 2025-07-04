-- 4.Product Category Merger Report

USE mini_projects;

CREATE TABLE electronics (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE clothing (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE furniture (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO electronics VALUES
(1, 'Laptop', 999.99, 50),
(2, 'Smartphone', 699.99, 100),
(3, 'Headphones', 149.99, 200);

INSERT INTO clothing VALUES
(4, 'T-Shirt', 19.99, 300),
(5, 'Jeans', 49.99, 150),
(6, 'Jacket', 89.99, 80),
(1, 'Smart Watch', 199.99, 120);

INSERT INTO furniture VALUES
(7, 'Desk', 199.99, 40),
(8, 'Chair', 149.99, 60),
(9, 'Bookshelf', 89.99, 30);

SELECT product_id, product_name, price, 'Electronics' AS category FROM electronics
UNION
SELECT product_id, product_name, price, 'Clothing' AS category FROM clothing
UNION
SELECT product_id, product_name, price, 'Furniture' AS category FROM furniture;

SELECT product_id, product_name FROM electronics
UNION ALL
SELECT product_id, product_name FROM clothing
UNION ALL
SELECT product_id, product_name FROM furniture
ORDER BY product_id;

SELECT 
    MAX(price) AS max_price,
    MIN(price) AS min_price,
    AVG(price) AS avg_price
FROM (
    SELECT price FROM electronics
    UNION ALL
    SELECT price FROM clothing
    UNION ALL
    SELECT price FROM furniture
) AS all_products;

SELECT product_name, price,
    CASE 
        WHEN price > 500 THEN 'Premium'
        WHEN price > 100 THEN 'Mid-Range'
        ELSE 'Budget'
    END AS price_category
FROM (
    SELECT product_name, price FROM electronics
    UNION ALL
    SELECT product_name, price FROM clothing
    UNION ALL
    SELECT product_name, price FROM furniture
) AS combined_products;