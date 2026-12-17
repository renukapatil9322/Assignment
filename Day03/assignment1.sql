create database mern_web_db;
use mern_web_db;

create table departments (
    department_id int primary key auto_increment,
    department_name varchar(50) unique not null,
    location varchar(50) not null
);
create table users (
    id int primary key auto_increment,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) unique not null,
    phone varchar(15) unique,
    city varchar(50) not null,
    role enum('ADMIN', 'STAFF') default 'STAFF',
    is_active boolean default true,
    department_id int,
    created_at timestamp default current_timestamp,
    foreign key (department_id) references departments(department_id)
);
insert into departments (department_id, department_name, location)
values
(1, 'IT', 'Pune'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Nashik'),
(4, 'Marketing', 'Nagpur'),
(5, 'Sales', 'Kolhapur');

insert into users
(first_name, last_name, email, phone, city, role, department_id)
values
('Rahul', 'Patil', 'rahul@example.com', '9000000001', 'Pune', 'ADMIN', 1),
('Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF', 2),
('Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF', 1),
('Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF', 3),
('Rohan', 'Shinde', 'rohan@example.com', '9000000005', 'Mumbai', 'ADMIN', 2),
('Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF', 1),
('Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'STAFF', 4),
('Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF', 5),
('Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF', 1),
('Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN', 2);

select * from departments;
select * from users;

select* from users u inner join departments d on u.department_id=d.department_id;

select first_name,last_name,email,phone from users;

select* from users where city='pune';

select *
from users
where role = 'STAFF'
and is_active = true
and city = 'Pune';

select* from users where city = 'nashik' or city='mumbai';
-- select *from users where city in ('nashik', 'mumbai');


select* from users order by first_name;

select* from users order by department_id desc limit 5;

select u.first_name,u.last_name,u.email ,d.department_name from users u inner join departments d on u.department_id=d.department_id where department_name='it';

select u.first_name,u.last_name,u.email ,d.department_name,d.location from users u inner join departments d on u.department_id=d.department_id where location='mumbai';
use mern_web_db;
select u.first_name,u.last_name,u.email,u.role,d.department_name from users u inner join departments d on u.department_id=d.department_id where role='admin';

select u.first_name,u.last_name,u.city,d.department_name from users u inner join departments d on u.department_id=d.department_id where city='pune';