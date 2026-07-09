create database "UniversityDB"
create schema university;

--tao bang students
create table university.students(
student_id serial primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
birth_date date,
email varchar(180) not null unique
);

--tao bang courses
create table university.courses (
    course_id serial primary key,
    course_name varchar(100) not null,
    credits int
);

--tao bang enrollments
create table university.enrollments (
    enrollment_id serial primary key,
    student_id int,
    course_id int,
    enroll_date date,
    foreign key (student_id) references university.students(student_id),
    foreign key (course_id) references university.courses(course_id)
);

--them du lieu cho bang students
insert into university.students (first_name, last_name, birth_date, email)
values
('An', 'Nguyen', '2000-05-10', 'an@gmail.com'),
('Binh', 'Tran', '1999-08-15', 'binh@gmail.com'),
('Chi', 'Le', '2001-12-20', 'chi@gmail.com');

--them du lieu cho bang courses
insert into university.courses (course_name, credits)
values
('Co so du lieu', 3),
('Lap trinh Java', 4),
('Mang may tinh', 3);

--them du lieu cho bang enrollments
insert into university.enrollments (student_id, course_id, enroll_date)
values
(1, 1, '2026-07-08'),
(1, 2, '2026-07-08'),
(2, 3, '2026-07-08'),
(3, 1, '2026-07-08');

--xem du lieu
select * from university.students;
select * from university.courses;
select * from university.enrollments;

--xoa bang
drop table university.enrollments;
drop table university.courses;
drop table university.students;
