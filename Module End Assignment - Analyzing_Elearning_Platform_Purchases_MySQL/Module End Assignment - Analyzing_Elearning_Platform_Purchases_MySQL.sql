-- Drop Database if Already Exists
DROP DATABASE IF EXISTS elearning_platform;

/*=====================================================
    CREATE DATABASE
=====================================================*/

CREATE DATABASE elearning_platform;

USE elearning_platform;

/*=====================================================
    CREATE LEARNERS TABLE
    Stores learner information including name
    and country details
=====================================================*/

CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL
);

/*=====================================================
    CREATE COURSES TABLE
    Stores course details, category, and pricing
=====================================================*/

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

/*=====================================================
    CREATE PURCHASES TABLE
    Stores course purchase transactions made
    by learners
=====================================================*/

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT,
    course_id INT,
    quantity INT NOT NULL,
    purchase_date DATE,
    FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

/*=====================================================
    INSERT SAMPLE DATA INTO LEARNERS TABLE
=====================================================*/

INSERT INTO learners VALUES
(101, 'Arun Kumar', 'India'),
(102, 'Sophia Lee', 'Singapore'),
(103, 'John Smith', 'USA'),
(104, 'Priya Sharma', 'India'),
(105, 'Mohammed Ali', 'UAE');

/*=====================================================
    INSERT SAMPLE DATA INTO COURSES TABLE
=====================================================*/

INSERT INTO courses VALUES
(201, 'MySQL for Beginners', 'Database', 120.00),
(202, 'Python Programming', 'Programming', 150.00),
(203, 'Power BI Dashboard', 'Analytics', 180.00),
(204, 'Excel Advanced', 'Analytics', 100.00),
(205, 'Java Fundamentals', 'Programming', 140.00);

/*=====================================================
    INSERT SAMPLE DATA INTO PURCHASES TABLE
=====================================================*/

INSERT INTO purchases VALUES
(301, 101, 201, 1, '2025-01-05'),
(302, 101, 203, 2, '2025-01-10'),
(303, 102, 202, 1, '2025-01-12'),
(304, 103, 204, 3, '2025-01-15'),
(305, 104, 201, 2, '2025-01-18'),
(306, 104, 202, 1, '2025-01-20'),
(307, 105, 203, 1, '2025-01-22'),
(308, 105, 204, 2, '2025-01-25');

/*=====================================================
    DATA EXPLORATION USING INNER JOIN
    Display learner purchase details including
    course information and transaction value
=====================================================*/

SELECT
l.full_name AS learner_name,
c.course_name,
c.category,
p.quantity,
FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
p.purchase_date
FROM purchases p
INNER JOIN learners l
ON p.learner_id = l.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id
ORDER BY (p.quantity * c.unit_price) DESC;

/*=====================================================
    DATA EXPLORATION USING LEFT JOIN
    Display all learners including those
    without purchases
=====================================================*/

SELECT
l.full_name AS learner_name,
c.course_name,
c.category,
p.quantity,
FORMAT(IFNULL(p.quantity * c.unit_price,0),2) AS total_amount,
p.purchase_date
FROM learners l
LEFT JOIN purchases p
ON l.learner_id = p.learner_id
LEFT JOIN courses c
ON p.course_id = c.course_id;
    
/*=====================================================
    DATA EXPLORATION USING RIGHT JOIN
    Display all learner records using
    RIGHT JOIN operation
=====================================================*/

SELECT
l.full_name AS learner_name,
c.course_name,
c.category,
p.quantity,
FORMAT(IFNULL(p.quantity * c.unit_price,0),2) AS total_amount,
p.purchase_date
FROM purchases p
RIGHT JOIN learners l
ON p.learner_id = l.learner_id
LEFT JOIN courses c
ON p.course_id = c.course_id;
    
/*=====================================================
    Q1. TOTAL SPENDING BY EACH LEARNER
    Calculate total amount spent by every learner
    along with their country
=====================================================*/

SELECT
l.learner_id,
l.full_name,
l.country,
FORMAT(SUM(p.quantity * c.unit_price),2) AS total_spent
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY SUM(p.quantity * c.unit_price) DESC;

/*=====================================================
    Q2. TOP 3 MOST PURCHASED COURSES
    Identify the courses with the highest
    total quantity sold
=====================================================*/

SELECT
c.course_name,
SUM(p.quantity) AS total_quantity_sold
FROM courses c
JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.course_name
ORDER BY total_quantity_sold DESC
LIMIT 3;

/*=====================================================
    Q3. CATEGORY-WISE REVENUE ANALYSIS
    Calculate total revenue and number of
    unique learners for each course category
=====================================================*/

SELECT
c.category,
FORMAT(SUM(p.quantity * c.unit_price),2) AS total_revenue,
COUNT(DISTINCT p.learner_id) AS unique_learners
FROM courses c
JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY SUM(p.quantity * c.unit_price) DESC;

/*=====================================================
    Q4. LEARNERS PURCHASING FROM MULTIPLE CATEGORIES
    Identify learners who purchased courses
    from more than one category
=====================================================*/

SELECT
l.full_name,
COUNT(DISTINCT c.category) AS categories_purchased
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.full_name
HAVING COUNT(DISTINCT c.category) > 1;

/*=====================================================
    Q5. COURSES NEVER PURCHASED
    Find courses that have not generated
    any sales transactions
=====================================================*/

SELECT
c.course_id,
c.course_name,
c.category
FROM courses c
LEFT JOIN purchases p
ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;