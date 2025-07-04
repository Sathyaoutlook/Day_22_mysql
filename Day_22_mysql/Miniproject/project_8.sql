
-- 8. Employee Joiner Trend Report
 
USE mini_projects;

ALTER TABLE employees ADD COLUMN join_date DATE;

UPDATE employees SET join_date = 
CASE emp_id
    WHEN 101 THEN '2020-03-15'
    WHEN 102 THEN '2021-06-22'
    WHEN 103 THEN '2021-11-30'
    WHEN 104 THEN '2022-01-10'
    WHEN 105 THEN '2022-05-18'
    WHEN 106 THEN '2022-09-05'
    WHEN 107 THEN '2023-02-28'
    WHEN 108 THEN '2023-04-12'
END;

SELECT emp_name, join_date
FROM employees
WHERE join_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH);

SELECT 
    emp_name,
    join_date,
    (SELECT AVG(join_date) FROM employees) AS company_avg_join_date,
    CASE
        WHEN join_date < (SELECT AVG(join_date) FROM employees) THEN 'Before Average'
        ELSE 'After Average'
    END AS join_status
FROM employees;

SELECT 
    DATE_FORMAT(join_date, '%Y-%m') AS join_month,
    COUNT(*) AS new_employees
FROM employees
GROUP BY DATE_FORMAT(join_date, '%Y-%m')
ORDER BY join_month;

SELECT 
    YEAR(join_date) AS join_year,
    COUNT(*) AS employee_count,
    CASE
        WHEN COUNT(*) > 2 THEN 'High Hiring'
        WHEN COUNT(*) > 1 THEN 'Moderate Hiring'
        ELSE 'Low Hiring'
    END AS hiring_level
FROM employees
GROUP BY YEAR(join_date)
ORDER BY join_year;