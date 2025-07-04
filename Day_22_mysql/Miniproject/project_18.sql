-- 18. Freelancer Project Tracker

USE mini_projects;

CREATE TABLE freelancers (
    freelancer_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    freelancer_id INT,
    project_name VARCHAR(100),
    earnings DECIMAL(10,2),
    completion_date DATE,
    FOREIGN KEY (freelancer_id) REFERENCES freelancers(freelancer_id)
);

INSERT INTO freelancers VALUES
(1, 'Sarah Connor', 'Web Development'),
(2, 'Mike Tyson', 'Graphic Design'),
(3, 'Lisa Ray', 'Content Writing'),
(4, 'Tom Hanks', 'Video Editing');

INSERT INTO projects VALUES
(101, 1, 'E-commerce Site', 2500, '2023-01-15'),
(102, 1, 'Company Website', 1800, '2023-02-28'),
(103, 2, 'Logo Design', 500, '2023-01-30'),
(104, 3, 'Blog Articles', 1200, '2023-03-10'),
(105, 4, 'Product Video', 900, '2023-02-15'),
(106, 2, 'Brochure Design', 750, '2023-03-01'),
(107, 1, 'Mobile App', 3200, '2023-03-20');

SELECT 
    f.name,
    f.specialization,
    p.project_name,
    p.earnings,
    (SELECT AVG(earnings) FROM projects WHERE freelancer_id = f.freelancer_id) AS freelancer_avg,
    CASE
        WHEN p.earnings > (SELECT AVG(earnings) FROM projects WHERE freelancer_id = f.freelancer_id) THEN 'Above Average'
        ELSE 'Below Average'
    END AS comparison
FROM freelancers f
JOIN projects p ON f.freelancer_id = p.freelancer_id;

SELECT 
    f.freelancer_id,
    f.name,
    SUM(p.earnings) AS total_earnings,
    CASE
        WHEN SUM(p.earnings) > 5000 THEN 'Top Freelancer'
        WHEN SUM(p.earnings) > 2000 THEN 'Mid-Level'
        ELSE 'Junior'
    END AS level
FROM freelancers f
LEFT JOIN projects p ON f.freelancer_id = p.freelancer_id
GROUP BY f.freelancer_id, f.name;

SELECT 
    f.name,
    COUNT(p.project_id) AS project_count,
    SUM(p.earnings) AS total_earnings
FROM freelancers f
LEFT JOIN projects p ON f.freelancer_id = p.freelancer_id
GROUP BY f.name
ORDER BY total_earnings DESC;