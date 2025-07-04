-- Day-22

CREATE DATABASE Advance;
USE Advance;
CREATE TABLE divisions (
    division_id INT PRIMARY KEY,
    division_name VARCHAR(50),
    region VARCHAR(50)
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100),
    division_id INT,
    wage DECIMAL(10,2),
    join_date DATE,
    dob DATE,
    FOREIGN KEY (division_id) REFERENCES divisions(division_id)
);

CREATE TABLE items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    cost DECIMAL(10,2),
    stock INT
);

CREATE TABLE clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    location VARCHAR(50)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    client_id INT,
    item_id INT,
    purchase_date DATE,
    quantity INT,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

CREATE TABLE web_orders (client_name VARCHAR(100));
CREATE TABLE retail_orders (client_name VARCHAR(100));
CREATE TABLE permanent_staff (staff_name VARCHAR(100));
CREATE TABLE temporary_staff (staff_name VARCHAR(100));
CREATE TABLE gadgets (item_name VARCHAR(100));
CREATE TABLE appliances (item_name VARCHAR(100));
CREATE TABLE vendors (location VARCHAR(50));
CREATE TABLE active_staff (staff_id INT);
CREATE TABLE former_staff (staff_id INT);

INSERT INTO divisions VALUES 
(201, 'Technology', 'Mumbai'),
(202, 'Accounting', 'Delhi'),
(203, 'Personnel', 'Kolkata'),
(204, 'Marketing', 'Hyderabad');

INSERT INTO staff VALUES 
(101, 'Arjun Mehta', 201, 82000, '2021-03-20', '1989-05-12'),
(102, 'Kavitha Rao', 202, 68000, '2020-08-15', '1987-09-18'),
(103, 'Suresh Patil', 201, 75000, '2019-11-05', '1984-12-25'),
(104, 'Meera Joshi', 203, 59000, '2022-07-10', '1991-02-14'),
(105, 'Kiran Reddy', 204, 73000, '2020-12-18', '1986-10-30'),
(106, 'Pooja Sharma', 202, 64000, '2021-09-22', '1990-06-07'),
(107, 'Ravi Kumar', 201, 88000, '2018-04-12', '1985-03-28'),
(108, 'Deepa Nair', 203, 61000, '2022-05-25', '1992-08-16');

INSERT INTO items VALUES 
(201, 'Tablet', 45000, 18),
(202, 'Speaker', 2500, 85),
(203, 'Webcam', 4500, 60),
(204, 'Display', 25000, 22),
(205, 'Earbuds', 3500, 40);

INSERT INTO clients VALUES 
(301, 'Global Tech', 'Chennai'),
(302, 'Smart Solutions', 'Pune'),
(303, 'Future Systems', 'Ahmedabad'),
(304, 'Next Gen Labs', 'Kochi');

INSERT INTO web_orders VALUES ('Client X'), ('Client Y'), ('Client Z');
INSERT INTO retail_orders VALUES ('Client Y'), ('Client Z'), ('Client W');
INSERT INTO permanent_staff VALUES ('Raj Singh'), ('Neha Gupta');
INSERT INTO temporary_staff VALUES ('Neha Gupta'), ('Amit Verma');

-- 1. Retrieve each employee's name and compare their salary to the highest salary in the company.
SELECT staff_name, wage, (SELECT MAX(wage) FROM staff) as max_wage
FROM staff;

-- 2. Show each employee's salary and the total number of employees (using subquery).
SELECT staff_name, wage, (SELECT COUNT(*) FROM staff) as total_staff
FROM staff;

-- 3. List employees with their salaries and the minimum salary in their department.
SELECT s.staff_name, s.wage, 
       (SELECT MIN(wage) FROM staff s2 WHERE s2.division_id = s.division_id) as min_division_wage
FROM staff s;

-- 4. Display each product with its price and the highest price in the product table.
SELECT item_name, cost, (SELECT MAX(cost) FROM items) as max_cost
FROM items;

