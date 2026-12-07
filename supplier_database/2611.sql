use suppliertg;
SELECT P.part_name
FROM PART P
WHERE EXISTS (
    SELECT *
    FROM CATALOG C
    WHERE C.part_id = P.part_id
);
SELECT S.supplier_name
FROM SUPPLIER S
WHERE NOT EXISTS (
    SELECT *
    FROM PART P
    WHERE NOT EXISTS (
        SELECT *
        FROM CATALOG C
        WHERE C.supplier_id  = S.supplier_id 
        AND C.part_id  = P.part_id 
    )
);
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
);SELECT DISTINCT C1.supplier_id
FROM CATALOG C1
WHERE C1.cost > (
    SELECT AVG(C2.cost)
    FROM CATALOG C2
    WHERE C2.part_id = C1.part_id
);
SELECT P.part_name, S.supplier_name, C1.cost
FROM CATALOG C1
JOIN PART P ON C1.part_id = P.part_id
JOIN SUPPLIER S ON C1.supplier_id = S.supplier_id
WHERE C1.cost = (
    SELECT MAX(C2.cost)
    FROM CATALOG C2
    WHERE C2.part_id = C1.part_id
);

