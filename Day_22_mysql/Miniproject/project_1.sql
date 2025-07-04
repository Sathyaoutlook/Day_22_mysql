-- 1. Employee Salary Insight Dashboard 
CREATE DATABASE mini_projects;
USE mini_projects;


CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


INSERT INTO departments VALUES 
(1, 'HR'), (2, 'IT'), (3, 'Finance'), (4, 'Marketing');

INSERT INTO employees VALUES
(101, 'John Smith', 75000, 1),
(102, 'Jane Doe', 82000, 2),
(103, 'Mike Johnson', 68000, 3),
(104, 'Sarah Williams', 91000, 2),
(105, 'David Brown', 58000, 1),
(106, 'Emily Davis', 72000, 3),
(107, 'Robert Wilson', 85000, 4),
(108, 'Lisa Miller', 79000, 2);


SELECT 
    emp_name,
    salary,
    (SELECT MAX(salary) FROM employees) AS company_max,
    (SELECT AVG(salary) FROM employees) AS company_avg,
    (SELECT MIN(salary) FROM employees) AS company_min
FROM employees;


SELECT 
    emp_name,
    salary,
    CASE 
        WHEN salary > (SELECT AVG(salary) * 1.2 FROM employees) THEN 'High'
        WHEN salary < (SELECT AVG(salary) * 0.8 FROM employees) THEN 'Low'
        ELSE 'Medium'
    END AS salary_class
FROM employees;

SELECT 
    e.emp_name,
    e.salary,
    d.dept_name,
    (SELECT AVG(salary) FROM employees WHERE dept_id = e.dept_id) AS dept_avg,
    CASE 
        WHEN e.salary > (SELECT AVG(salary) FROM employees WHERE dept_id = e.dept_id) THEN 'Above Avg'
        ELSE 'Below Avg'
    END AS dept_comparison
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;


SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS employee_count,
    MAX(e.salary) AS max_salary,
    MIN(e.salary) AS min_salary,
    AVG(e.salary) AS avg_salary
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;