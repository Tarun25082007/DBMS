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
(105, 'Bearing', 'Grey');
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
(2, 105, 110.00);
select * from SUPPLIER;
select * from PART;
select * from CATALOG;