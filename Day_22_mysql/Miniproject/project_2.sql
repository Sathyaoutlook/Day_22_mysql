-- 2. Department Budget Analyzer 

USE mini_projects;

CREATE TABLE IF NOT EXISTS department_budgets (
    dept_id INT PRIMARY KEY,
    budget DECIMAL(15,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO department_budgets VALUES
(1, 500000), (2, 800000), (3, 600000), (4, 450000);

SELECT 
    d.dept_name,
    AVG(e.salary) AS avg_salary
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING AVG(e.salary) > 50000;

SELECT 
    d.dept_name,
    SUM(e.salary) AS total_salary
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT dept_name
FROM (
    SELECT 
        d.dept_name,
        SUM(e.salary) AS total_salary
    FROM departments d
    JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name
    ORDER BY total_salary DESC
    LIMIT 1
) AS highest_dept;

SELECT 
    d.dept_name,
    db.budget,
    SUM(e.salary) AS salary_expense,
    (SUM(e.salary)/db.budget)*100 AS utilization_percent
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
JOIN department_budgets db ON d.dept_id = db.dept_id
GROUP BY d.dept_name, db.budget;