-- 17. Product Return & Complaint Analyzer

USE mini_projects;

CREATE TABLE product_returns (
    return_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    return_reason VARCHAR(100),
    return_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(1001, 1, '2023-01-10', 999.99),
(1002, 2, '2023-01-15', 699.99),
(1003, 1, '2023-02-05', 999.99),
(1004, 3, '2023-02-20', 149.99),
(1005, 2, '2023-03-10', 699.99);

INSERT INTO product_returns VALUES
(1, 1001, 1, 'Damaged', '2023-01-20'),
(2, 1002, 2, 'Not as described', '2023-01-25'),
(3, 1003, 1, 'Late delivery', '2023-02-15'),
(4, 1001, 1, 'Changed mind', '2023-01-22'),
(5, 1004, 3, 'Damaged', '2023-03-01');

SELECT 
    p.product_id,
    COUNT(r.return_id) AS return_count
FROM orders p
LEFT JOIN product_returns r ON p.order_id = r.order_id
GROUP BY p.product_id
ORDER BY return_count DESC;

SELECT 
    return_reason,
    COUNT(*) AS count,
    CASE
        WHEN return_reason LIKE '%Damaged%' THEN 'Quality Issue'
        WHEN return_reason LIKE '%Late%' THEN 'Logistics Issue'
        WHEN return_reason LIKE '%Not as described%' THEN 'Description Issue'
        ELSE 'Other'
    END AS reason_category
FROM product_returns
GROUP BY return_reason;

SELECT 
    p.product_id,
    COUNT(DISTINCT p.order_id) AS orders,
    COUNT(DISTINCT r.return_id) AS returns,
    (COUNT(DISTINCT r.return_id) / COUNT(DISTINCT p.order_id)) * 100 AS return_rate
FROM orders p
LEFT JOIN product_returns r ON p.order_id = r.order_id
GROUP BY p.product_id;

SELECT 
    product_id,
    return_rate
FROM (
    SELECT 
        p.product_id,
        (COUNT(DISTINCT r.return_id) / COUNT(DISTINCT p.order_id)) * 100 AS return_rate,
        (SELECT AVG(return_rate) FROM (
            SELECT 
                (COUNT(DISTINCT r.return_id) / COUNT(DISTINCT p.order_id)) * 100 AS return_rate
            FROM orders p
            LEFT JOIN product_returns r ON p.order_id = r.order_id
            GROUP BY p.product_id
        ) AS avg_rates) AS overall_avg
    FROM orders p
    LEFT JOIN product_returns r ON p.order_id = r.order_id
    GROUP BY p.product_id
) AS product_rates
WHERE return_rate > overall_avg;