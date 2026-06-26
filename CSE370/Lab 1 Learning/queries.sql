create table Lab_grades(
  std_id char(4),
  name varchar(30),
  major char(3),
  section char(1),
  days_present int,
  project_marks double,
  cgpa decimal(3,2),
  submission_date date
);

-- show tables;
-- describe Lab_grades;
insert into Lab_grades values ('0001', 'abir', 'cs','1', 10, 18.5, 3.91, '2018-09-15' );
-- select * from Lab_grades;
INSERT INTO Lab_Grades values
('s002', 'Nafis', 'CSE', '1', 12, 20, 3.86, '2018-08-15'),
('s003', 'Tasneem', 'CS', '1', 8, 18, 3.57, '2018-09-18'),
('s004', 'Nahid', 'ECE', '2', 7, 16.5, 3.25, '2018-08-20'),
('s005', 'Arafat', 'CS', '2', 11, 20, 4, '2018-09-13'),
('s006', 'Tasneem', 'CSE', '1', 12, 17.5, 3.7, '2018-08-15'),
('s007', 'Muhtadi', 'ECE', '1', 10, 19, 3.67, '2018-09-16'),
('S008', 'Farhana', 'CSE', '2', 6, 15, 2.67, '2018-08-16'),
('s009', 'Naima', 'CSE', '2', 12, 20, 3.7, '2018-08-14');

-- select * from Lab_grades;


alter table Lab_grades add project_title char(10);
-- describe Lab_grades;
-- select * from Lab_grades ;
alter table Lab_grades add project_titlenew1 char(10);
-- select * from Lab_grades;
alter table Lab_Grades drop project_titlenew1;
-- select *from Lab_Grades;
-- -- describe Lab_Grades;
-- select * from Lab_Grades; 
alter table Lab_Grades modify column project_title varchar(50);
-- describe Lab_Grades;
alter  table Lab_Grades change submission_date sub_date date;
-- describe Lab_Grades;

update Lab_Grades set major = "CSE" where std_id = "s005";
delete from Lab_Grades where name = "Naima";
-- select * from Lab_Grades;
-- select std_id, name, cgpa from Lab_Grades;
-- select name, std_id, days_present*5/15 as attendence_marks from Lab_Grades;
-- select upper(name), lower(name) from Lab_Grades;
-- select distinct major from Lab_Grades;
-- select * from Lab_Grades order by name desc;
-- select * from Lab_Grades where project_marks between 18 and 20;
-- select * from Lab_Grades where project_marks >= 18 and project_marks<= 20;
-- select * from Lab_Grades where major in ('CSE', 'CS');
-- select * from Lab_Grades where name like '%A';
-- select * from Lab_Grades where name like 'A%a%';
-- select * from Lab_Grades where name like 'A___';
select * from Lab_Grades where sub_date like '2018-08-__';










