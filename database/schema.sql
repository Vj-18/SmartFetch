-- =================================
-- Code 3 - Create Customers Table
-- =================================
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,

    customer_name VARCHAR(100) NOT NULL,

    email VARCHAR(150) UNIQUE NOT NULL,

    phone VARCHAR(20),

    address TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==================================
-- Code 4 - Create Packages Table
-- ==================================

CREATE TABLE packages (
    package_id SERIAL PRIMARY KEY,

    customer_id INTEGER NOT NULL,

    distance_km NUMERIC(10,2) NOT NULL,

    package_weight_kg NUMERIC(10,2) NOT NULL,

    traffic_level VARCHAR(20),

    weather_condition VARCHAR(20),

    vehicle_type VARCHAR(20),

    warehouse_processing_hours NUMERIC(10,2),

    estimated_delivery_time_hours NUMERIC(10,2),

    predicted_delivery_status VARCHAR(20),

    delivery_status VARCHAR(20) DEFAULT 'Registered',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT valid_traffic
        CHECK (traffic_level IN ('Low', 'Medium', 'High')),

    CONSTRAINT valid_weather
        CHECK (weather_condition IN ('Clear', 'Rain', 'Storm')),

    CONSTRAINT valid_vehicle
        CHECK (vehicle_type IN ('Bike', 'Van', 'Truck')),

    CONSTRAINT valid_prediction
        CHECK (
            predicted_delivery_status IS NULL
            OR predicted_delivery_status IN ('On Time', 'Delayed')
        ),

    CONSTRAINT valid_delivery_status
        CHECK (
            delivery_status IN (
                'Registered',
                'Scheduled',
                'In Transit',
                'Delivered',
                'Cancelled'
            )
        )
);

-- ==========================================
-- Code 5 - Create Delivery Schedules Table
-- ==========================================

CREATE TABLE delivery_schedules (

    schedule_id SERIAL PRIMARY KEY,

    package_id INTEGER UNIQUE NOT NULL,

    scheduled_date DATE NOT NULL,

    preferred_time TIME NOT NULL,

    schedule_status VARCHAR(20) DEFAULT 'Scheduled',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_package
        FOREIGN KEY (package_id)
        REFERENCES packages(package_id)
        ON DELETE CASCADE,

    CONSTRAINT valid_schedule_status
        CHECK (
            schedule_status IN (
                'Scheduled',
                'Completed',
                'Cancelled'
            )
        )
);

-- ==================================
-- Code 7 - Insert Customer Records
-- ==================================

INSERT INTO customers
(customer_name, email, phone, address)

VALUES
('Rahul Sharma', 'rahul@example.com', '9876543210', 'Hyderabad'),

('Priya Reddy', 'priya@example.com', '9876543211', 'Bangalore'),

('Arjun Kumar', 'arjun@example.com', '9876543212', 'Chennai');


-- ==================================
-- Code 8 - Insert Package Records
-- ==================================

INSERT INTO packages
(
    customer_id,
    distance_km,
    package_weight_kg,
    traffic_level,
    weather_condition,
    vehicle_type,
    warehouse_processing_hours
)

VALUES

(1, 150, 2.5, 'Medium', 'Clear', 'Van', 2.0),

(1, 350, 5.0, 'High', 'Rain', 'Truck', 3.0),

(2, 80, 1.5, 'Low', 'Clear', 'Bike', 1.0),

(3, 500, 10.0, 'High', 'Storm', 'Truck', 4.0);


-- ==========================================
-- Code 9 - Insert Delivery Schedule Records
-- ==========================================

INSERT INTO delivery_schedules
(
    package_id,
    scheduled_date,
    preferred_time
)

VALUES

(1, '2026-12-05', '10:00:00'),

(2, '2026-12-06', '14:30:00');

-- ==================================
-- Code 10 - CREATE Operation
-- ==================================

INSERT INTO customers
(customer_name, email, phone, address)

VALUES
('Sneha Rao', 'sneha@example.com', '9876543213', 'Mumbai');

-- ==================================
-- Code 11 - READ Operation
-- ==================================

SELECT * FROM customers;


-- ==================================
-- Code 12 - UPDATE Operation
-- ==================================

UPDATE customers

SET phone = '9999999999'

WHERE customer_id = 1;


-- ==================================
-- Code 13 - DELETE Operation
-- ==================================

DELETE FROM customers

WHERE customer_id = 4;

-- ==================================
-- Code 14 - Retrieve All Packages
-- ==================================

SELECT * FROM packages;

SELECT *
FROM packages
WHERE customer_id = 1;

-- 15
SELECT *
FROM packages
WHERE traffic_level = 'High';

SELECT *
FROM packages
WHERE distance_km > 200;

SELECT *
FROM packages
WHERE package_weight_kg > 5;

SELECT *
FROM packages
WHERE weather_condition IN ('Rain', 'Storm');

-- 16
SELECT *
FROM packages
ORDER BY distance_km DESC;

SELECT *
FROM packages
ORDER BY distance_km DESC
LIMIT 3;

SELECT *
FROM packages
ORDER BY package_weight_kg ASC;


-- ==================================
-- Code 17 - Aggregate Functions
-- ==================================

-- Total number of packages
SELECT COUNT(*)
FROM packages;

-- Average delivery distance
SELECT AVG(distance_km)
FROM packages;

-- Maximum package weight
SELECT MAX(package_weight_kg)
FROM packages;

-- Minimum package weight
SELECT MIN(package_weight_kg)
FROM packages;

-- Average warehouse processing time
SELECT AVG(warehouse_processing_hours)
FROM packages;

-- 
SELECT
    vehicle_type,
    COUNT(*) AS total_packages

FROM packages

GROUP BY vehicle_type;

SELECT
    traffic_level,
    COUNT(*) AS total_packages

FROM packages

GROUP BY traffic_level;

-- 19
-- ==================================
-- Code 19 - INNER JOIN
-- ==================================

SELECT

    customers.customer_id,

    customers.customer_name,

    packages.package_id,

    packages.distance_km,

    packages.vehicle_type,

    packages.delivery_status

FROM customers

INNER JOIN packages

ON customers.customer_id = packages.customer_id;

-- ==================================
-- Code 20 - LEFT JOIN
-- ==================================

SELECT

    customers.customer_name,

    packages.package_id,

    packages.distance_km

FROM customers

LEFT JOIN packages

ON customers.customer_id = packages.customer_id;

-- ==================================
-- Code 21 - Join All Three Tables
-- ==================================

SELECT

    customers.customer_name,

    customers.email,

    packages.package_id,

    packages.distance_km,

    packages.vehicle_type,

    delivery_schedules.scheduled_date,

    delivery_schedules.preferred_time,

    delivery_schedules.schedule_status

FROM customers

INNER JOIN packages

ON customers.customer_id = packages.customer_id

LEFT JOIN delivery_schedules

ON packages.package_id = delivery_schedules.package_id;

-- ==================================
-- Code 22 - Update Package Status
-- ==================================

UPDATE packages

SET delivery_status = 'In Transit'

WHERE package_id = 1;

-- ==================================
-- Code 23 - Final Database Verification
-- ==================================

SELECT

    c.customer_name,

    p.package_id,

    p.distance_km,

    p.delivery_status,

    d.scheduled_date,

    d.preferred_time

FROM customers c

LEFT JOIN packages p

ON c.customer_id = p.customer_id

LEFT JOIN delivery_schedules d

ON p.package_id = d.package_id

ORDER BY c.customer_id;