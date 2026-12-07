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