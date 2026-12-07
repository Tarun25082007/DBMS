SELECT empno
FROM employee
WHERE empno NOT IN (
    SELECT DISTINCT empno 
    FROM incentive
);