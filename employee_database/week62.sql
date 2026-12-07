SELECT M.name AS manager_name
FROM employee M
WHERE M.salary > (
    SELECT AVG(E.salary)
    FROM employee E
    WHERE E.managerno = M.empno
);