-- 20. Vehicle Maintenance Tracker

USE mini_projects;

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    license_plate VARCHAR(20),
    vehicle_type VARCHAR(50),
    last_service_date DATE,
    next_service_due DATE
);

CREATE TABLE maintenance_history (
    service_id INT PRIMARY KEY,
    vehicle_id INT,
    service_date DATE,
    service_type VARCHAR(100),
    cost DECIMAL(10,2),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

INSERT INTO vehicles VALUES
(1, 'ABC123', 'Sedan', '2023-01-15', '2023-07-15'),
(2, 'XYZ789', 'SUV', '2023-03-10', '2023-09-10'),
(3, 'DEF456', 'Truck', '2022-12-20', '2023-06-20'),
(4, 'GHI789', 'Van', '2023-02-28', '2023-08-28');

INSERT INTO maintenance_history VALUES
(101, 1, '2023-01-15', 'Oil Change', 75.00),
(102, 2, '2023-03-10', 'Brake Service', 250.00),
(103, 3, '2022-12-20', 'Major Service', 500.00),
(104, 1, '2022-07-15', 'Tire Rotation', 60.00),
(105, 4, '2023-02-28', 'Oil Change', 80.00),
(106, 2, '2022-09-10', 'Battery Replacement', 200.00);

SELECT 
    vehicle_id,
    license_plate,
    vehicle_type,
    next_service_due
FROM vehicles
WHERE next_service_due BETWEEN CURRENT_DATE() AND DATE_ADD(CURRENT_DATE(), INTERVAL 30 DAY);

SELECT 
    v.vehicle_id,
    v.license_plate,
    SUM(mh.cost) AS total_maintenance_cost
FROM vehicles v
JOIN maintenance_history mh ON v.vehicle_id = mh.vehicle_id
GROUP BY v.vehicle_id, v.license_plate
ORDER BY total_maintenance_cost DESC
LIMIT 1;

SELECT 
    v.vehicle_id,
    v.license_plate,
    v.next_service_due,
    CASE
        WHEN DATEDIFF(v.next_service_due, CURRENT_DATE()) <= 15 THEN 'High'
        WHEN DATEDIFF(v.next_service_due, CURRENT_DATE()) <= 30 THEN 'Medium'
        ELSE 'Low'
    END AS urgency
FROM vehicles v;

SELECT 
    v.vehicle_type,
    COUNT(DISTINCT v.vehicle_id) AS vehicle_count,
    SUM(mh.cost) AS total_cost,
    AVG(mh.cost) AS avg_cost_per_vehicle
FROM vehicles v
LEFT JOIN maintenance_history mh ON v.vehicle_id = mh.vehicle_id
GROUP BY v.vehicle_type;