
SELECT DISTINCT cusname 
FROM customer c 
WHERE cusname 
IN ( SELECT d.cusname 
FROM depositor d
JOIN account a ON d.accno = a.accno 
JOIN loan l ON a.brname = l.brname  )
AND cusname 
NOT IN ( SELECT d.cusname FROM depositor d );