-- Insert sample customers
INSERT INTO customers
    (customer_id, first_name, last_name, email, phone, registration_date)
VALUES
(1, 'Ahmed', 'Ali', 'ahmed.ali@example.com', '+357 99100001', '2025-01-10'),
(2, 'Sara', 'Hassan', 'sara.hassan@example.com', '+357 99100002', '2021-01-15'),
(3, 'Omar', 'Khaled', 'omar.khaled@example.com', '+357 99100003', '2026-02-05'),
(4, 'Mariam', 'Yusuf', 'mariam.yusuf@example.com', '+357 99100004', '2022-02-20'),
(5, 'Youssef', 'Ibrahim', 'youssef.ibrahim@example.com', '+357 99100005', '2026-03-12'),
(6, 'Lina', 'Mahmoud', 'lina.mahmoud@example.com', '+357 99100006', '2026-04-08'),
(7, 'Adam', 'Nasser', 'adam.nasser@example.com', '+357 99100007', '2024-05-17'),
(8, 'Nour', 'Samir', 'nour.samir@example.com', '+357 99100008', '2026-06-21'),
(9, 'Khaled', 'Saleh', 'khaled.saleh@example.com', '+357 99100009', '2023-07-03'),
(10, 'Layla', 'Othman', 'layla.othman@example.com', '+357 99100010', '2024-08-14');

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
(10, 'Morning Fig', 'Bakery & Desserts', '+357 25 100010', 'Limassol', '2024-02-14');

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
(1, 1, 2, 'Halloumi Salad', 10.50, 'TRUE'),
(2, 2, 6, 'Chicken Souvlaki', 12.00, 'TRUE'),
(3, 3, 4, 'Seafood Linguine', 16.50, 'TRUE'),
(4, 4, 6, 'Chicken Tikka', 14.00, 'TRUE'),
(5, 5, 7, 'Salmon Nigiri Set', 18.00, 'TRUE'),
(6, 6, 8, 'Quinoa Power Bowl', 11.50, 'TRUE'),
(7, 7, 5, 'Margherita Pizza', 13.00, 'TRUE'),
(8, 8, 6, 'Classic Beef Burger', 14.50, 'TRUE'),
(9, 9, 1, 'Cypriot Meze Plate', 19.00, 'TRUE'),
(10, 10, 9, 'Fig Cheesecake', 8.50, 'TRUE'),
(11, 1, 10, 'Fresh Lemonade', 4.00, 'TRUE'),
(12, 3, 9, 'Tiramisu', 7.50, 'TRUE');