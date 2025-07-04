-- 9. Department Performance Ranker

USE mini_projects;

SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS employee_count,
    SUM(e.salary) AS total_salary,
    AVG(e.salary) AS avg_salary,
    AVG(e.performance_score) AS avg_performance
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT 
    dept_name,
    avg_performance,
    RANK() OVER (ORDER BY avg_performance DESC) AS performance_rank
FROM (
    SELECT 
        d.dept_name,
        AVG(e.performance_score) AS avg_performance
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name
) AS dept_performance;

SELECT 
    dept_name,
    total_salary,
    avg_performance,
    CASE
        WHEN avg_performance >= 90 THEN 'Excellent'
        WHEN avg_performance >= 85 THEN 'Good'
        WHEN avg_performance >= 80 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance_tag
FROM (
    SELECT 
        d.dept_name AS dept_name,
        SUM(e.salary) AS total_salary,
        AVG(e.performance_score) AS avg_performance
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name
) AS dept_stats;

SELECT 
    dept_name,
    total_salary
FROM (
    SELECT 
        d.dept_name,
        SUM(e.salary) AS total_salary,
        (SELECT AVG(total) FROM (
            SELECT SUM(salary) AS total 
            FROM employees 
            GROUP BY dept_id
        ) AS dept_salaries) AS overall_avg
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name
) AS dept_salary
WHERE total_salary > overall_avg;