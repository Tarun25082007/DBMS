INSERT INTO PART VALUES (106, 'Gear', 'Red');

-- Make 'ABC Suppliers' (ID 1) supply ALL parts (101-106), AND be the sole supplier of 106
INSERT INTO CATALOG VALUES 
(1, 103, 58.00),
(1, 104, 89.00),
(1, 105, 115.00),
(1, 106, 150.00);