-- 5. Show each employee's bonus as 10% of the max salary (use subquery in SELECT).
SELECT staff_name, wage, 
       (SELECT MAX(wage) FROM staff) * 0.10 as bonus
FROM staff;

-- 6. Display departments where average salary is more than ₹10,000 using a subquery in the FROM clause.
SELECT division_name, avg_wage
FROM (SELECT d.division_name, AVG(s.wage) as avg_wage
      FROM divisions d
      JOIN staff s ON d.division_id = s.division_id
      GROUP BY d.division_id, d.division_name) as division_avg
WHERE avg_wage > 10000;

-- 7. Get department-wise average salaries and sort only those greater than the company-wide average salary.
SELECT division_name, avg_wage
FROM (SELECT d.division_name, AVG(s.wage) as avg_wage
      FROM divisions d
      JOIN staff s ON d.division_id = s.division_id
      GROUP BY d.division_id, d.division_name) as division_avg
WHERE avg_wage > (SELECT AVG(wage) FROM staff)
ORDER BY avg_wage DESC;

-- 8. From a subquery table of top 3 salaried employees, list employee names and departments.
SELECT staff_name, division_name
FROM (SELECT s.staff_name, d.division_name, s.wage
      FROM staff s
      JOIN divisions d ON s.division_id = d.division_id
      ORDER BY s.wage DESC
      LIMIT 3) as top_staff;

-- 9. Calculate total salary by department, only for departments that have more than 5 employees.
SELECT division_name, total_wage
FROM (SELECT d.division_name, SUM(s.wage) as total_wage, COUNT(s.staff_id) as staff_count
      FROM divisions d
      JOIN staff s ON d.division_id = s.division_id
      GROUP BY d.division_id, d.division_name) as division_stats
WHERE staff_count > 5;

-- 10. Create a temporary table using subquery to calculate salary ranges (min, max, avg) per department.
SELECT division_name, min_wage, max_wage, avg_wage
FROM (SELECT d.division_name, 
             MIN(s.wage) as min_wage,
             MAX(s.wage) as max_wage,
             AVG(s.wage) as avg_wage
      FROM divisions d
      JOIN staff s ON d.division_id = s.division_id
      GROUP BY d.division_id, d.division_name) as wage_ranges;

-- 11. Show employees who earn more than the average salary.
SELECT staff_name, wage
FROM staff
WHERE wage > (SELECT AVG(wage) FROM staff);

-- 12. List products whose price is higher than the average price.
SELECT item_name, cost
FROM items
WHERE cost > (SELECT AVG(cost) FROM items);

-- 13. Find employees whose department has more than 3 employees (using COUNT subquery).
SELECT staff_name, division_id
FROM staff s
WHERE (SELECT COUNT(*) FROM staff s2 WHERE s2.division_id = s.division_id) > 3;

-- 14. Get customers who have placed more orders than the average number of orders per customer.
SELECT c.client_name
FROM clients c
WHERE (SELECT COUNT(*) FROM purchases p WHERE p.client_id = c.client_id) > 
      (SELECT AVG(purchase_count) FROM (SELECT COUNT(*) as purchase_count FROM purchases GROUP BY client_id) as avg_purchases);

-- 15. Display products whose quantity is below the minimum quantity across all products.
SELECT item_name, stock
FROM items
WHERE stock < (SELECT MIN(stock) FROM items);

-- 16. Find employees who earn more than the average salary in their department.
SELECT staff_name, wage, division_id
FROM staff s1
WHERE wage > (SELECT AVG(wage) FROM staff s2 WHERE s2.division_id = s1.division_id);

-- 17. List employees who are the highest paid in their department.
SELECT staff_name, wage, division_id
FROM staff s1
WHERE wage = (SELECT MAX(wage) FROM staff s2 WHERE s2.division_id = s1.division_id);

