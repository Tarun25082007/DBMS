INSERT INTO DEPARTMENT VALUES
(10, 'HR', 'Mumbai'),
(20, 'IT', 'Bengaluru'),
(30, 'Finance', 'Hyderabad'),
(40, 'Marketing', 'Mysuru'),
(50, 'Sales', 'Chennai'),
(60, 'Research', 'Bengaluru');
-- 1. Insert Employee Data (Ensure dates are wrapped in single quotes)
INSERT INTO employee VALUES
(101, 'Rahul', null, '2020-01-15', 60000, 10),
(102, 'Priya',101 , '2021-03-10', 50000, 20),
(103, 'Amit', 101, '2022-06-20', 45000, 30),
(104, 'Sneha', 102, '2023-02-12', 40000, 40),
(105, 'Karan', 102, '2022-07-05', 35000, 50),
(106, 'Neha', 103, '2024-01-10', 42000, 60);
INSERT INTO PROJECT VALUES
(201, 'Website Development', 'Mumbai'),
(202, 'Mobile Application', 'Bengaluru'),
(203, 'Database System', 'Hyderabad'),
(204, 'Marketing Portal', 'Mysuru'),
(205, 'Sales System', 'Chennai'),
(206, 'Research Project', 'Bengaluru');
INSERT INTO ASSIGNMENT VALUES
(101, 201, 'Project Manager'),
(102, 202, 'Developer'),
(103, 203, 'Database Analyst'),
(104, 204, 'Tester'),
(105, 205, 'Sales Executive'),
(106, 206, 'Research Analyst');
INSERT INTO INCENTIVE VALUES
(101, '2021-01-15', 5000),
(101, '2022-01-15', 4000),
(102, '2022-03-10', 3000),
(103, '2023-06-20', 2500),
(105, '2023-07-05', 2000),
(105, '2024-07-05', 1500);