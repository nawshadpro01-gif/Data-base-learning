-- CREATE DATABASE Marathon_12345678;
-- USE Marathon_12345678;
-- Q1
create table runners (
    student_id char(3),
    student_name varchar(50),
    email varchar(100),
    distance_covered decimal(4,1),
    time_taken_mins int);
-- describe runners;
-- Q2
insert into runners (student_id, student_name, email, distance_covered, time_taken_mins) values
(101, 'Mikasa Ackerman', 'mikasa.a@g.bracu.ac.bd', 5, 35),
(102, 'Edward Elric', 'e.elric@iub.ac.bd', 10, 59),
(103, 'Riza Hawkeye', 'riza.h@ewu.ac.bd', 5, 38),
(104, 'Bruce Wayne', 'b.wayne@g.bracu.ac.bd', 10, 63),
(105, 'Peter Parker', 'p.parker@iub.ac.bd', 5, 33),
(106, 'Alphonse Elric', 'a.elric@iub.ac.bd', 10, 55),
(107, 'Son Goku', 'son.goku@g.bracu.ac.bd', 5, 46),
(108, 'Gon Freecss', 'gon.f@g.bracu.ac.bd', 10, 68),
(109, 'Tanjiro Kamado', 'tanjiro.k@g.bracu.ac.bd', 5, 29),
(110, 'Roy Mustang', 'roy.m@ewu.ac.bd', 10, 83);

-- select * from runners;
-- Q3
select * from runners where distance_covered > 6;

-- Q4
select upper(student_name) as student_name from runners order by time_taken_mins desc;

-- Q5
alter table runners change column distance_covered total_distance decimal(3,1);
-- select * from runners;
-- Q6
alter table runners add column kmh decimal(3,1);
-- select * from runners;

-- Q7
update runners set kmh = (total_distance * 60) / time_taken_mins;
-- select * from runners;

-- Q8

-- select student_id, student_name, kmh, (total_distance / 10) * (time_taken_mins / 60) * 100 as points from runners;

-- Q9
-- select student_name from runners where total_distance = 10 and time_taken_mins between 40 and 60;

-- Q10
select student_name from runners where email like '%@g.bracu.ac.bd';

select * from runners;






































