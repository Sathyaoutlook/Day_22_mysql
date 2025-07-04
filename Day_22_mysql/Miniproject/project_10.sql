-- 10. Cross-Sell Opportunity Finder

USE mini_projects;

CREATE TABLE electronics_purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    amount DECIMAL(10,2),
    purchase_date DATE
);

CREATE TABLE clothing_purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    amount DECIMAL(10,2),
    purchase_date DATE
);

INSERT INTO electronics_purchases VALUES
(1, 101, 1, 999.99, '2023-01-15'),
(2, 102, 2, 699.99, '2023-02-20'),
(3, 103, 3, 149.99, '2023-03-10'),
(4, 101, 2, 699.99, '2023-04-05'),
(5, 104, 1, 999.99, '2023-05-12');

INSERT INTO clothing_purchases VALUES
(1, 102, 5, 49.99, '2023-01-25'),
(2, 103, 6, 89.99, '2023-02-15'),
(3, 105, 5, 49.99, '2023-03-20'),
(4, 101, 7, 89.99, '2023-04-10'),
(5, 102, 8, 120.00, '2023-05-18');

SELECT DISTINCT customer_id 
FROM electronics_purchases
INTERSECT
SELECT DISTINCT customer_id 
FROM clothing_purchases;

SELECT DISTINCT customer_id 
FROM electronics_purchases
EXCEPT
SELECT DISTINCT customer_id 
FROM clothing_purchases;

SELECT customer_id, SUM(amount) AS total_spent
FROM (
    SELECT customer_id, amount FROM electronics_purchases
    UNION ALL
    SELECT customer_id, amount FROM clothing_purchases
) AS all_purchases
GROUP BY customer_id
HAVING SUM(amount) > (
    SELECT AVG(total) 
    FROM (
        SELECT SUM(amount) AS total 
        FROM (
            SELECT amount FROM electronics_purchases
            UNION ALL
            SELECT amount FROM clothing_purchases
        ) AS all_amounts
        GROUP BY customer_id
    ) AS avg_spending
);

SELECT 
    ep.customer_id,
    COUNT(DISTINCT ep.product_id) AS electronics_products,
    COUNT(DISTINCT cp.product_id) AS clothing_products,
    CASE
        WHEN COUNT(DISTINCT cp.product_id) = 0 THEN 'Electronics-only - Suggest Clothing'
        WHEN COUNT(DISTINCT ep.product_id) = 0 THEN 'Clothing-only - Suggest Electronics'
        ELSE 'Cross-category - Suggest Complementary Products'
    END AS recommendation
FROM electronics_purchases ep
FULL OUTER JOIN clothing_purchases cp ON ep.customer_id = cp.customer_id
GROUP BY ep.customer_id;