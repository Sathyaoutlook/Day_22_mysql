-- 15. Revenue Comparison Engine 

USE mini_projects;

CREATE TABLE monthly_revenue (
    year INT,
    month INT,
    revenue DECIMAL(12,2)
);

INSERT INTO monthly_revenue VALUES
(2022, 1, 125000),
(2022, 2, 118000),
(2022, 3, 142000),
(2022, 4, 135000),
(2022, 5, 148000),
(2022, 6, 155000),
(2022, 7, 132000),
(2022, 8, 145000),
(2022, 9, 160000),
(2022, 10, 172000),
(2022, 11, 185000),
(2022, 12, 210000),
(2023, 1, 135000),
(2023, 2, 128000),
(2023, 3, 152000),
(2023, 4, 145000),
(2023, 5, 158000),
(2023, 6, 165000);

SELECT 
    year,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS avg_monthly
FROM monthly_revenue
GROUP BY year;

SELECT 
    year,
    month,
    revenue,
    (SELECT AVG(revenue) FROM monthly_revenue WHERE year = mr.year) AS yearly_avg,
    revenue - (SELECT AVG(revenue) FROM monthly_revenue WHERE year = mr.year) AS diff_from_avg
FROM monthly_revenue mr;

SELECT 
    year,
    month,
    revenue,
    CASE
        WHEN revenue > (SELECT AVG(revenue) * 1.2 FROM monthly_revenue WHERE year = mr.year) THEN 'High'
        WHEN revenue < (SELECT AVG(revenue) * 0.8 FROM monthly_revenue WHERE year = mr.year) THEN 'Low'
        ELSE 'Average'
    END AS revenue_category
FROM monthly_revenue mr;