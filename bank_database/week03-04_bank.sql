-- =====================================================================
-- DBMS Lab (MySQL) : Banking Enterprise Database
-- Date    : 15/10/2026   Database: banktg
-- Student : G Tarun (1WN25CS079)
-- Run     : mysql -u root -p < week03-04_bank.sql
-- Re-runnable: the database is dropped and recreated at the top.
-- =====================================================================

DROP DATABASE IF EXISTS banktg;

-- ---------------------------------------------------------------
-- Schema & Data Insertion (15/10/2026)
-- ---------------------------------------------------------------

-- Create database
CREATE DATABASE banktg;
USE banktg;

-- Create tables
CREATE TABLE branch (
    brname VARCHAR(50) PRIMARY KEY,
    city VARCHAR(20),
    assets INT
);

CREATE TABLE customer (
    cusname VARCHAR(50) PRIMARY KEY,
    street VARCHAR(20),
    city VARCHAR(20)
);

CREATE TABLE account (
    accno INT PRIMARY KEY,
    brname VARCHAR(50),
    balance INT,
    FOREIGN KEY (brname) REFERENCES branch(brname)
);

CREATE TABLE loan (
    loanno INT PRIMARY KEY,
    brname VARCHAR(50),
    loanamt INT,
    FOREIGN KEY (brname) REFERENCES branch(brname)
);

CREATE TABLE depositor (
    cusname VARCHAR(50),
    accno INT,
    PRIMARY KEY (cusname, accno),
    FOREIGN KEY (cusname) REFERENCES customer(cusname),
    FOREIGN KEY (accno) REFERENCES account(accno)
);

-- Structure of the tables
DESC branch;
DESC customer;
DESC account;
DESC loan;
DESC depositor;

-- Inserting values
INSERT INTO branch VALUES
('hesargatta', 'bangalore', 50000),
('city', 'delhi', 400000),
('north', 'bombay', 300000),
('east', 'belgaum', 250000),
('south', 'mangalore', 600000);

INSERT INTO customer VALUES
('anisha', 'mg road', 'bangalore'),
('chiranth', 'gandhinagar', 'bombay'),
('disha', 'j p nagar', 'delhi'),
('divya', 'station road', 'mangalore'),
('sneha', 'lalbagh road', 'belgaum');

INSERT INTO account VALUES
(101, 'hesargatta', 25000),
(102, 'city', 30000),
(103, 'north', 15000),
(104, 'east', 20000),
(105, 'south', 40000);

INSERT INTO loan VALUES
(201, 'hesargatta', 100000),
(202, 'city', 150000),
(203, 'north', 80000),
(204, 'east', 200000),
(205, 'south', 120000);

INSERT INTO depositor VALUES
('anisha', 101),
('disha', 102),
('chiranth', 103),
('sneha', 104),
('divya', 105);

SHOW TABLES;
SELECT * FROM branch;
SELECT * FROM customer;
SELECT * FROM account;
SELECT * FROM loan;
SELECT * FROM depositor;

-- ---------------------------------------------------------------
-- Queries (15/10/2026)
-- ---------------------------------------------------------------

-- Find all customers who have an account at all the branches located in Delhi.
SELECT cusname
FROM depositor d
JOIN account a ON d.accno = a.accno
WHERE a.brname IN (SELECT brname FROM branch WHERE city = 'Delhi')
GROUP BY cusname
HAVING COUNT(DISTINCT a.brname) = (SELECT COUNT(*) FROM branch WHERE city = 'Delhi');

-- Find all customers who have a loan at the bank but do not have an account.
SELECT DISTINCT cusname
FROM customer c
WHERE cusname IN (
    SELECT d.cusname
    FROM depositor d
    JOIN account a ON d.accno = a.accno
    JOIN loan l ON a.brname = l.brname
)
AND cusname NOT IN (SELECT d.cusname FROM depositor d);

-- Find all customers who have both an account and a loan at the Bangalore branch.
SELECT DISTINCT d.cusname
FROM depositor d
JOIN account a ON d.accno = a.accno
JOIN loan l ON a.brname = l.brname
WHERE a.brname IN (SELECT brname FROM branch WHERE city = 'Bangalore');

-- Find the names of all branches that have greater assets than all branches located in Bangalore.
SELECT brname
FROM branch
WHERE assets > ALL (SELECT assets FROM branch WHERE city = 'Bangalore');

-- Update the balance of all accounts by 5%.
SET SQL_SAFE_UPDATES = 0;
UPDATE account
SET balance = balance + (balance * 5 / 100);
SELECT * FROM account;

-- Delete all account tuples at every branch located in Bombay.
DELETE FROM depositor
WHERE accno IN (
    SELECT accno FROM account
    WHERE brname IN (SELECT brname FROM branch WHERE city = 'bombay')
);
DELETE FROM account
WHERE brname IN (SELECT brname FROM branch WHERE city = 'bombay');
SELECT * FROM account;
SELECT * FROM depositor;
