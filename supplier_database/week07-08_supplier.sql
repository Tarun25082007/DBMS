-- =====================================================================
-- DBMS Lab (MySQL) : Supplier Database
-- Date    : 12/11/2026 & 26/11/2026   Database: suppliertg
-- Student : G Tarun (1WN25CS079)
-- Run     : mysql -u root -p < week07-08_supplier.sql
-- Re-runnable: the database is dropped and recreated at the top.
-- =====================================================================

DROP DATABASE IF EXISTS suppliertg;

-- ---------------------------------------------------------------
-- Schema & Data Insertion (12/11/2026)
-- ---------------------------------------------------------------

-- Create database
CREATE DATABASE suppliertg;
USE suppliertg;

-- Create tables
CREATE TABLE SUPPLIER (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE PART (
    part_id INT PRIMARY KEY,
    part_name VARCHAR(100) NOT NULL,
    color VARCHAR(30)
);

CREATE TABLE CATALOG (
    supplier_id INT,
    part_id INT,
    cost DECIMAL(10, 2) NOT NULL CHECK (cost >= 0),
    PRIMARY KEY (supplier_id, part_id),
    FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id) ON DELETE RESTRICT,
    FOREIGN KEY (part_id) REFERENCES PART(part_id) ON DELETE RESTRICT
);

-- Structure of the tables
DESC SUPPLIER;
DESC PART;
DESC CATALOG;

-- Inserting values
INSERT INTO SUPPLIER VALUES
(1, 'ABC Suppliers', 'Bengaluru'),
(2, 'XYZ Traders', 'Mysuru'),
(3, 'Global Supplies', 'Hyderabad'),
(4, 'Tech Components', 'Chennai'),
(5, 'Prime Suppliers', 'Bengaluru');

INSERT INTO PART VALUES
(101, 'Screw', 'Silver'),
(102, 'Bolt', 'Black'),
(103, 'Nut', 'Silver'),
(104, 'Washer', 'White'),
(105, 'Bearing', 'Grey'),
(106, 'Gear', 'Red');

INSERT INTO CATALOG VALUES
(1, 101, 50.00),
(1, 102, 80.00),
(2, 101, 45.00),
(2, 103, 60.00),
(3, 102, 75.00),
(3, 104, 90.00),
(4, 105, 120.00),
(5, 103, 55.00),
(5, 104, 85.00),
(2, 105, 110.00),
(1, 103, 58.00),
(1, 104, 89.00),
(1, 105, 115.00),
(1, 106, 150.00);

SELECT * FROM SUPPLIER;
SELECT * FROM PART;
SELECT * FROM CATALOG;

-- Queries (26/11/2026)

-- Find the part names for which there is some supplier.
SELECT P.part_name
FROM PART P
WHERE EXISTS (
    SELECT *
    FROM CATALOG C
    WHERE C.part_id = P.part_id
);

-- Find the supplier names who supply every part.
SELECT S.supplier_name
FROM SUPPLIER S
WHERE NOT EXISTS (
    SELECT *
    FROM PART P
    WHERE NOT EXISTS (
        SELECT *
        FROM CATALOG C
        WHERE C.supplier_id = S.supplier_id
          AND C.part_id = P.part_id
    )
);

-- Find the supplier names who supply every red part.
SELECT S.supplier_name
FROM SUPPLIER S
WHERE NOT EXISTS (
    SELECT *
    FROM PART P
    WHERE P.color = 'Red'
      AND NOT EXISTS (
          SELECT *
          FROM CATALOG C
          WHERE C.supplier_id = S.supplier_id
            AND C.part_id = P.part_id
      )
);

-- Find the part names supplied by ABC Suppliers and by no one else.
SELECT P.part_name
FROM PART P
WHERE EXISTS (
    SELECT *
    FROM CATALOG C
    JOIN SUPPLIER S ON C.supplier_id = S.supplier_id
    WHERE C.part_id = P.part_id
      AND S.supplier_name = 'ABC Suppliers'
)
AND NOT EXISTS (
    SELECT *
    FROM CATALOG C
    JOIN SUPPLIER S ON C.supplier_id = S.supplier_id
    WHERE C.part_id = P.part_id
      AND S.supplier_name <> 'ABC Suppliers'
);

