-- 22312046 : Customers and Addresses
-- Insert a temporary customer 

INSERT INTO customers
    (customer_id, first_name, last_name, email, phone, registration_date)
VALUES
    (999, 'Demo', 'Customer', 'demo.customer@example.com',
     '+357 99100999', '2026-12-18');

-- Insert a temporary address

INSERT INTO addresses
    (address_id, customer_id, street, city, postal_code, is_default)
VALUES
    (999, 999, '99 Demo Street', 'Nicosia', '1099', 'Y');

-- Update the customer's phone number.
UPDATE customers
SET phone = '+357 99100888'
WHERE customer_id = 999;

-- Update the customer's address.
UPDATE addresses
SET street = '100 Updated Demo Street'
WHERE address_id = 999;

-- Delete the temporary address.
DELETE FROM addresses
WHERE address_id = 999;

-- Delete the temporary customer.
DELETE FROM customers
WHERE customer_id = 999;

-- 22211675: Restaurants and Menu Items
-- Update a restaurant phone number and price of an item in menu

UPDATE restaurants
SET phone = '+357 22 100011'
WHERE restaurant_id = 1;

UPDATE menu_items
SET price = 11.00
WHERE item_id = 1;

-- Insert a temporary menu item.
INSERT INTO menu_items
    (item_id, restaurant_id, category_id, item_name, price, is_available)
VALUES
    (999, 10, 10, 'Temporary Demo Drink', 1.00, FALSE);

-- Delete the temporary menu item.
DELETE FROM menu_items
WHERE item_id = 999
  AND item_name = 'Temporary Demo Drink';

-- 22319642: Couriers, Orders and Order Items

-- Insert a temporary courier.
INSERT INTO couriers
    (courier_id, first_name, last_name, phone, vehicle_type, hire_date)
VALUES
    (999, 'Demo', 'Courier', '+357 99100999', 'bike', '2026-12-18');

-- Insert a temporary order.
INSERT INTO orders
    (order_id, customer_id, restaurant_id, courier_id, address_id,
     order_date, status, delivery_fee)
VALUES
    (999, 1, 1, 999, 1, '2026-12-18', 'pending', 2.00);

-- Insert an order item.
INSERT INTO order_items
    (order_id, item_id, quantity, unit_price)
VALUES
    (999, 1, 1, 10.50);

-- Update the courier's vehicle type.
UPDATE couriers
SET vehicle_type = 'car'
WHERE courier_id = 999;

-- Update the order status.
UPDATE orders
SET status = 'preparing'
WHERE order_id = 999;

-- Update the order item quantity.
UPDATE order_items
SET quantity = 2
WHERE order_id = 999
  AND item_id = 1;

-- Delete the order item.
DELETE FROM order_items
WHERE order_id = 999;

-- Delete the order.
DELETE FROM orders
WHERE order_id = 999;

-- Delete the courier.
DELETE FROM couriers
WHERE courier_id = 999;

-- 22211329: