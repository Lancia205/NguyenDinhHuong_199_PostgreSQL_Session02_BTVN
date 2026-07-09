create database elearningdb;
create schema elearning;

create table elearning.students (
    student_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique
);

create table elearning.instructors (
    instructor_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique
);

create table elearning.courses (
    course_id serial primary key,
    course_name varchar(100) not null,
    instructor_id int,
    foreign key (instructor_id) references elearning.instructors(instructor_id)
);

create table elearning.enrollments (
    enrollment_id serial primary key,
    student_id int,
    course_id int,
    enroll_date date not null,
    foreign key (student_id) references elearning.students(student_id),
    foreign key (course_id) references elearning.courses(course_id)
);

create table elearning.assignments (
    assignment_id serial primary key,
    course_id int,
    title varchar(100) not null,
    due_date date not null,
    foreign key (course_id) references elearning.courses(course_id)
);

create table elearning.submissions (
    submission_id serial primary key,
    assignment_id int,
    student_id int,
    submission_date date not null,
    grade real check (grade >= 0 and grade <= 100),
    foreign key (assignment_id)
        references elearning.assignments(assignment_id),
    foreign key (student_id)
        references elearning.students(student_id)
);

insert into elearning.students (first_name, last_name, email)
values
('An', 'Nguyen', 'an@gmail.com'),
('Binh', 'Tran', 'binh@gmail.com'),
('Chi', 'Le', 'chi@gmail.com');

insert into elearning.instructors (first_name, last_name, email)
values
('Nam', 'Pham', 'nam@gmail.com'),
('Lan', 'Vo', 'lan@gmail.com');

insert into elearning.courses (course_name, instructor_id)
values
('Co so du lieu', 1),
('Lap trinh Python', 2),
('Web Development', 1);

insert into elearning.enrollments (student_id, course_id, enroll_date)
values
(1, 1, '2026-07-08'),
(1, 2, '2026-07-08'),
(2, 1, '2026-07-08'),
(3, 3, '2026-07-08');

insert into elearning.assignments (course_id, title, due_date)
values
(1, 'Thiet ke database', '2026-07-20'),
(2, 'Viet chuong trinh Python', '2026-07-25'),
(3, 'Tao website', '2026-07-30');

insert into elearning.submissions (assignment_id, student_id, submission_date, grade)
values
(1, 1, '2026-07-18', 90),
(2, 1, '2026-07-22', 85),
(1, 2, '2026-07-19', 75);

select * from elearning.students;
select * from elearning.instructors;
select * from elearning.courses;
select * from elearning.enrollments;
select * from elearning.assignments;
select * from elearning.submissions;

drop table elearning.submissions;
drop table elearning.assignments;
drop table elearning.enrollments;
drop table elearning.courses;
drop table elearning.instructors;
drop table elearning.students;


