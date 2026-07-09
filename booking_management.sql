create database HotelDB;
create schema hotel;

create table hotel.RoomTypes(
room_type_id serial primary key,
type_name varchar(50) NOT NULL UNIQUE,
price_per_night NUMERIC(10,2) CHECK (price_per_night > 0),
max_capacity int CHECK (max_capacity > 0)
);

create table hotel.Rooms (
    room_id SERIAL PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type_id INT NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Available', 'Occupied', 'Maintenance')),
    CONSTRAINT fk_room_type FOREIGN KEY (room_type_id) REFERENCES hotel.RoomTypes(room_type_id)
);

create table hotel.Customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL
);

create table hotel.Bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Pending', 'Confirmed', 'Cancelled')),
    CONSTRAINT chk_booking_date CHECK (check_out > check_in),
    CONSTRAINT fk_booking_customer FOREIGN KEY (customer_id) REFERENCES hotel.Customers(customer_id),
    CONSTRAINT fk_booking_room FOREIGN KEY (room_id) REFERENCES hotel.Rooms(room_id)
);

create table hotel.Payments(
payment_id serial primary key,
booking_id int, foreign key (booking_id) references hotel.Bookings(booking_id),
amount NUMERIC(10,2) CHECK (amount >= 0),
payment_date DATE NOT NULL,
method VARCHAR(20) CHECK (method IN ('Credit Card', 'Cash', 'Bank Transfer'))
);

-- RoomTypes
INSERT INTO hotel.RoomTypes(type_name, price_per_night, max_capacity)
VALUES
('Standard', 500000, 2),
('Deluxe', 800000, 3),
('Suite', 1500000, 5);

-- Rooms
INSERT INTO hotel.Rooms(room_number, room_type_id, status)
VALUES
('101', 1, 'Available'),
('102', 1, 'Occupied'),
('201', 2, 'Available'),
('301', 3, 'Maintenance');

-- Customers
INSERT INTO hotel.Customers(full_name, email, phone)
VALUES
('Nguyen Van A', 'a@gmail.com', '0901111111'),
('Tran Thi B', 'b@gmail.com', '0902222222');

-- Bookings
INSERT INTO hotel.Bookings(customer_id, room_id, check_in, check_out, status)
VALUES
(1, 1, '2026-07-15', '2026-07-18', 'Confirmed'),
(2, 3, '2026-07-20', '2026-07-22', 'Pending');

-- Payments
INSERT INTO hotel.Payments(booking_id, amount, payment_date, method)
VALUES
(1, 1500000, '2026-07-15', 'Credit Card');

SELECT * FROM hotel.RoomTypes;
SELECT * FROM hotel.Rooms;
SELECT * FROM hotel.Customers;
SELECT * FROM hotel.Bookings;
SELECT * FROM hotel.Payments;