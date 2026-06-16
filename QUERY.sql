CREATE DATABASE football_booking_db;




-- User table
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20) NULL
);

DROP TABLE IF EXISTS Users CASCADE;

-- Matches table
CREATE TABLE Matches (
    match_id INT PRIMARY KEY,
    fixture VARCHAR(150) NOT NULL,
    tournament_category VARCHAR(100) NOT NULL,
    base_ticket_price INT NOT NULL,
    match_status VARCHAR(50) NOT NULL
);

DROP TABLE IF EXISTS Matches CASCADE;

--Bookings table
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    match_id INT,
    seat_number VARCHAR(10) NULL,
    payment_status VARCHAR(50) NULL,
    total_cost INT NOT NULL,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);

DROP TABLE IF EXISTS Bookings CASCADE;

-- Insert data into users table
INSERT INTO Users (user_id, full_name, email, role, phone_number) VALUES 
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801711111111'),
(2, 'Asif Haque', 'asif@mail.com', 'Football Fan', '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager', '+8801733333333'),
(4, 'Jannat Ara', 'jannat@mail.com', 'Football Fan', NULL);




-- Insert data matches table
INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES 
(101, 'Real Madrid vs Barcelona', 'Champions League', 150, 'Available'),
(102, 'Man City vs Liverpool', 'Premier League', 120, 'Selling Fast'),
(103, 'Bayern Munich vs PSG', 'Champions League', 130, 'Available'),
(104, 'AC Milan vs Inter Milan', 'Serie A', 90, 'Sold Out'),
(105, 'Juventus vs Roma', 'Serie A', 80, 'Available');



-- Insert data booking table
INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES 
(501, 1, 101, 'A-12', 'Confirmed', 150),
(502, 1, 102, 'B-04', 'Confirmed', 120),
(503, 2, 101, 'A-13', 'Confirmed', 150),
(504, 2, 101, NULL, NULL, 150),
(505, 3, 102, 'C-20', 'Pending', 120);


-- 7 Queries

-- Query 1: Retrieve all upcoming football matches belonging to 'Champions League' where status is 'Available'
SELECT match_id, fixture, base_ticket_price 
FROM Matches 
WHERE tournament_category = 'Champions League' 
  AND match_status = 'Available';


-- Query 2: Search for users whose full names start with 'Tanvir' or contain 'Haque' (Case-Insensitive)
SELECT user_id, full_name, email 
FROM Users 
WHERE LOWER(full_name) LIKE 'tanvir%' 
   OR LOWER(full_name) LIKE '%haque%';


-- Query 3: Retrieve booking records where payment status is NULL, replacing it with 'Action Required'
SELECT booking_id, user_id, match_id, 
       COALESCE(payment_status, 'Action Required') AS systematic_status
FROM Bookings 
WHERE payment_status IS NULL;


-- Query 4: Retrieve match booking details along with User's full name and Match fixture (INNER JOIN)
SELECT b.booking_id, u.full_name, m.fixture, b.total_cost
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Matches m ON b.match_id = m.match_id;


-- Query 5: Display a comprehensive list of all users and their booking IDs (LEFT JOIN)
SELECT u.user_id, u.full_name, b.booking_id
FROM Users u
LEFT JOIN Bookings b ON u.user_id = b.user_id;


-- Query 6: Find all ticket bookings where the total cost is strictly higher than the average cost
SELECT booking_id, match_id, total_cost 
FROM Bookings 
WHERE total_cost > (SELECT AVG(total_cost) FROM Bookings);


-- Query 7: Retrieve the top 2 most expensive matches sorted by base ticket price, skipping the highest one
SELECT match_id, fixture, base_ticket_price 
FROM Matches 
ORDER BY base_ticket_price DESC
LIMIT 2 OFFSET 1;




















