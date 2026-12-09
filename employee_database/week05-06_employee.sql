-- =====================================================================
-- DBMS Lab (MySQL) : Employee Database
-- Date    : 29/10/2026 & 05/11/2026   Database: employeetg
-- Student : G Tarun (1WN25CS079)
-- Run     : mysql -u root -p < week05-06_employee.sql
-- Re-runnable: the database is dropped and recreated at the top.
-- =====================================================================

DROP DATABASE IF EXISTS employeetg;

-- ---------------------------------------------------------------
-- Schema & Data Insertion (29/10/2026)
-- ---------------------------------------------------------------

-- Create database
CREATE DATABASE employeetg;
USE employeetg;

-- Create tables
CREATE TABLE department (
    deptno INT PRIMARY KEY,
    deptname VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employee (
    empno INT PRIMARY KEY,
    name VARCHAR(50),
    managerno INT,
    hiredate DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    deptno INT NOT NULL,
    FOREIGN KEY (deptno) REFERENCES department(deptno),
    FOREIGN KEY (managerno) REFERENCES employee(empno),
    CHECK (salary >= 0),
    CHECK (managerno IS NULL OR managerno <> empno)
);

CREATE TABLE project (
    projno INT PRIMARY KEY,
    projname VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE assignment (
    empno INT,
    projno INT,
    jobrole VARCHAR(50),
    PRIMARY KEY (empno, projno),
    FOREIGN KEY (empno) REFERENCES employee(empno),
    FOREIGN KEY (projno) REFERENCES project(projno)
);

CREATE TABLE incentive (
    empno INT,
    incentivedate DATE,
    amount DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (empno, incentivedate),
    FOREIGN KEY (empno) REFERENCES employee(empno),
    CHECK (amount >= 0)
);

-- Structure of the tables
DESC department;
DESC employee;
DESC project;
DESC assignment;
DESC incentive;

-- Inserting values
INSERT INTO department VALUES
(10, 'HR', 'Mumbai'),
(20, 'IT', 'Bengaluru'),
(30, 'Finance', 'Hyderabad'),
(40, 'Marketing', 'Mysuru'),
(50, 'Sales', 'Chennai'),
(60, 'Research', 'Bengaluru');

INSERT INTO employee VALUES
(101, 'Rahul', NULL, '2020-01-15', 60000, 10),
(102, 'Priya', 101, '2021-03-10', 50000, 20),
(103, 'Amit', 101, '2022-06-20', 45000, 30),
(104, 'Sneha', 102, '2023-02-12', 40000, 40),
(105, 'Karan', 102, '2022-07-05', 35000, 50),
(106, 'Neha', 103, '2024-01-10', 42000, 60);

INSERT INTO project VALUES
(201, 'Website Development', 'Mumbai'),
(202, 'Mobile Application', 'Bengaluru'),
(203, 'Database System', 'Hyderabad'),
(204, 'Marketing Portal', 'Mysuru'),
(205, 'Sales System', 'Chennai'),
(206, 'Research Project', 'Bengaluru');

INSERT INTO assignment VALUES
(101, 201, 'Project Manager'),
(102, 202, 'Developer'),
(103, 203, 'Database Analyst'),
(104, 204, 'Tester'),
(105, 205, 'Sales Executive'),
(106, 206, 'Research Analyst');

INSERT INTO incentive VALUES
(101, '2021-01-15', 5000),
(101, '2022-01-15', 4000),
(102, '2022-03-10', 3000),
(103, '2023-06-20', 2500),
(105, '2023-07-05', 2000),
(105, '2024-07-05', 1500);

SHOW TABLES;
SELECT * FROM department;
SELECT * FROM employee;
SELECT * FROM project;
SELECT * FROM assignment;
SELECT * FROM incentive;

-- Queries (29/10/2026)

-- Retrieve employee numbers of all employees working on projects in Bengaluru, Hyderabad, or Mysuru.
SELECT DISTINCT A.empno
FROM assignment A
JOIN project P ON A.projno = P.projno
WHERE P.location IN ('Bengaluru', 'Hyderabad', 'Mysuru');

-- Get employee IDs of employees who did not receive any incentives.
SELECT empno
FROM employee
WHERE empno NOT IN (
    SELECT DISTINCT empno
    FROM incentive
);

-- Find employee number, name, dept, jobrole, dept_location, and project_location where dept location = project location.
SELECT
    E.empno,
    E.name,
    D.deptname AS dept,
    A.jobrole,
    D.location AS dept_location,
    P.location AS project_location
FROM employee E, department D, assignment A, project P
WHERE E.deptno = D.deptno
  AND E.empno = A.empno
  AND A.projno = P.projno
  AND D.location = P.location;

-- ---------------------------------------------------------------
-- Queries (05/11/2026)
-- ---------------------------------------------------------------

-- List the names of the managers with the maximum number of employees.
SELECT name AS manager_name
FROM employee
WHERE empno IN (
    SELECT managerno
    FROM employee
    WHERE managerno IS NOT NULL
    GROUP BY managerno
    HAVING COUNT(*) >= ALL (
        SELECT COUNT(*)
        FROM employee
        WHERE managerno IS NOT NULL
        GROUP BY managerno
    )
);

-- Display the names of the managers whose salary is more than the average salary of their employees.
SELECT M.name AS manager_name
FROM employee M
WHERE M.salary > (
    SELECT AVG(E.salary)
    FROM employee E
    WHERE E.managerno = M.empno
);

-- Find the names of the second top level managers of each department.
SELECT E.name AS second_top_manager, D.deptname
FROM employee E, employee TopM, department D
WHERE E.managerno = TopM.empno
  AND E.deptno = D.deptno
  AND TopM.managerno IS NULL;

-- Find the details of the employee who got the second maximum incentive in January 2019.
SELECT E.*
FROM employee E, incentive I
WHERE E.empno = I.empno
  AND I.incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
  AND I.amount = (
      SELECT MAX(amount)
      FROM incentive
      WHERE incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
        AND amount < (
            SELECT MAX(amount)
            FROM incentive
            WHERE incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
        )
  );

-- Display the employees who are working in the same department as their manager.
SELECT E.empno, E.name AS employee_name, M.name AS manager_name
FROM employee E, employee M
WHERE E.managerno = M.empno
  AND E.deptno = M.deptno;
