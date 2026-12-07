create table incentive (empno int ,incentivedate date,amount decimal(10,2) not null , primary key(empno,incentivedate),foreign key(empno) references employee(empno), check (amount>=0));
show tables;
