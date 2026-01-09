
USE daddycorp;

 SELECT  *  FROM student
-- WHERE marks+10> 92 AND city = "Delhi"; -- 'AND' both condition should satisfy
-- WHERE marks+10> 92 OR city = "Delhi";  -- 'OR' any one of condition should satisfy
-- WHERE marks BETWEEN 80 AND 90; -- checks in a range between
-- WHERE city IN ("Delhi","Mumbai"); -- if the value matches the provided (any of them)

-- WHERE city NOT IN ("Delhi","Mumbai"); -- if the value which do not match the provided 



-- Limit clause : limits to get required number of data
-- SELECT * FROM student LIMIT 3; -- returns only 3 values
 

ORDER By city ASC; -- iget values in ascending or descending order

-- Functions
SELECT max(marks) FROM Student;  -- get max value
SELECT min(marks) FROM Student;  -- get min value
SELECT sum(marks) FROM Student;  -- get sum value
SELECT avg(marks) FROM Student;  -- get average value
SELECT count(name) FROM student; -- count the number

-- Group  BY Clause, for similar values (summary)

SELECT city, avg(marks)
FROM student
GROUP BY city;

-- practice question: find avg marks in each city in asc order
SELECT city, avg(marks)
FROM student
GROUP BY city
ORDER BY city ASC;






 