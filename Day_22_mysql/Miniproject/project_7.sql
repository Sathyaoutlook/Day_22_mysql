-- 7. Inventory Stock Checker

USE mini_projects;

CREATE TABLE electronics_inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT,
    warehouse VARCHAR(50)
);

CREATE TABLE clothing_inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT,
    warehouse VARCHAR(50)
);

INSERT INTO electronics_inventory VALUES
(1, 'Laptop', 50, 'Warehouse A'),
(2, 'Smartphone', 100, 'Warehouse B'),
(3, 'Tablet', 30, 'Warehouse A'),
(4, 'Monitor', 40, 'Warehouse C');

INSERT INTO clothing_inventory VALUES
(5, 'T-Shirt', 300, 'Warehouse B'),
(6, 'Jeans', 150, 'Warehouse A'),
(7, 'Jacket', 80, 'Warehouse C'),
(8, 'Sneakers', 120, 'Warehouse B');

SELECT item_id, item_name, stock_quantity, warehouse, 'Electronics' AS category 
FROM electronics_inventory
UNION ALL
SELECT item_id, item_name, stock_quantity, warehouse, 'Clothing' AS category 
FROM clothing_inventory;

SELECT AVG(stock_quantity) AS overall_avg_stock
FROM (
    SELECT stock_quantity FROM electronics_inventory
    UNION ALL
    SELECT stock_quantity FROM clothing_inventory
) AS all_stock;

SELECT 
    item_name,
    stock_quantity,
    warehouse,
    CASE
        WHEN stock_quantity > 100 THEN 'High'
        WHEN stock_quantity > 50 THEN 'Moderate'
        ELSE 'Low'
    END AS stock_level
FROM (
    SELECT item_name, stock_quantity, warehouse FROM electronics_inventory
    UNION ALL
    SELECT item_name, stock_quantity, warehouse FROM clothing_inventory
) AS combined_inventory;

SELECT item_name, warehouse 
FROM (
    SELECT item_name, warehouse FROM electronics_inventory
    UNION ALL
    SELECT item_name, warehouse FROM clothing_inventory
) AS all_items
WHERE warehouse = 'Warehouse A'
EXCEPT
SELECT item_name, warehouse 
FROM (
    SELECT item_name, warehouse FROM electronics_inventory
    UNION ALL
    SELECT item_name, warehouse FROM clothing_inventory
) AS all_items
WHERE warehouse = 'Warehouse B';