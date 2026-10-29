create database employeetg;
use employeetg;
create table department(deptno int primary key,deptname varchar(50) ,location varchar(50));
create table employee(empno int primary key,name varchar(50),managerno int,hiredate date Not NUll,salary decimal(10,2) Not NUll,deptno int not null ,foreign key (deptno) references department(deptno),foreign key (managerno) references employee(empno),check (salary>=0),check(managerno is  null or managerno <> empno));    