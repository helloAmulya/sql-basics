-- CREATE DATABASE IF NOT EXISTS test1; 

CREATE DATABASE IF NOT EXISTS company;
use Company;
CREATE TABLE employees (  
rollno INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL
);

-- the below syntax is for small data
INSERT INTO employees 
(rollno,name,age)
VALUES
(1,"AMULYA",22),
(2,"RATNA",23);

SELECT * FROM employees;
-- SHOW DATABASES; gives all databases
SHOW TABLES;

-- DROP TABLE employees;