-- 11. Salary Band Distribution Analyzer

USE mini_projects;

SELECT 
    e.emp_name,
    e.salary,
    d.dept_name,
    CASE
        WHEN e.salary > (SELECT AVG(salary) * 1.5 FROM employees) THEN 'Band A'
        WHEN e.salary > (SELECT AVG(salary) FROM employees) THEN 'Band B'
        ELSE 'Band C'
    END AS salary_band
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

SELECT 
    d.dept_name,
    SUM(CASE WHEN e.salary > (SELECT AVG(salary) * 1.5 FROM employees) THEN 1 ELSE 0 END) AS band_a,
    SUM(CASE WHEN e.salary > (SELECT AVG(salary) FROM employees) 
             AND e.salary <= (SELECT AVG(salary) * 1.5 FROM employees) THEN 1 ELSE 0 END) AS band_b,
    SUM(CASE WHEN e.salary <= (SELECT AVG(salary) FROM employees) THEN 1 ELSE 0 END) AS band_c
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT dept_name
FROM (
    SELECT 
        d.dept_name,
        SUM(CASE WHEN e.salary > (SELECT AVG(salary) * 1.5 FROM employees) THEN 1 ELSE 0 END) AS band_a_count
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name
) AS dept_bands
WHERE band_a_count > 3;