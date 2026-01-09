
-- primary key is the main unique identifier of a particular table (only one and not null)
-- any column which we reference with primary key of any other table is treated as a foreign key (can be multiple)

USE daddycorp; -- using a previous database 


CREATE TABLE IF NOT EXISTS temp1 (
-- we can also do this -> id INT PRIMARY KEY or the below 
id INT,
name VARCHAR(50),
salary INT DEFAULT 20000,
PRIMARY KEY (id)
-- PRIMARY KEY (id,name) -- to make combination of two foreign keys primary
);

-- TRUNCATE TABLE temp2; --  Deletes all rows instantly & Resets AUTO_INCREMENT counter.


INSERT INTO temp1 (id, name) VALUES -- it will add default salary value itself
(1,'custom1'),
(2,'custom2');


CREATE TABLE IF NOT EXISTS temp2 (
customer_id INT,
city VARCHAR(50),
age INT,

-- a constriant "CHECK" for condition and save that data only
-- or inline check => age INT CHECK (age>=18)
CONSTRAINT age_check CHECK (age >= 18 AND city = 'Delhi'), 
-- this means the people with age 18 and from delhi will be only saved

FOREIGN KEY (customer_id)  references temp1(id)
-- this means we are adding the primary key of another table to this table
);


INSERT INTO temp2 (customer_id, city, age) VALUES
(1,'Delhi',22),
(2,'Delhi',26),
(3,'Mumbai',18),
(4,'Delhi',17),
(5,'Delhi',22),
(6,'Delhi',33);



-- primary key is the main unique identifier of a particular table (only one and not null)
-- any column which we reference with primary key of any other table is treated as a foreign key (can be multiple)

USE daddycorp; -- using a previous database 


CREATE TABLE IF NOT EXISTS temp1 (
-- we can also do this -> id INT PRIMARY KEY or the below 
id INT,
name VARCHAR(50),
salary INT DEFAULT 20000,
PRIMARY KEY (id)
-- PRIMARY KEY (id,name) -- to make combination of two foreign keys primary
);

-- TRUNCATE TABLE temp1; -- Deletes all rows instantly & Resets AUTO_INCREMENT counter.


INSERT INTO temp1 (id, name) VALUES -- it will add default salary value itself
(1,'custom1'),
(2,'custom2');


-- SELECT * FROM temp1;



CREATE TABLE temp2 (
customer_id INT,
city VARCHAR(50),
age INT,
CHECK (age >= 18),

-- a constriant "CHECK saves only the data which satisfies the condition 
-- CONSTRAINT age_check CHECK (age >= 18 AND city = 'Delhi'), 

FOREIGN KEY (customer_id)  references temp1(id)
-- this means we are adding the primary key of another table to this table
);


INSERT INTO temp2 (customer_id, city, age) VALUES
(1,'Delhi',22),
(2,'Delhi',26),
(1,'Delhi',22),
(2,'Delhi',33);



SELECT * FROM temp1;
SELECT * FROM temp2;

-- this returns valid joins 
SELECT *
FROM temp1
JOIN temp2
ON temp1.id = temp2.customer_id;



-- has error rewrite