-- 18. Show departments that have at least one employee earning more than ₹50,000.
SELECT DISTINCT d.division_name
FROM divisions d
WHERE EXISTS (SELECT 1 FROM staff s WHERE s.division_id = d.division_id AND s.wage > 50000);

-- 19. List employees whose salaries are higher than all their team members (correlated).
SELECT staff_name, wage, division_id
FROM staff s1
WHERE wage > ALL (SELECT wage FROM staff s2 WHERE s2.division_id = s1.division_id AND s2.staff_id != s1.staff_id);

-- 20. Identify employees who earn less than the maximum salary of any department (non-correlated).
SELECT staff_name, wage
FROM staff
WHERE wage < (SELECT MAX(max_division_wage) 
                FROM (SELECT MAX(wage) as max_division_wage 
                      FROM staff 
                      GROUP BY division_id) as division_max);

-- 21. List all unique customer names from two tables: online_orders and store_orders (use UNION).
SELECT client_name FROM web_orders
UNION
SELECT client_name FROM retail_orders;

-- 22. List all customer names (including duplicates) from online_orders and store_orders (UNION ALL).
SELECT client_name FROM web_orders
UNION ALL
SELECT client_name FROM retail_orders;

-- 23. Combine employee names from full_time_employees and contract_employees.
SELECT staff_name FROM permanent_staff
UNION
SELECT staff_name FROM temporary_staff;

-- 24. Combine all product names from electronics and furniture tables.
SELECT item_name FROM gadgets
UNION
SELECT item_name FROM appliances;

-- 25. Display all city names from customers and suppliers (with and without duplicates).
SELECT location FROM clients
UNION ALL
SELECT location FROM vendors;

SELECT location FROM clients
UNION
SELECT location FROM vendors;

-- 26. Find employees who work in both department 101 (IT) and 102 (Finance) – INTERSECT.
SELECT staff_name FROM staff WHERE division_id = 201
AND staff_name IN (SELECT staff_name FROM staff WHERE division_id = 202);

-- 27. List employees in IT but not in HR – use EXCEPT or MINUS.
SELECT staff_name FROM staff WHERE division_id = 201
AND staff_name NOT IN (SELECT staff_name FROM staff WHERE division_id = 203);

-- 28. Get product IDs available in both wholesale and retail tables.
SELECT item_id FROM wholesale WHERE item_id IN (SELECT item_id FROM retail);

-- 29. Find customers who only ordered from the website, not from stores.
SELECT client_name FROM web_orders 
WHERE client_name NOT IN (SELECT client_name FROM retail_orders);

-- 30. List employee IDs that exist in current_employees but not in resigned_employees.
SELECT staff_id FROM active_staff 
WHERE staff_id NOT IN (SELECT staff_id FROM former_staff);

-- 31. Show total salary paid per department (join with department table).
SELECT d.division_name, SUM(s.wage) as total_wage
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name;

-- 32. Find number of employees in each department.
SELECT d.division_name, COUNT(s.staff_id) as staff_count
FROM divisions d
LEFT JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name;

-- 33. Get department names and average salary of employees working in them.
SELECT d.division_name, AVG(s.wage) as avg_wage
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name;

-- 34. Display departments with a total salary bill above ₹1,00,000.
SELECT d.division_name, SUM(s.wage) as total_wage
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name
HAVING SUM(s.wage) > 100000;

-- 35. Show number of employees hired per year.
SELECT YEAR(join_date) as join_year, COUNT(*) as staff_hired
FROM staff
GROUP BY YEAR(join_date)
ORDER BY join_year;

-- 36. Find departments where the average salary is higher than the company's average salary.
SELECT d.division_name, AVG(s.wage) as avg_wage
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name
HAVING AVG(s.wage) > (SELECT AVG(wage) FROM staff);

-- 37. Display departments and the name of the highest-paid employee in each.
SELECT d.division_name, s.staff_name, s.wage
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
WHERE s.wage = (SELECT MAX(s2.wage) FROM staff s2 WHERE s2.division_id = d.division_id);

