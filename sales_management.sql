create database "SalesDB";
create schema sales;

--tao bang customers
create table sales.customers(
customer_id serial primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(180) not null unique,
phone varchar(20)
);

--tao bang products
create table sales.products(
product_id serial primary key,
product_name varchar(100) not null,
price real not null,
stock_quantity int not null
);

--tao bang orders
create table sales.orders(
order_id serial primary key,
customer_id int,
order_date date not null,
foreign key (customer_id) references sales.customers(customer_id)
);

--tao bang orderitems
create table sales.orderitems(
order_item_id serial primary key,
order_id int,
product_id int,
quantity int not null check(quantity >= 1),
foreign key (order_id) references sales.orders(order_id),
foreign key (product_id) references sales.products(product_id)
);

--them du lieu customers
insert into sales.customers (first_name, last_name, email, phone)
values
('An', 'Nguyen', 'an@gmail.com', '0901234567'),
('Binh', 'Tran', 'binh@gmail.com', '0912345678'),
('Chi', 'Le', 'chi@gmail.com', null);

--them du lieu products
insert into sales.products (product_name, price, stock_quantity)
values
('Laptop Dell', 18000000, 10),
('Ban phim co', 1200000, 25),
('Chuot Logitech', 450000, 40);

--them du lieu orders
insert into sales.orders (customer_id, order_date)
values
(1, '2026-07-08'),
(2, '2026-07-08');

--them du lieu orderitems
insert into sales.orderitems (order_id, product_id, quantity)
values
(1, 1, 1),
(1, 3, 2),
(2, 2, 1);

--xem du lieu
select * from sales.customers;
select * from sales.products;
select * from sales.orders;
select * from sales.orderitems;