-- =====================================================================
-- DBMS Lab (MySQL) : Insurance Database
-- Date    : 01/10/2026 & 08/10/2026   Database: insurancetg
-- Student : G Tarun (1WN25CS079)
-- Run     : mysql -u root -p < week01-02_insurance.sql
-- Re-runnable: the database is dropped and recreated at the top.
-- =====================================================================

DROP DATABASE IF EXISTS insurancetg;

-- ---------------------------------------------------------------
-- Schema & Data Insertion (01/10/2026)
-- ---------------------------------------------------------------

-- Create database
CREATE DATABASE insurancetg;
USE insurancetg;

-- Create tables
CREATE TABLE person (
    driver_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    address VARCHAR(100) NOT NULL
);

CREATE TABLE car (
    reg_num VARCHAR(10) PRIMARY KEY,
    Model VARCHAR(30) NOT NULL,
    year INT NOT NULL
);

CREATE TABLE accident (
    report_num INT PRIMARY KEY,
    accident_data DATE NOT NULL,
    location VARCHAR(100) NOT NULL
);

CREATE TABLE owns (
    driver_id VARCHAR(10),
    reg_num VARCHAR(10),
    PRIMARY KEY (driver_id, reg_num),
    FOREIGN KEY (driver_id) REFERENCES person(driver_id),
    FOREIGN KEY (reg_num) REFERENCES car(reg_num)
);

CREATE TABLE participated (
    driver_id VARCHAR(10),
    reg_num VARCHAR(10),
    report_num INT,
    damage_amount INT NOT NULL,
    FOREIGN KEY (driver_id) REFERENCES person(driver_id),
    FOREIGN KEY (reg_num) REFERENCES car(reg_num),
    FOREIGN KEY (report_num) REFERENCES accident(report_num)
);

-- Structure of the tables
DESC person;
DESC car;
DESC accident;
DESC owns;
DESC participated;

-- Inserting values (01/10/2026)
INSERT INTO person VALUES
('abc23', 'tarun', 'gopalnagar'),
('abc67', 'akash', 'prakashnager'),
('tfg5', 'varun', 'hubli'),
('ffh23', 'arun', 'udupi'),
('hd2', 'rolex', 'chennai');

INSERT INTO car VALUES
('dod7', 'lambo', 2016),
('mad57', 'ferarri', 2014),
('aug24', 'tata', 2003),
('macd19', 'swift', 2017),
('13s', 'rollsroyce', 2010);

INSERT INTO owns VALUES
('abc23', 'dod7'),
('abc67', 'mad57'),
('tfg5', 'aug24'),
('ffh23', 'macd19'),
('hd2', '13s');

INSERT INTO accident VALUES
(1, '2026-12-01', 'basavgudi'),
(2, '2026-12-08', 'delhi'),
(3, '2027-01-06', 'darwad'),
(4, '2027-02-12', 'vishakapatnam'),
(5, '2027-03-25', 'haryana');

INSERT INTO participated VALUES
('abc23', 'dod7', 1, 10000),
('abc67', 'mad57', 2, 20000),
('tfg5', 'aug24', 3, 12000),
('ffh23', 'macd19', 4, 32000),
('hd2', '13s', 5, 420000);

SHOW TABLES;
SELECT * FROM person;
SELECT * FROM car;
SELECT * FROM owns;
SELECT * FROM accident;
SELECT * FROM participated;

-- ---------------------------------------------------------------
-- Queries (08/10/2026)
-- ---------------------------------------------------------------

-- Display accident date and location
SELECT accident_data, location FROM accident;

-- Updates & additional entry reflected in 08/10/2026 screenshots
SET SQL_SAFE_UPDATES = 0;
UPDATE car SET year = 2008 WHERE reg_num IN ('aug24', 'dod7');
UPDATE participated SET damage_amount = 25000 WHERE driver_id = 'abc23' AND report_num = 1;

INSERT INTO person VALUES ('gg123', 'gokul', 'bengaluru');
INSERT INTO car VALUES ('KA02CD12', 'tesla', 2008);
INSERT INTO owns VALUES ('gg123', 'KA02CD12');
INSERT INTO accident VALUES (12, '2027-04-01', 'bengaluru');
INSERT INTO participated VALUES ('gg123', 'KA02CD12', 12, 15000);

-- Update damage amount to 25000 for report_num = 12
UPDATE participated SET damage_amount = 25000 WHERE report_num = 12;
SELECT * FROM participated;

-- Add a new accident to the database
INSERT INTO accident VALUES (6, '2027-04-23', 'haldhi');
SELECT * FROM accident;

-- Display driver_id who participated in accidents with damage_amount >= 25000
SELECT driver_id FROM participated WHERE damage_amount > 25000 OR damage_amount = 25000;

-- Display car details ordered by year ascending
SELECT * FROM car ORDER BY year ASC;

-- List the entire participated relation in descending order of damage_amount
SELECT * FROM participated ORDER BY damage_amount DESC;

-- Display average damage amount
SELECT AVG(damage_amount) FROM participated;

-- Display maximum damage amount
SELECT MAX(damage_amount) FROM participated;

-- Find total number of people who owned cars involved in accidents in 2027
SELECT COUNT(DISTINCT o.driver_id) AS total_owners
FROM owns o
JOIN participated p ON o.reg_num = p.reg_num
JOIN accident a ON p.report_num = a.report_num
WHERE a.accident_data LIKE '2027%';
