-- 19. Course Enrollment Optimizer

USE mini_projects;

CREATE TABLE free_courses (
    enrollment_id INT PRIMARY KEY,
    course_id INT,
    student_id INT,
    enroll_date DATE
);

CREATE TABLE paid_courses (
    enrollment_id INT PRIMARY KEY,
    course_id INT,
    student_id INT,
    enroll_date DATE,
    amount_paid DECIMAL(10,2)
);

CREATE TABLE course_catalog (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    is_paid BOOLEAN
);

INSERT INTO course_catalog VALUES
(1, 'Python Basics', 'Programming', FALSE),
(2, 'Advanced Python', 'Programming', TRUE),
(3, 'Digital Marketing', 'Marketing', FALSE),
(4, 'SEO Masterclass', 'Marketing', TRUE),
(5, 'Graphic Design', 'Design', TRUE);

INSERT INTO free_courses VALUES
(101, 1, 1001, '2023-01-10'),
(102, 3, 1002, '2023-01-15'),
(103, 1, 1003, '2023-02-05'),
(104, 3, 1001, '2023-02-20');

INSERT INTO paid_courses VALUES
(201, 2, 1001, '2023-01-12', 99.99),
(202, 4, 1002, '2023-02-01', 149.99),
(203, 5, 1004, '2023-02-15', 79.99),
(204, 2, 1005, '2023-03-10', 99.99);

SELECT 
    fc.enrollment_id,
    fc.course_id,
    fc.student_id,
    fc.enroll_date,
    0 AS amount_paid,
    'Free' AS course_type
FROM free_courses fc
UNION ALL
SELECT 
    pc.enrollment_id,
    pc.course_id,
    pc.student_id,
    pc.enroll_date,
    pc.amount_paid,
    'Paid' AS course_type
FROM paid_courses pc;

SELECT 
    cc.course_id,
    cc.course_name,
    cc.category,
    COUNT(fc.enrollment_id) AS free_enrollments,
    COUNT(pc.enrollment_id) AS paid_enrollments,
    COUNT(fc.enrollment_id) + COUNT(pc.enrollment_id) AS total_enrollments
FROM course_catalog cc
LEFT JOIN free_courses fc ON cc.course_id = fc.course_id AND NOT cc.is_paid
LEFT JOIN paid_courses pc ON cc.course_id = pc.course_id AND cc.is_paid
GROUP BY cc.course_id, cc.course_name, cc.category;

SELECT 
    course_name,
    total_enrollments,
    CASE
        WHEN total_enrollments > (SELECT AVG(total_enrollments) FROM (
            SELECT COUNT(*) AS total_enrollments FROM free_courses GROUP BY course_id
            UNION ALL
            SELECT COUNT(*) AS total_enrollments FROM paid_courses GROUP BY course_id
        ) AS enroll_counts) THEN 'Popular'
        ELSE 'Regular'
    END AS popularity
FROM (
    SELECT 
        cc.course_name,
        COUNT(fc.enrollment_id) + COUNT(pc.enrollment_id) AS total_enrollments
    FROM course_catalog cc
    LEFT JOIN free_courses fc ON cc.course_id = fc.course_id AND NOT cc.is_paid
    LEFT JOIN paid_courses pc ON cc.course_id = pc.course_id AND cc.is_paid
    GROUP BY cc.course_name
) AS course_stats;