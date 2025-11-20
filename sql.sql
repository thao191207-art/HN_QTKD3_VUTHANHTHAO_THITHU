CREATE DATABASE HN_QTKD3_VUTHANHTHAO_BTTH3;
USE HN_QTKD3_VUTHANHTHAO_BTTH3;
CREATE TABLE Room (
    room_id VARCHAR(10) PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night FLOAT NOT NULL,
    floor INT NOT NULL
);

CREATE TABLE Guest (
    guest_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    dob DATE
);

CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id VARCHAR(10),
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id),
    room_id VARCHAR(10),
    FOREIGN KEY (room_id) REFERENCES Room(room_id),
    check_in_date DATE,
    check_out_date DATE,
    booking_status ENUM('Confirmed', 'Cancelled', 'Completed')
);

CREATE TABLE Invoice (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_method ENUM('Credit Card', 'Cash', 'Bank Transfer') NOT NULL,
    total_amount FLOAT NOT NULL,
    payment_date DATE,
    payment_status ENUM('Paid', 'Unpaid', 'Refunded') NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

CREATE DATABASE HotelManagement;
USE HotelManagement;
CREATE TABLE Room (
    room_id VARCHAR(10) PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL CHECK (price_per_night >= 0),
    floor INT NOT NULL
);

CREATE TABLE Guest (
    guest_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    dob DATE,
    gender ENUM('Nam', 'Nữ', 'Khác')
);

CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id VARCHAR(10),
    room_id VARCHAR(10),
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    booking_status ENUM('Confirmed', 'Cancelled', 'Completed') NOT NULL,
    number_of_guests INT NOT NULL DEFAULT 1,
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);

CREATE TABLE Invoice (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_method ENUM('Credit Card', 'Cash', 'Bank Transfer') NOT NULL,
    total_amount FLOAT NOT NULL,
    payment_date DATE,
    payment_status ENUM('Paid', 'Unpaid', 'Refunded') NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

ALTER TABLE Guest
ADD COLUMN gender ENUM('Nam', 'Nữ', 'Khác');
ALTER TABLE Booking
ADD COLUMN number_of_guests INT NOT NULL DEFAULT 1;
ALTER TABLE Room
MODIFY COLUMN price_per_night DECIMAL(10, 2) NOT NULL CHECK (price_per_night >= 0);

INSERT INTO Guest (guest_id, full_name, email, phone_number, dob, gender)
VALUES
('G001', 'Nguyen Van A', 'a.nguyen@test.com', '0987654321', '1990-01-01', 'Nam'),
('G002', 'Tran Thi B', 'b.tran@test.com', '0987654322', '1992-05-05', 'Nữ'),
('G003', 'Le Van C', 'c.le@test.com', '0987654323', '1985-08-15', 'Nam'),
('G004', 'Pham Thi D', 'd.pham@test.com', '0987654324', '1995-12-20', 'Nữ'),
('G005', 'Hoang Van E', 'e.hoang@test.com', '0987654325', '2000-02-28', 'Nam');

INSERT INTO Room (room_id, room_number, room_type, price_per_night, floor)
VALUES
('R101', '101', 'Standard', 500.00, 1),
('R102', '102', 'Standard', 500.00, 1),
('R201', '201', 'Deluxe', 1000.00, 2),
('R202', '202', 'Deluxe', 1000.00, 2),
('R301', '301', 'Suite', 2000.00, 3);

INSERT INTO Booking (booking_id, guest_id, room_id, check_in_date, check_out_date, booking_status, number_of_guests)
VALUES
(1, 'G001', 'R101', '2025-06-01', '2025-06-03', 'Confirmed', 1),
(2, 'G002', 'R201', '2025-06-02', '2025-06-05', 'Cancelled', 2),
(3, 'G003', 'R301', '2025-06-04', '2025-06-06', 'Completed', 2),
(4, 'G004', 'R102', '2025-06-05', '2025-06-07', 'Confirmed', 1),
(5, 'G005', 'R202', '2025-06-01', '2025-06-02', 'Completed', 1),
(6, 'G001', 'R201', '2025-07-01', '2025-07-05', 'Confirmed', 2),
(7, 'G002', 'R101', '2025-07-02', '2025-07-03', 'Confirmed', 1),
(8, 'G003', 'R202', '2025-07-10', '2025-07-12', 'Cancelled', 2);

INSERT INTO Invoice (invoice_id, booking_id, payment_method, total_amount, payment_date, payment_status)
VALUES
(1, 1, 'Credit Card', 1000.00, '2025-06-01', 'Paid'),
(2, 2, 'Bank Transfer', 0.00, '2025-06-02', 'Refunded'),
(3, 3, 'Cash', 4000.00, '2025-06-06', 'Paid'),
(4, 4, 'Credit Card', 1000.00, '2025-05-05', 'Unpaid'),
(5, 5, 'Cash', 1000.00, '2025-06-02', 'Paid'),
(6, 6, 'Credit Card', 4000.00, '2025-07-01', 'Paid'),
(7, 8, 'Bank Transfer', 500.00, '2025-07-10', 'Unpaid');



    

