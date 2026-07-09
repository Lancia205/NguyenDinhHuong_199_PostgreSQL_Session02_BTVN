CREATE DATABASE "LibraryDB";
create schema libra;
--tao bang Books
create table libra.Books(
book_id serial primary key,
title varchar(100) not null,
author varchar(50) not null,
published_year int,
price real
);

--them cot create_at
alter table libra.Books
add column create_at timestamp default current_timestamp;

--them du lieu cho bang
insert into libra.books (title, author, published_year, price)
values
('Doraemon', 'Fujiko F. Fujio', 1970, 50000),
('Conan', 'Gosho Aoyama', 1994, 65000),
('Harry Potter', 'J.K. Rowling', 1997, 120000);

--xem bang
select * from libra.Books;

--xoa bang Books
drop table libra.Books;