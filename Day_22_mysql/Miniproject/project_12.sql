-- 12. Product Launch Impact Report

USE mini_projects;

CREATE TABLE product_launches (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    launch_date DATE,
    sales_units INT
);

INSERT INTO product_launches VALUES
(1, 'Quantum Laptop', '2023-01-15', 1500),
(2, 'Smart Glasses', '2023-03-20', 800),
(3, 'Wireless Earbuds', '2022-11-10', 2500),
(4, 'Fitness Tracker', '2023-05-05', 1200),
(5, 'E-Reader', '2022-08-30', 1800);

SELECT product_name, sales_units
FROM product_launches
WHERE launch_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 MONTH);

SELECT 'New Products' AS category, AVG(sales_units) AS avg_sales
FROM product_launches
WHERE launch_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 MONTH)
UNION
SELECT 'Existing Products' AS category, AVG(sales_units) AS avg_sales
FROM product_launches
WHERE launch_date < DATE_SUB(CURRENT_DATE(), INTERVAL 3 MONTH);

SELECT 
    product_name,
    sales_units,
    CASE
        WHEN sales_units > (SELECT AVG(sales_units) * 1.5 FROM product_launches) THEN 'Successful'
        WHEN sales_units < (SELECT AVG(sales_units) * 0.7 FROM product_launches) THEN 'Fail'
        ELSE 'Neutral'
    END AS launch_status
FROM product_launches;