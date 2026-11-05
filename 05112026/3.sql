SELECT 
    E.empno, 
    E.name, 
    D.deptname AS dept, 
    A.jobrole, 
    D.location AS dept_location, 
    P.location AS project_location
FROM employee E, department D, assignment A, project P
WHERE E.deptno = D.deptno
  AND E.empno = A.empno
  AND A.projno = P.projno
  AND D.location = P.location;