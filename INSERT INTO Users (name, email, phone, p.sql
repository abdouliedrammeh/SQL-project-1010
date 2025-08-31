INSERT INTO Users (, email, phone, password, role) VALUES 
('Duplicate User', 'alice@example.com', '999999999', 'pass', 'Guest'); -- Should fail



INSERT INTO Users (name, email, phone, password, role) VALUES
('Alice Doe', 'alice@example.com', '123456789', 'password123', 'Guest'),
('Bob Host', 'bob@example.com', '987654321', 'securepass', 'Host'),
('Charlie Admin', 'charlie@example.com', '555555555', 'adminpass', 'Admin');

INSERT INTO Properties (host_id, location, price, type, amenities, description) VALUES
(2, 'Banjul, Gambia', 50.00, 'Guesthouse', 'WiFi, AC', 'Cozy guesthouse near the beach'),
(2, 'Serrekunda, Gambia', 80.00, 'Apartment', 'WiFi, Pool, Kitchen', 'Luxury apartment with sea view');

INSERT INTO Bookings (guest_id, property_id, check_in, check_out, status) VALUES
(1, 1, '2025-03-10', '2025-03-15', 'Confirmed'),
(1, 2, '2025-04-01', '2025-04-07', 'Pending');





INSERT INTO Payments (booking_id, amount, method) VALUES
(1, 50.00, 'Credit Card'),
(2, 80.00, 'Mobile Money');

INSERT INTO Reviews (booking_id, rating, comment) VALUES
(1, 5, 'Great place, very clean and comfortable!');

INSERT INTO PropertyImages (property_id, image_url) VALUES
(1, 'https://example.com/property1.jpg'),
(2, 'https://example.com/property2.jpg');

INSERT INTO Messages (sender_id, receiver_id, content) VALUES
(1, 2, 'Hello, is this property available?'),
(2, 1, 'Yes, it is available for your selected dates.');

INSERT INTO MobileMoneyTransactions (user_id, provider, amount) VALUES
(1, 'Afrimoney', 80.00);


SELECT * FROM Users;
SELECT * FROM Properties WHERE host_id = 2;
SELECT * FROM Bookings WHERE guest_id = 1;
SELECT * FROM Payments;
SELECT * FROM Reviews;
SELECT * FROM Messages WHERE sender_id = 1 OR receiver_id = 1;
SELECT * FROM MobileMoneyTransactions;


DELETE FROM Users WHERE user_id = 2; -- Should fail due to dependency in Properties
INSERT INTO Users (name, email, phone, password, role) VALUES 
('Duplicate User', 'alice@example.com', '999999999', 'pass', 'Guest'); -- Should fail


