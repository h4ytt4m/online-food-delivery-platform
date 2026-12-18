-- Insert sample customers

INSERT INTO customers
    (customer_id, first_name, last_name, email, phone, registration_date)
VALUES
(1, 'Ahmed', 'Ali', 'ahmed.ali@gmail.com', '+357 99100001', '2025-01-10'),
(2, 'Sara', 'Hassan', 'sara.hassan@outlook.com', '+357 99100002', '2021-01-15'),
(3, 'Omar', 'Khaled', 'omar.khaled@yahoo.com', '+357 99100003', '2026-02-05'),
(4, 'Mariam', 'Yusuf', 'mariam.yusuf@icloud.com', '+357 99100004', '2022-02-20'),
(5, 'Youssef', 'Ibrahim', 'youssef.ibrahim@gmail.com', '+357 99100005', '2026-03-12'),
(6, 'Lina', 'Mahmoud', 'lina.mahmoud@outlook.com', '+357 99100006', '2026-04-08'),
(7, 'Adam', 'Nasser', 'adam.nasser@yahoo.com', '+357 99100007', '2024-05-17'),
(8, 'Nour', 'Samir', 'nour.samir@icloud.com', '+357 99100008', '2026-06-21'),
(9, 'Khaled', 'Saleh', 'khaled.saleh@gmail.com', '+357 99100009', '2023-07-03'),
(10, 'Layla', 'Othman', 'layla.othman@outlook.com', '+357 99100010', '2024-08-14')
(11, 'Daniel', 'George', 'daniel.george@gmail.com','+357 99100011', '2026-12-10');

-- Insert sample delivery addresses.
INSERT INTO addresses
    (address_id, customer_id, street, city, postal_code, is_default)
VALUES
(1, 1, '12 Kyrenia Avenue', 'Nicosia', '1010', 'Y'),
(2, 2, '8 Makariou Street', 'Limassol', '3020', 'Y'),
(3, 3, '25 Ledra Street', 'Nicosia', '1011', 'Y'),
(4, 4, '4 Anexartisias Street', 'Limassol', '3030', 'Y'),
(5, 5, '17 Marina Road', 'Larnaca', '6020', 'Y'),
(6, 6, '9 Spyrou Kyprianou Avenue', 'Paphos', '8010', 'Y'),
(7, 7, '31 Arch. Makarios III Avenue', 'Nicosia', '1070', 'Y'),
(8, 8, '6 Europe Square', 'Larnaca', '6022', 'Y'),
(9, 9, '14 Tombs of the Kings Road', 'Paphos', '8045', 'Y'),
(10, 10, '3 Gladstonos Street', 'Limassol', '3032', 'Y');


-- Insert sample data into restaurants
INSERT INTO restaurants (restaurant_id, name, cuisine_type, phone, city, opening_date) VALUES
(1, 'Olive & Thyme', 'Mediterranean', '+357 22 100001', 'Nicosia', '2023-03-15'),
(2, 'The Souvlaki House', 'Greek Grill', '+357 25 100002', 'Limassol', '2022-06-10'),
(3, 'Pasta Corner', 'Italian', '+357 22 100003', 'Nicosia', '2023-09-01'),
(4, 'Curry Leaf', 'Indian', '+357 25 100004', 'Limassol', '2024-01-20'),
(5, 'Harbor Sushi', 'Japanese', '+357 24 100005', 'Larnaca', '2023-11-05'),
(6, 'Green Bowl', 'Healthy', '+357 26 100006', 'Paphos', '2024-04-12'),
(7, 'Stone Oven Pizza', 'Italian', '+357 22 100007', 'Nicosia', '2022-10-08'),
(8, 'The Burger Yard', 'American', '+357 24 100008', 'Larnaca', '2023-07-19'),
(9, 'Meze Garden', 'Cypriot', '+357 26 100009', 'Paphos', '2021-05-30'),
(10, 'Morning Fig', 'Bakery & Desserts', '+357 25 100010', 'Limassol', '2024-02-14'),
(11, 'Anatolia Kitchen', 'Turkish', '+357 22 100011','Nicosia', '2025-05-10');
-- Insert sample data into categories
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Starters'),
(2, 'Salads'),
(3, 'Soups'),
(4, 'Pasta'),
(5, 'Pizza'),
(6, 'Grilled'),
(7, 'Seafood'),
(8, 'Vegetarian'),
(9, 'Desserts'),
(10, 'Drinks');

