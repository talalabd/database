

-- Create and select the database
CREATE DATABASE IF NOT EXISTS PharmacyDB;
USE PharmacyDB;


-- ============================================================
--  TABLE CREATION
-- ============================================================

-- 1. Medicine Table
CREATE TABLE Medicine (
    medicine_id     INT             PRIMARY KEY AUTO_INCREMENT,
    medicine_name   VARCHAR(100)    NOT NULL UNIQUE,
    stock           INT             NOT NULL CHECK (stock >= 0),
    expiry_date     DATE            NOT NULL
);

-- 2. Supplier Table
CREATE TABLE Supplier (
    supplier_id     INT             PRIMARY KEY AUTO_INCREMENT,
    supplier_name   VARCHAR(100)    NOT NULL,
    medicine_id     INT             NOT NULL,
    FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id)
);

-- 3. Staff Table
CREATE TABLE Staff (
    member_id       INT             PRIMARY KEY AUTO_INCREMENT,
    member_name     VARCHAR(100)    NOT NULL,
    counter_number  INT             NOT NULL UNIQUE
);

-- 4. Customer Table
CREATE TABLE Customer (
    customer_id     INT             PRIMARY KEY AUTO_INCREMENT,
    customer_name   VARCHAR(100)    NOT NULL,
    medicine_id     INT             NOT NULL,
    quantity        INT             NOT NULL CHECK (quantity > 0),
    member_id       INT             NOT NULL,
    FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id),
    FOREIGN KEY (member_id)   REFERENCES Staff(member_id)
);


-- ============================================================
--  SAMPLE DATA (INSERT STATEMENTS)
-- ============================================================

-- Insert Medicines
INSERT INTO Medicine (medicine_name, stock, expiry_date) VALUES
('Panadol',        200, '2026-12-31'),
('Amoxicillin',    150, '2025-11-30'),
('Ibuprofen',      180, '2027-03-15'),
('Metformin',      100, '2026-08-20'),
('Omeprazole',      90, '2025-09-10'),
('Aspirin',        300, '2027-06-01'),
('Cetirizine',     120, '2026-05-25'),
('Azithromycin',    80, '2025-07-18');

-- Insert Suppliers
INSERT INTO Supplier (supplier_name, medicine_id) VALUES
('MedPlus Distributors',  1),
('PharmaCo Supplies',     2),
('HealthBridge Ltd',      3),
('GlobalMeds Pakistan',   4),
('CureMart Wholesale',    5),
('MedPlus Distributors',  6),
('PharmaCo Supplies',     7),
('HealthBridge Ltd',      8);

-- Insert Staff
INSERT INTO Staff (member_name, counter_number) VALUES
('Ahmed Raza',    1),
('Sara Khan',     2),
('Bilal Hassan',  3),
('Fatima Noor',   4);

-- Insert Customers
INSERT INTO Customer (customer_name, medicine_id, quantity, member_id) VALUES
('Ali Usman',       1, 2, 1),
('Zara Malik',      3, 1, 2),
('Hassan Tariq',    2, 3, 1),
('Nida Farooq',     5, 1, 3),
('Umar Shahid',     4, 2, 4),
('Ayesha Bano',     6, 5, 2),
('Kamran Iqbal',    7, 1, 3),
('Hina Baig',       8, 2, 4),
('Talal Abdullah',  1, 4, 1),
('Sana Mirza',      3, 2, 2);


-- ============================================================
--  SQL QUERIES (Expected Outputs from Proposal)
-- ============================================================

-- Q1: List all medicines currently in stock
SELECT medicine_id, medicine_name, stock, expiry_date
FROM Medicine
WHERE stock > 0
ORDER BY medicine_name;

-- Q2: List all suppliers and the medicines they supply
SELECT s.supplier_id, s.supplier_name, m.medicine_name
FROM Supplier s
JOIN Medicine m ON s.medicine_id = m.medicine_id
ORDER BY s.supplier_name;

-- Q3: List all medicines that have been sold (purchased by customers)
SELECT DISTINCT m.medicine_name
FROM Customer c
JOIN Medicine m ON c.medicine_id = m.medicine_id
ORDER BY m.medicine_name;

-- Q4: Show all sales/billing records with customer and medicine details
SELECT
    c.customer_id,
    c.customer_name,
    m.medicine_name,
    c.quantity,
    st.member_name  AS served_by,
    st.counter_number
FROM Customer c
JOIN Medicine m ON c.medicine_id = m.medicine_id
JOIN Staff   st ON c.member_id   = st.member_id
ORDER BY c.customer_id;

-- Q5: List medicines that are expiring soon (within the next 6 months)
SELECT medicine_id, medicine_name, stock, expiry_date
FROM Medicine
WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 6 MONTH)
ORDER BY expiry_date;

-- Q6: List medicines with low stock (less than 100 units)
SELECT medicine_id, medicine_name, stock
FROM Medicine
WHERE stock < 100
ORDER BY stock;

-- Q7: Total quantity sold per medicine
SELECT m.medicine_name, SUM(c.quantity) AS total_sold
FROM Customer c
JOIN Medicine m ON c.medicine_id = m.medicine_id
GROUP BY m.medicine_name
ORDER BY total_sold DESC;

-- Q8: Sales handled per staff member
SELECT st.member_name, st.counter_number, COUNT(c.customer_id) AS customers_served
FROM Staff st
LEFT JOIN Customer c ON st.member_id = c.member_id
GROUP BY st.member_id
ORDER BY customers_served DESC;

SELECT * FROM Medicine;
SELECT * FROM Supplier;
SELECT * FROM Staff;
SELECT * FROM Customer;
