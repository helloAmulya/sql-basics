



USE daddycorp;

select * from office;
select * from dept; 

-- ALTER, DROP
ALTER TABLE office
ADD COLUMN age INT NOT NULL DEFAULT 34;

-- ALTER TABLE office
-- CHANGE COLUMN age employee_age INT NOT NULL DEFAULT 34;


-- Modify
alter table office
modify column employee_age varchar(2);

-- RENAME
alter table office_new
rename to office;

-- Truncate (only deletes the data inside the data), 'DROP' deletes whole table
-- truncate table office;




select * from office;