-- Insert sample data into menu_items
INSERT INTO menu_items (item_id, restaurant_id, category_id, item_name, price, is_available) VALUES
(1, 1, 2, 'Halloumi Salad', 10.50, TRUE),
(2, 2, 6, 'Chicken Souvlaki', 12.00, TRUE),
(3, 3, 4, 'Seafood Linguine', 16.50, TRUE),
(4, 4, 6, 'Chicken Tikka', 14.00, TRUE),
(5, 5, 7, 'Salmon Nigiri Set', 18.00, TRUE),
(6, 6, 8, 'Quinoa Power Bowl', 11.50, TRUE),
(7, 7, 5, 'Margherita Pizza', 13.00, TRUE),
(8, 8, 6, 'Classic Beef Burger', 14.50, TRUE),
(9, 9, 1, 'Cypriot Meze Plate', 19.00, TRUE),
(10, 10, 9, 'Fig Cheesecake', 8.50, TRUE),
(11, 1, 10, 'Fresh Lemonade', 4.00, TRUE),
(12, 3, 9, 'Tiramisu', 7.50, TRUE),
(13, 2, 6, 'Mixed Grill Plate', 19.00, TRUE),
(14, 4, 10, 'Mango Lassi', 4.00, TRUE),
(15, 5, 7, 'Miso Soup', 8.50, TRUE),
(16, 6, 8, 'Vegetable Protein Bowl', 19.00, TRUE),
(17, 7, 10, 'Italian Soda', 4.00, TRUE),
(18, 8, 1, 'Onion Rings', 8.50, TRUE),
(19, 9, 2, 'Cypriot Village Salad', 10.50, TRUE),
(20, 10, 10, 'Iced Coffee', 4.00, TRUE),
(21, 7, 5, 'Four Cheese Pizza', 14.50, TRUE),
(22, 11, 6, 'Adana Kebab', 15.00, TRUE);

-- Insert sample couriers
INSERT INTO couriers
    (courier_id, first_name, last_name, phone, vehicle_type, hire_date)
VALUES
(1, 'Mehmet', 'Yilmaz', '+357 99120001', 'motorcycle', '2024-02-10'),
(2, 'Ali', 'Demir', '+357 99120002', 'bike', '2025-01-15'),
(3, 'Mustafa', 'Kaya', '+357 99120003', 'car', '2023-06-20'),
(4, 'Emre', 'Celik', '+357 99120004', 'motorcycle', '2024-08-12'),
(5, 'Can', 'Aydin', '+357 99120005', 'bike', '2025-03-05'),
(6, 'Deniz', 'Arslan', '+357 99120006', 'car', '2023-11-18'),
(7, 'Burak', 'Sahin', '+357 99120007', 'motorcycle', '2025-06-01'),
(8, 'Ece', 'Kurt', '+357 99120008', 'bike', '2024-04-22'),
(9, 'Kerem', 'Ozdemir', '+357 99120009', 'car', '2025-09-10'),
(10, 'Mert', 'Cetin', '+357 99120010', 'motorcycle', '2024-12-01');

-- Insert sample orders
INSERT INTO orders
    (order_id, customer_id, restaurant_id, courier_id, address_id,
     order_date, status, delivery_fee)
VALUES
(1, 1, 1, 1, 1, '2026-11-20', 'delivered', 2.00),
(2, 2, 2, 2, 2, '2026-11-22', 'delivered', 2.50),
(3, 3, 3, 3, 3, '2026-11-25', 'delivered', 3.00),
(4, 4, 4, 4, 4, '2026-11-28', 'delivered', 2.00),
(5, 5, 5, 5, 5, '2026-12-01', 'delivered', 3.50),
(6, 6, 6, 6, 6, '2026-12-03', 'delivered', 2.50),
(7, 7, 7, 7, 7, '2026-12-05', 'delivered', 2.00),
(8, 8, 8, 8, 8, '2026-12-08', 'delivered', 2.50),
(9, 9, 9, 9, 9, '2026-12-10', 'preparing', 3.00),
(10, 10, 10, 10, 10, '2026-12-12', 'on_the_way', 2.00),
(11, 1, 3, NULL, 1, '2026-12-15', 'pending', 2.50),
(12, 2, 7, NULL, 2, '2026-12-18', 'cancelled', 0.00),
(13, 7, 11, 7, 7, '2026-12-17', 'delivered', 2.50),
(14, 3, 1, 2, 3, '2026-08-12', 'delivered', 2.00),
(15, 4, 2, 4, 4, '2026-09-08', 'delivered', 2.50),
(16, 5, 3, 5, 5, '2026-10-11', 'delivered', 3.00),
(17, 6, 4, 6, 6, '2026-11-03', 'delivered', 2.00),
(18, 8, 5, 8, 8, '2026-11-16', 'delivered', 3.00),
(19, 9, 6, 9, 9, '2026-12-02', 'delivered', 2.50),
(20, 10, 8, 10, 10, '2026-12-14', 'delivered', 2.00),
(21, 1, 3, 1, 1, '2026-12-16', 'delivered', 2.50);

