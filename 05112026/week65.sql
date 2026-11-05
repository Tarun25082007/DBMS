SELECT E.empno, E.name AS employee_name, M.name AS manager_name
FROM employee E, employee M
WHERE E.managerno = M.empno
  AND E.deptno = M.deptno;