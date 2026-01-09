
CREATE DATABASE daddycorp;
USE daddycorp;

CREATE TABLE emp_info (
id INT PRIMARY KEY,
name VARCHAR(50),
salary INT NOT NULL
);

INSERT emp_info  (id,name,salary)
VALUES
(1,"adam",25000),
(2,"bob",30000),
(3,"casey",40000);


SELECT * FROM emp_info;