-- Insert sample order items
INSERT INTO order_items
    (order_id, item_id, quantity, unit_price)
VALUES
(1, 1, 2, 10.50),
(1, 11, 2, 4.00),
(2, 2, 2, 12.00),
(2, 13, 1, 19.00),
(3, 3, 1, 16.50),
(3, 12, 2, 7.50),
(4, 4, 2, 14.00),
(4, 14, 1, 4.00),
(5, 5, 2, 18.00),
(5, 15, 1, 8.50),
(6, 6, 1, 11.50),
(6, 16, 1, 19.00),
(7, 7, 2, 13.00),
(7, 17, 2, 4.00),
(8, 8, 1, 14.50),
(8, 18, 2, 8.50),
(9, 9, 1, 19.00),
(9, 19, 1, 10.50),
(10, 10, 2, 8.50),
(10, 20, 2, 4.00),
(11, 3, 1, 16.50),
(11, 12, 1, 7.50),
(12, 21, 1, 14.50),
(12, 7, 1, 13.00),
(13, 22, 1, 15.00),
(14, 1, 1, 10.50),
(15, 2, 2, 12.00),
(16, 3, 1, 16.50),
(17, 4, 1, 14.00),
(18, 5, 1, 18.00),
(19, 6, 2, 11.50),
(20, 8, 1, 14.50),
(21, 3, 1, 16.50);


-- Insert sample payments
INSERT INTO payments
    (payment_id, order_id, amount, method, payment_date, payment_status)
VALUES
(1, 1, 31.00, 'card', '2026-11-20', 'paid'),
(2, 2, 45.50, 'cash', '2026-11-22', 'paid'),
(3, 3, 34.50, 'online', '2026-11-25', 'paid'),
(4, 4, 34.00, 'card', '2026-11-28', 'paid'),
(5, 5, 48.00, 'online', '2026-12-01', 'paid'),
(6, 6, 33.00, 'cash', '2026-12-03', 'paid'),
(7, 7, 36.00, 'card', '2026-12-05', 'paid'),
(8, 8, 34.00, 'online', '2026-12-08', 'paid'),
(9, 9, 32.50, 'card', '2026-12-10', 'paid'),
(10, 10, 27.00, 'online', '2026-12-12', 'paid'),
(11, 11, 26.50, 'cash', '2026-12-15', 'pending'),
(12, 12, 27.50, 'card', '2026-12-18', 'refunded'),
(13, 13, 17.50, 'cash', '2026-12-17', 'paid');

-- Insert sample reviews
INSERT INTO reviews
    (review_id, order_id, customer_id, rating, comment, review_date)
VALUES
(1, 1, 1, 5, 'Salad was fresh and the lemonade was great', '2026-11-21'),
(2, 2, 2, 4, 'Good souvlaki and the grill plate was big', '2026-11-23'),
(3, 3, 3, 5, 'Best linguine I ordered online', '2026-11-26'),
(4, 4, 4, 2, 'Chicken tikka was cold when it arrived', '2026-11-29'),
(5, 5, 5, 4, 'Fresh sushi, miso soup was nice', '2026-12-02'),
(6, 6, 6, 3, 'Bowls were ok but a bit expensive', '2026-12-04'),
(7, 7, 7, 5, 'Pizza was hot and very tasty', '2026-12-06'),
(8, 8, 8, 1, 'Waited more than one hour and burger was wrong', '2026-12-09'),
(9, 13, 7, 4, 'Adana kebab was good, will order again', '2026-12-18'),
(10, 16, 5, 5, 'Excellent pasta and very fresh seafood', '2026-10-12'),
(11, 21, 1, 4, 'Good linguine and fast delivery', '2026-12-17');

