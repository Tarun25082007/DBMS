
SELECT DISTINCT d.cusname 
FROM depositor d 
JOIN account a ON d.accno = a.accno 
JOIN loan l ON a.brname = l.brname 
WHERE a.brname 
IN ( SELECT brname FROM branch WHERE city = 'Bangalore' );

