SELECT brname 
FROM branch WHERE assets > ALL ( SELECT assets FROM branch WHERE city = 'Bangalore' );
