-- Member 2 sample data. Explicit IDs make this seed repeatable with INSERT IGNORE.
INSERT IGNORE INTO restaurants (restaurant_id, restaurant_name, address, phone) VALUES
(1, 'Olive & Thyme', '12 Kyrenia Avenue, Nicosia', '+357 22 100001'),
(2, 'The Souvlaki House', '8 Makariou Street, Limassol', '+357 25 100002'),
(3, 'Pasta Corner', '25 Ledra Street, Nicosia', '+357 22 100003'),
(4, 'Curry Leaf', '4 Anexartisias Street, Limassol', '+357 25 100004'),
(5, 'Harbor Sushi', '17 Marina Road, Larnaca', '+357 24 100005'),
(6, 'Green Bowl', '9 Spyrou Kyprianou Avenue, Paphos', '+357 26 100006'),
(7, 'Stone Oven Pizza', '31 Arch. Makarios III Avenue, Nicosia', '+357 22 100007'),
(8, 'The Burger Yard', '6 Europe Square, Larnaca', '+357 24 100008'),
(9, 'Meze Garden', '14 Tombs of the Kings Road, Paphos', '+357 26 100009'),
(10, 'Morning Fig', '3 Gladstonos Street, Limassol', '+357 25 100010');

INSERT IGNORE INTO categories (category_id, category_name) VALUES
(1, 'Starters'), (2, 'Salads'), (3, 'Soups'), (4, 'Pasta'), (5, 'Pizza'),
(6, 'Grilled'), (7, 'Seafood'), (8, 'Vegetarian'), (9, 'Desserts'), (10, 'Drinks');

INSERT IGNORE INTO menu_items
    (menu_item_id, restaurant_id, category_id, item_name, description, price, is_available)
VALUES
(1, 1, 2, 'Halloumi Salad', 'Grilled halloumi with local greens', 10.50, TRUE),
(2, 2, 6, 'Chicken Souvlaki', 'Charcoal grilled chicken with pita', 12.00, TRUE),
(3, 3, 4, 'Seafood Linguine', 'Linguine with prawns and tomato', 16.50, TRUE),
(4, 4, 6, 'Chicken Tikka', 'Yogurt-marinated chicken with spices', 14.00, TRUE),
(5, 5, 7, 'Salmon Nigiri Set', 'Eight pieces of salmon nigiri', 18.00, TRUE),
(6, 6, 8, 'Quinoa Power Bowl', 'Quinoa, roasted vegetables and tahini', 11.50, TRUE),
(7, 7, 5, 'Margherita Pizza', 'Tomato, mozzarella and basil', 13.00, TRUE),
(8, 8, 6, 'Classic Beef Burger', 'Beef patty, lettuce and house sauce', 14.50, TRUE),
(9, 9, 1, 'Cypriot Meze Plate', 'A selection of traditional small plates', 19.00, TRUE),
(10, 10, 9, 'Fig Cheesecake', 'Baked cheesecake with seasonal figs', 8.50, TRUE),
(11, 1, 10, 'Fresh Lemonade', 'House-made lemon and mint drink', 4.00, TRUE),
(12, 3, 9, 'Tiramisu', 'Espresso-soaked sponge and mascarpone', 7.50, TRUE);
