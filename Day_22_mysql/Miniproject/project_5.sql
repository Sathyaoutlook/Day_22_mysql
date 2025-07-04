-- 5. Customer Purchase Comparison Tool 

USE mini_projects;

CREATE TABLE online_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_purchases DECIMAL(10,2),
    purchase_count INT
);

CREATE TABLE offline_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_purchases DECIMAL(10,2),
    purchase_count INT
);

INSERT INTO online_customers VALUES
(1, 'Alice Johnson', 1250.50, 8),
(2, 'Bob Smith', 780.25, 5),
(3, 'Carol Williams', 2100.75, 12),
(4, 'David Brown', 450.00, 3);

INSERT INTO offline_customers VALUES
(2, 'Bob Smith', 920.40, 6),
(3, 'Carol Williams', 1500.00, 9),
(5, 'Eve Davis', 680.90, 4),
(6, 'Frank Miller', 320.50, 2);

SELECT customer_id, customer_name, total_purchases, purchase_count, 'Online' AS source 
FROM online_customers
UNION ALL
SELECT customer_id, customer_name, total_purchases, purchase_count, 'Offline' AS source 
FROM offline_customers;

SELECT customer_id, customer_name FROM online_customers
INTERSECT
SELECT customer_id, customer_name FROM offline_customers;

SELECT customer_id, customer_name, total_purchases
FROM (
    SELECT customer_id, customer_name, total_purchases FROM online_customers
    UNION ALL
    SELECT customer_id, customer_name, total_purchases FROM offline_customers
) AS all_customers
WHERE total_purchases > (
    SELECT AVG(total_purchases) 
    FROM (
        SELECT total_purchases FROM online_customers
        UNION ALL
        SELECT total_purchases FROM offline_customers
    ) AS avg_purchases
);

SELECT customer_name, 
       SUM(total_purchases) AS lifetime_value,
       SUM(purchase_count) AS total_orders,
       CASE
           WHEN SUM(purchase_count) > 10 THEN 'Frequent'
           WHEN SUM(purchase_count) > 5 THEN 'Regular'
           ELSE 'Occasional'
       END AS frequency_category
FROM (
    SELECT customer_id, customer_name, total_purchases, purchase_count FROM online_customers
    UNION ALL
    SELECT customer_id, customer_name, total_purchases, purchase_count FROM offline_customers
) AS combined_customers
GROUP BY customer_id, customer_name;