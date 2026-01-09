
USE daddycorp;

CREATE TABLE dept (
id INT PRIMARY KEY,
name VARCHAR(50)
);

CREATE TABLE teacher (
id INT PRIMARY KEY,
name VARCHAR(50),
dept_id INT,
FOREIGN KEY(dept_id) REFERENCES dept(id)
ON DElETE CASCADE -- these two are if there is any change to the parent table then update accordingly this table also
ON UPDATE CASCADE
);

CREATE TABLE student (
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);

INSERT INTO student
(rollno, name,marks,grade,city)
VALUES
(101,'anil',78,'C','Pune'),
(102,'bhumika',93,'A','Mumbai'),
(103,'chetan',85,'B','Mumbai'),
(104,'dhruv',96,'A','Delhi'),
(105,'emanuel',12,'E','Delhi'),
(106,'farah',82,'B','Delhi');



SELECT * FROM student WHERE marks > 80 AND city =  "Delhi";

-- SELECT DISTINCT city FROM student;
-- DISTINCT willl give only unique values (non repeating)


-- Having Clause
-- imp line : 'where' clause is for the row operations, 'having' clause is for the groups

SELECT city, count(rollno)
FROM student
GROUP BY city
HAVING max(marks) >90;


SELECT *  FROM student;

UPDATE student
SET grade = 'Z'    
WHERE grade = 'A' AND rollno > 0; -- included the roll no. for primary key issue (safe mode)
-- or we can turn off safe mode 
-- SET SQL_SAFE_UPDATES=0 => off,  SET SQL_SAFE_UPDATES=1 => on

SELECT * FROM student; 





