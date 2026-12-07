SELECT E.name AS second_top_manager, D.deptname
FROM employee E, employee TopM, department D
WHERE E.managerno = TopM.empno
  AND E.deptno = D.deptno
  AND TopM.managerno IS NULL;