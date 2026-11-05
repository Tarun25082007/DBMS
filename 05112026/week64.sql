SELECT E.*
FROM employee E, incentive I
WHERE E.empno = I.empno
  AND I.incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
  AND I.amount = (
      SELECT MAX(amount)
      FROM incentive
      WHERE incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
        AND amount < (
            SELECT MAX(amount)
            FROM incentive
            WHERE incentivedate BETWEEN '2019-01-01' AND '2019-01-31'
        )
  );