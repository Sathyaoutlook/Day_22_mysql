-- 3. Employee Transfer Tracker 

USE mini_projects;

CREATE TABLE IF NOT EXISTS transfer_history (
    transfer_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    from_dept INT,
    to_dept INT,
    transfer_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (from_dept) REFERENCES departments(dept_id),
    FOREIGN KEY (to_dept) REFERENCES departments(dept_id)
);

INSERT INTO transfer_history (emp_id, from_dept, to_dept, transfer_date) VALUES
(102, 1, 2, '2023-01-15'),
(103, 2, 3, '2023-03-20'),
(105, 1, 4, '2023-05-10'),
(102, 2, 3, '2023-06-25'),
(108, 2, 1, '2023-02-10');

SELECT emp_id, emp_name FROM employees WHERE dept_id = 2
INTERSECT
SELECT emp_id, emp_name FROM employees WHERE dept_id = 3;

SELECT emp_id, emp_name FROM employees WHERE dept_id = 2
EXCEPT
SELECT emp_id, emp_name FROM employees WHERE dept_id = 3;

SELECT e.emp_name, d1.dept_name AS from_dept, d2.dept_name AS to_dept, th.transfer_date
FROM transfer_history th
JOIN employees e ON th.emp_id = e.emp_id
JOIN departments d1 ON th.from_dept = d1.dept_id
JOIN departments d2 ON th.to_dept = d2.dept_id
WHERE th.transfer_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH);

SELECT e.emp_name, COUNT(DISTINCT th.to_dept) + 1 AS dept_count
FROM employees e
LEFT JOIN transfer_history th ON e.emp_id = th.emp_id
GROUP BY e.emp_name;