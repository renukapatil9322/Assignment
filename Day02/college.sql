create database College;

create table student(
name varchar(20),
rollno varchar(20),
email varchar(20));

create table faculty(
name varchar(20),
id varchar(20),
email varchar(20));

create table department(
name varchar(20),
id varchar(20),
course varchar(20));

create table course(
name varchar(20),
id varchar(20),
grade char);

insert into student values(
("Renu","1","patil@gmail.com"),
('Sneha', '3', 'sneha@gmail.com'),
('Amit', '4', 'amit@gmail.com'));

insert into faculty values
('anu', '1', 'patil@gmail.com'),
('neha', '3', 'sneha@gmail.com'),
('smit', '4', 'smit@gmail.com');

insert into department values
 ('Renu', 1, 'Computer Science'),
 ('Sneha', 3, 'Mechanical'),
 ('Amit', 4, 'Civil');

insert into course values 
('Renu', '1', 'A'),
 ('Sneha', '2', 'B'),
 ('Amit', '3', 'A');

select* from student;
select* from faculty;
select* from department;
select* from course;

alter table faculty
drop column email;

select* from faculty;

set sql_safe_updates = 0;

delete from faculty
where id = '1';

set sql_safe_updates = 1;

set sql_safe_updates = 0;

delete from faculty;
set sql_safe_updates = 1;

select* from faculty;

update student 
set rollno='2'
where rollno='1';

select * from student;

alter table student
rename column rollno to id;

select * from student;

truncate table student;

delete from student;
select * from student;

select* from department
natural join course;

select* from department
cross join course;

select* from faculty;

select* from department d
inner join course c on d.id=c.id
inner join student s on s.name=c.name;

select* from student;
insert into student values
("Renu","1","patil@gmail.com"),
('Sneha', '3', 'sneha@gmail.com'),
('Amit', '4', 'amit@gmail.com');