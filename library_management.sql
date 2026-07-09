create database library_management;
create schema library;

CREATE TABLE library.Members(
member_id SERIAL PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone VARCHAR(15) NOT NULL,
birth_date DATE,
address TEXT,
status VARCHAR(10) NOT NULL CHECK(status IN ('active','inactive')),
join_date DATE NOT NULL
);

CREATE TABLE library.Categories(
category_id SERIAL PRIMARY KEY,
category_name VARCHAR(100) UNIQUE NOT NULL,
description TEXT
);

CREATE TABLE library.Authors(
author_id SERIAL PRIMARY KEY,
author_name VARCHAR(100) NOT NULL,
biography TEXT
);

CREATE TABLE library.Books(
book_id SERIAL PRIMARY KEY,
isbn VARCHAR(20) UNIQUE NOT NULL,
title VARCHAR(200) NOT NULL,
publish_year INTEGER,
publisher VARCHAR(100),
total_copies INTEGER NOT NULL CHECK(total_copies >= 0),
available_copies INTEGER NOT NULL CHECK(available_copies >= 0),
category_id INTEGER NOT NULL,
FOREIGN KEY(category_id) REFERENCES library.Categories(category_id)
);

CREATE TABLE library.Book_Authors(
book_id INTEGER,
author_id INTEGER,
PRIMARY KEY(book_id, author_id),
FOREIGN KEY(book_id) REFERENCES library.Books(book_id),
FOREIGN KEY(author_id) REFERENCES library.Authors(author_id)
);

CREATE TABLE library.Borrow_Receipts(
receipt_id SERIAL PRIMARY KEY,
member_id INTEGER NOT NULL,
borrow_date DATE NOT NULL,
due_date DATE NOT NULL,
return_date DATE,
FOREIGN KEY(member_id) REFERENCES library.Members(member_id),
CHECK(due_date >= borrow_date)
);

CREATE TABLE library.Borrow_Details(
receipt_id INTEGER,
book_id INTEGER,
quantity INTEGER NOT NULL CHECK(quantity > 0),
PRIMARY KEY(receipt_id, book_id),
FOREIGN KEY(receipt_id) REFERENCES library.Borrow_Receipts(receipt_id),
FOREIGN KEY(book_id) REFERENCES library.Books(book_id)
);

INSERT INTO library.Categories(category_name,description)
VALUES
('Programming','Programming books'),
('Database','Database books'),
('Novel','Novel books');

INSERT INTO library.Authors(author_name,biography)
VALUES
('Robert C. Martin','Clean Code Author'),
('Martin Fowler','Software Engineer'),
('J.K. Rowling','Harry Potter');

INSERT INTO library.Members
(full_name,email,phone,birth_date,address,status,join_date)
VALUES
('Nguyen Van A','a@gmail.com','0901111111','2000-01-01','Ha Noi','active','2025-01-01'),
('Tran Thi B','b@gmail.com','0902222222','1999-05-10','Da Nang','active','2025-02-01');

INSERT INTO library.Books
(isbn,title,publish_year,publisher,total_copies,available_copies,category_id)
VALUES
('9780132350884','Clean Code',2008,'Prentice Hall',10,8,1),
('9780321127426','Patterns of Enterprise Application Architecture',2002,'Addison Wesley',5,5,1),
('9780747532743','Harry Potter',1997,'Bloomsbury',20,18,3);

INSERT INTO library.Book_Authors
VALUES
(1,1),
(2,2),
(3,3);

INSERT INTO library.Borrow_Receipts
(member_id,borrow_date,due_date,return_date)
VALUES
(1,'2025-07-01','2025-07-10',NULL);

INSERT INTO library.Borrow_Details
(receipt_id,book_id,quantity)
VALUES
(1,1,1),
(1,3,1);