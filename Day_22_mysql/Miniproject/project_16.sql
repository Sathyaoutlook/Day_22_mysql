-- 16. Resignation & Replacement Audit

USE mini_projects;

CREATE TABLE resigned_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT,
    resignation_date DATE,
    designation VARCHAR(50)
);

CREATE TABLE hired_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT,
    hire_date DATE,
    designation VARCHAR(50)
);

INSERT INTO resigned_employees VALUES
(201, 'Michael Scott', 1, '2023-01-15', 'Manager'),
(202, 'Jim Halpert', 2, '2023-02-28', 'Developer'),
(203, 'Pam Beesly', 4, '2023-03-10', 'Designer'),
(204, 'Dwight Schrute', 1, '2023-01-30', 'Assistant');

INSERT INTO hired_employees VALUES
(301, 'Andy Bernard', 1, '2023-02-01', 'Manager'),
(302, 'Kelly Kapoor', 3, '2023-03-15', 'Analyst'),
(303, 'Ryan Howard', 2, '2023-04-01', 'Developer'),
(304, 'Stanley Hudson', 4, '2023-01-20', 'Designer');

SELECT re.*
FROM resigned_employees re
LEFT JOIN hired_employees he ON re.designation = he.designation AND re.dept_id = he.dept_id
WHERE he.emp_id IS NULL;

SELECT designation FROM resigned_employees
INTERSECT
SELECT designation FROM hired_employees;

SELECT 
    d.dept_name,
    COUNT(re.emp_id) AS resignations
FROM resigned_employees re
JOIN departments d ON re.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY resignations DESC;

SELECT 
    DATE_FORMAT(resignation_date, '%Y-%m') AS month,
    COUNT(*) AS resignations
FROM resigned_employees
GROUP BY DATE_FORMAT(resignation_date, '%Y-%m')
ORDER BY month;