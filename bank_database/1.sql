SELECT cusname
FROM depositor d 
JOIN account a ON d.accno = a.accno 
WHERE a.brname IN ( SELECT brname FROM branch WHERE city = 'Delhi' ) 
GROUP BY cusname
HAVING COUNT(DISTINCT a.brname) = ( SELECT COUNT(*)
 FROM branch 
WHERE city = 'Delhi' );
