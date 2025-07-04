-- 14. Student Performance Dashboard

USE mini_projects;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course_id INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE marks (
    student_id INT,
    subject VARCHAR(50),
    score INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO courses VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

INSERT INTO students VALUES
(101, 'Alice Johnson', 1),
(102, 'Bob Smith', 2),
(103, 'Carol Williams', 1),
(104, 'David Brown', 3);

INSERT INTO marks VALUES
(101, 'Programming', 85),
(101, 'Database', 78),
(101, 'Algorithms', 92),
(102, 'Calculus', 88),
(102, 'Algebra', 76),
(103, 'Programming', 90),
(103, 'Database', 85),
(104, 'Mechanics', 82),
(104, 'Thermodynamics', 79);

SELECT 
    subject,
    AVG(score) AS avg_score
FROM marks
GROUP BY subject;

SELECT 
    s.student_name,
    AVG(m.score) AS avg_score,
    CASE
        WHEN AVG(m.score) >= 85 THEN 'Distinction'
        WHEN AVG(m.score) >= 70 THEN 'Merit'
        ELSE 'Pass'
    END AS grade
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_name;

SELECT 
    c.course_name,
    COUNT(DISTINCT s.student_id) AS students,
    AVG(m.score) AS avg_score
FROM courses c
LEFT JOIN students s ON c.course_id = s.course_id
LEFT JOIN marks m ON s.student_id = m.student_id
GROUP BY c.course_name;

SELECT 
    s.student_name,
    AVG(m.score) AS avg_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_name
HAVING AVG(m.score) > (SELECT AVG(score) FROM marks);