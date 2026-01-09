

USE daddyCorp;


CREATE TABLE dept (
id INT PRIMARY KEY,
name VARCHAR(50)
);

CREATE TABLE office (
id INT PRIMARY KEY,
name VARCHAR(50),
salary INT,
dept_id INT,
foreign key (dept_id) references dept(id)

);

INSERT INTO office 
(id, name, salary)
VALUES
(1,"adam",25000 ),
(2,"bob",31000 ),
(3,"casey",29310 ),
(4,"donald",33200 );

-- DROP TABLE office;
-- DROP TABLE dept;
-- ALTER TABLE teacher DROP FOREIGN KEY teacher_ibfk_1;


SELECT * FROM office;