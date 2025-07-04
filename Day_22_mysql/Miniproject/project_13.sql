-- 13. Supplier Consistency Checker 

USE mini_projects;

CREATE TABLE q1_suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    delivery_days INT
);

CREATE TABLE q2_suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    delivery_days INT
);

INSERT INTO q1_suppliers VALUES
(1, 'Acme Corp', 3),
(2, 'Globex', 5),
(3, 'Initech', 2),
(4, 'Umbrella', 4);

INSERT INTO q2_suppliers VALUES
(1, 'Acme Corp', 4),
(3, 'Initech', 2),
(5, 'Wayne Ent', 3),
(6, 'Stark Ind', 2);

SELECT supplier_id, supplier_name FROM q1_suppliers
INTERSECT
SELECT supplier_id, supplier_name FROM q2_suppliers;

SELECT supplier_id, supplier_name FROM q1_suppliers
EXCEPT
SELECT supplier_id, supplier_name FROM q2_suppliers;

SELECT 
    q1.supplier_id,
    q1.supplier_name,
    q1.delivery_days AS q1_days,
    q2.delivery_days AS q2_days,
    q2.delivery_days - q1.delivery_days AS day_change
FROM q1_suppliers q1
JOIN q2_suppliers q2 ON q1.supplier_id = q2.supplier_id;

SELECT 
    COALESCE(q1.supplier_id, q2.supplier_id) AS supplier_id,
    COALESCE(q1.supplier_name, q2.supplier_name) AS supplier_name,
    CASE
        WHEN q1.supplier_id IS NULL THEN 'New in Q2'
        WHEN q2.supplier_id IS NULL THEN 'Dropped in Q2'
        WHEN q2.delivery_days > q1.delivery_days THEN 'Slower'
        WHEN q2.delivery_days < q1.delivery_days THEN 'Faster'
        ELSE 'Consistent'
    END AS status
FROM q1_suppliers q1
FULL OUTER JOIN q2_suppliers q2 ON q1.supplier_id = q2.supplier_id;