Customers (customer_id PK, first_name, last_name, email, phone, registration_date)

Restaurants (restaurant_id PK, name, cuisine_type, phone, city, opening_date)

Categories (category_id PK, category_name)

Couriers (courier_id PK, first_name, last_name, phone, vehicle_type, hire_date)

Addresses (address_id PK, customer_id FK → Customers, street, city, postal_code, is_default)

Menu_Items (item_id PK, restaurant_id FK → Restaurants, category_id FK → Categories, item_name, price, is_available)

Order_Items (order_id PK/FK → Orders, item_id PK/FK → Menu_Items, quantity, unit_price)

Orders (order_id PK, customer_id FK → Customers, UNIQUE(order_id, customer_id), restaurant_id FK → Restaurants, courier_id FK → Couriers, address_id FK → Addresses, order_date, status, delivery_fee)

Payments (payment_id PK, order_id FK → Orders, UNIQUE, amount, method, payment_date, payment_status)

Reviews (review_id PK, order_id, customer_id, FK(order_id, customer_id) → Orders(order_id, customer_id), UNIQUE(order_id), rating, comment, review_date)