-- Find the supplier_ids of suppliers who charge more for some part than the average cost of that part.
SELECT DISTINCT C1.supplier_id
FROM CATALOG C1
WHERE C1.cost > (
    SELECT AVG(C2.cost)
    FROM CATALOG C2
    WHERE C2.part_id = C1.part_id
);

-- For each part, find the supplier who charges the most for that part.
SELECT P.part_name, S.supplier_name, C1.cost
FROM CATALOG C1
JOIN PART P ON C1.part_id = P.part_id
JOIN SUPPLIER S ON C1.supplier_id = S.supplier_id
WHERE C1.cost = (
    SELECT MAX(C2.cost)
    FROM CATALOG C2
    WHERE C2.part_id = C1.part_id
);

-- ---------------------------------------------------------------
-- Additional Queries, View & Triggers
-- ---------------------------------------------------------------

-- Find the most expensive part(s) overall, with the supplier who supplies it.
SELECT P.part_id, P.part_name, S.supplier_name, C.cost
FROM PART P
JOIN CATALOG C ON P.part_id = C.part_id
JOIN SUPPLIER S ON C.supplier_id = S.supplier_id
WHERE C.cost = (SELECT MAX(cost) FROM CATALOG);

-- Find the suppliers who do not supply any red part.
SELECT S.supplier_id, S.supplier_name
FROM SUPPLIER S
WHERE NOT EXISTS (
    SELECT *
    FROM CATALOG C
    JOIN PART P ON C.part_id = P.part_id
    WHERE C.supplier_id = S.supplier_id AND P.color = 'Red'
);

-- Find the total value of the parts supplied by each supplier.
SELECT S.supplier_id, S.supplier_name, IFNULL(SUM(C.cost), 0) AS total_value
FROM SUPPLIER S
LEFT JOIN CATALOG C ON S.supplier_id = C.supplier_id
GROUP BY S.supplier_id, S.supplier_name
ORDER BY S.supplier_id;

-- Find the suppliers who supply at least two different parts costing less than 60.
SELECT S.supplier_id, S.supplier_name
FROM SUPPLIER S
JOIN CATALOG C ON S.supplier_id = C.supplier_id
WHERE C.cost < 60
GROUP BY S.supplier_id, S.supplier_name
HAVING COUNT(DISTINCT C.part_id) >= 2;

-- For each part, list the supplier(s) who charge the least for it.
SELECT P.part_id, P.part_name, S.supplier_name, C.cost
FROM PART P
JOIN CATALOG C ON P.part_id = C.part_id
JOIN SUPPLIER S ON C.supplier_id = S.supplier_id
WHERE C.cost = (SELECT MIN(C2.cost) FROM CATALOG C2 WHERE C2.part_id = P.part_id)
ORDER BY P.part_id, S.supplier_name;

-- Create a view that shows the most expensive supplier for each part.
CREATE OR REPLACE VIEW EXPENSIVE_SUPPLIER AS
SELECT P.part_id, P.part_name, S.supplier_name, C.cost
FROM PART P
JOIN CATALOG C ON P.part_id = C.part_id
JOIN SUPPLIER S ON C.supplier_id = S.supplier_id
WHERE C.cost = (SELECT MAX(C2.cost) FROM CATALOG C2 WHERE C2.part_id = P.part_id);
SELECT * FROM EXPENSIVE_SUPPLIER;

-- Create a trigger that prevents a catalog entry from having a cost below 1.
DELIMITER //
CREATE TRIGGER CHECK_COST
BEFORE INSERT ON CATALOG
FOR EACH ROW
BEGIN
    IF NEW.cost < 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cost cannot be below 1';
    END IF;
END //
DELIMITER ;

-- Create a trigger that sets the cost to 1 when no cost is given for a catalog entry.
DELIMITER //
CREATE TRIGGER DEFAULT_COST
BEFORE INSERT ON CATALOG
FOR EACH ROW
BEGIN
    IF NEW.cost IS NULL THEN
        SET NEW.cost = 1;
    END IF;
END //
DELIMITER ;
INSERT INTO CATALOG (supplier_id, part_id) VALUES (3, 105);
SELECT * FROM CATALOG;