-- 38. Get names of departments where the employee count is below the average department size.
SELECT d.division_name
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name
HAVING COUNT(s.staff_id) < (SELECT AVG(staff_count) 
                          FROM (SELECT COUNT(*) as staff_count 
                                FROM staff 
                                GROUP BY division_id) as avg_division_size);

-- 39. Show all departments and count of employees earning more than ₹50,000.
SELECT d.division_name, COUNT(CASE WHEN s.wage > 50000 THEN 1 END) as high_earners
FROM divisions d
LEFT JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name;

-- 40. List employees whose salary is more than their department's average salary.
SELECT s.staff_name, s.wage, d.division_name
FROM staff s
JOIN divisions d ON s.division_id = d.division_id
WHERE s.wage > (SELECT AVG(s2.wage) FROM staff s2 WHERE s2.division_id = s.division_id);

-- 41. Classify employees as High, Medium, or Low salary using CASE WHEN.
SELECT staff_name, wage,
       CASE 
           WHEN wage >= 70000 THEN 'High'
           WHEN wage >= 60000 THEN 'Medium'
           ELSE 'Low'
       END as wage_category
FROM staff;

-- 42. Display product stock status as Low, Moderate, or High based on quantity.
SELECT item_name, stock,
       CASE 
           WHEN stock < 30 THEN 'Low'
           WHEN stock < 70 THEN 'Moderate'
           ELSE 'High'
       END as stock_status
FROM items;

-- 43. Show department-wise count of employees in each salary category (using CASE inside SUM).
SELECT d.division_name,
       SUM(CASE WHEN s.wage >= 70000 THEN 1 ELSE 0 END) as high_wage_count,
       SUM(CASE WHEN s.wage >= 60000 AND s.wage < 70000 THEN 1 ELSE 0 END) as medium_wage_count,
       SUM(CASE WHEN s.wage < 60000 THEN 1 ELSE 0 END) as low_wage_count
FROM divisions d
JOIN staff s ON d.division_id = s.division_id
GROUP BY d.division_id, d.division_name;

-- 44. Show employees with remarks: New Joiner, Mid-Level, or Senior based on their joining year.
SELECT staff_name, join_date,
       CASE 
           WHEN YEAR(join_date) >= 2023 THEN 'New Joiner'
           WHEN YEAR(join_date) >= 2021 THEN 'Mid-Level'
           ELSE 'Senior'
       END as experience_level
FROM staff;

-- 45. For each employee, display salary grade using CASE WHEN with 3 conditions.
SELECT staff_name, wage,
       CASE 
           WHEN wage >= 80000 THEN 'Grade A'
           WHEN wage >= 65000 THEN 'Grade B'
           WHEN wage >= 55000 THEN 'Grade C'
           ELSE 'Grade D'
       END as wage_grade
FROM staff;

-- 46. List employees who joined in the last 6 months using DATE_SUB.
SELECT staff_name, join_date
FROM staff
WHERE join_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- 47. Show employees whose tenure is more than 2 years using DATEDIFF or TIMESTAMPDIFF.
SELECT staff_name, join_date, TIMESTAMPDIFF(YEAR, join_date, CURDATE()) as tenure_years
FROM staff
WHERE TIMESTAMPDIFF(YEAR, join_date, CURDATE()) > 2;

-- 48. Display employees' names and months since their joining.
SELECT staff_name, join_date, TIMESTAMPDIFF(MONTH, join_date, CURDATE()) as months_since_joining
FROM staff;

-- 49. Count how many employees joined in each year using YEAR(hire_date).
SELECT YEAR(join_date) as joining_year, COUNT(*) as staff_joined
FROM staff
GROUP BY YEAR(join_date)
ORDER BY joining_year;

-- 50. List all employees whose birthday is in the current month.
SELECT staff_name, dob
FROM staff
WHERE MONTH(dob) = MONTH(CURDATE());