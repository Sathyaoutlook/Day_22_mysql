-- 6. High Performer Identification System 

USE mini_projects;

ALTER TABLE employees ADD COLUMN performance_score INT;

UPDATE employees SET performance_score = 
CASE emp_id
    WHEN 101 THEN 85
    WHEN 102 THEN 92
    WHEN 103 THEN 78
    WHEN 104 THEN 95
    WHEN 105 THEN 65
    WHEN 106 THEN 88
    WHEN 107 THEN 90
    WHEN 108 THEN 82
END;

SELECT e.emp_name, e.salary, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary > (
    SELECT AVG(salary) 
    FROM employees 
    WHERE dept_id = e.dept_id
);

SELECT emp_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

SELECT 
    d.dept_name,
    AVG(e.performance_score) AS avg_performance,
    AVG(e.salary) AS avg_salary,
    COUNT(e.emp_id) AS employee_count
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY avg_performance DESC;

SELECT 
    emp_name,
    salary,
    performance_score,
    CASE
        WHEN performance_score >= 90 THEN 'Top Performer'
        WHEN performance_score >= 80 THEN 'High Performer'
        WHEN performance_score >= 70 THEN 'Solid Performer'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM employees;