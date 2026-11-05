SELECT DISTINCT A.empno
FROM assignment A
JOIN project P ON A.projno = P.projno
WHERE P.location IN ('Bengaluru', 'Hyderabad', 'Mysuru');