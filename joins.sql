
-- JOINS, can be done on basis of related columns, and foreign keys

-- 2 types, inner and outer

-- inner join : to get common data
-- left join and right join is based on some data not available in particular table rest is joined
-- full join : all data combined


create Database college;
use college;

create table student (
id int primary key,
name varchar(50)
);

insert into student(id,name)
values
(101,"adam"),
(102,"bob"),
(103,"casey");


create table course (
id int primary key,
course varchar(50)
);

insert into course (id, course)
values
(102,"english"),
(105,"math"),
(103,"science"),
(107,"computer scrience");

-- select *  from student;
-- select *  from course;


select * 
from student 
inner join course
on student.id = course.id;


select * 
from student as s
left join course as c
on s.id = c.id;

select * 
from student as s
right join course as c
on s.id = c.id;

-- full join in mysql

select * 
from student as s
left join course as c
on s.id = c.id
union
select * 
from student as s
right join course as c
on s.id = c.id;


create table clgstu (
id int primary key,
name varchar (50),
marks int
);

insert into clgstu (id,name, marks)
values 
('101',"anil",78),
('102',"bhumika",93),
('103',"chetan",85),
('104',"dhruv",96),
('105',"emanuel",92),
('106',"farah",82);

select * from clgstu;
select avg(marks)
from clgstu; -- to get the avg marks

select name
from clgstu
where marks > 87.6667;

select name,marks
from clgstu
where marks > (select avg(marks)from clgstu);



