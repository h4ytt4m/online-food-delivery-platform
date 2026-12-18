-- Create Customer table

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

-- Create restaurants table

CREATE TABLE  restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    cuisine_type VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
   city VARCHAR(50) NOT NULL,
    opening_date DATE
);

-- Create categories table 

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE
);

-- Create couriers table

CREATE TABLE couriers (
    courier_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    vehicle_type VARCHAR(20) NOT NULL,
    hire_date DATE NOT NULL,
    CONSTRAINT chk_couriers_vehicle_type
    CHECK ( vehicle_type IN ('bike', 'motorcycle', 'car')) 
);

-- Create addresses table

CREATE TABLE addresses (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    street VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20),
    is_default CHAR(1) NOT NULL DEFAULT 'N',

 CONSTRAINT chk_addresses_is_default
 CHECK ( is_default IN ('Y' , 'N')),

  CONSTRAINT fk_addresses_is_customer
  FOREIGN KEY (customer_id)
  REFERENCES customers (customer_id)
);
-- Create menu_items table

CREATE TABLE  menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    category_id INT NOT NULL,
    item_name VARCHAR(120) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_menu_items_price CHECK (price > 0),
    CONSTRAINT fk_menu_items_restaurant FOREIGN KEY (restaurant_id)
        REFERENCES restaurants (restaurant_id),
    CONSTRAINT fk_menu_items_category FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
);

-- Create orders table

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL, 
    courier_id INT,
    address_id INT NOT NULL,
    order_date DATE NOT NULL,
    UNIQUE (order_id, customer_id),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' ,
    delivery_fee DECIMAL(8,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_orders_delivery_fee CHECK (delivery_fee >= 0),

    CONSTRAINT chk_orders_status
    CHECK ( status IN ('pending', 'preparing', 'on_the_way', 'delivered', 'cancelled')),

    CONSTRAINT fk_order_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),

    CONSTRAINT fk_orders_restaurant
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id),
    
    CONSTRAINT fk_orders_courier
    FOREIGN KEY (courier_id) REFERENCES couriers (courier_id),

    CONSTRAINT fk_orders_address
    FOREIGN KEY (address_id) REFERENCES addresses (address_id)
);

-- Create order_items table

CREATE TABLE order_items(
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,

    PRIMARY KEY (order_id , item_id),

    CONSTRAINT chk_order_items_quantity
    CHECK (quantity > 0),

    CONSTRAINT chk_order_items_unit_price 
    CHECK (unit_price > 0),

    CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id),

    CONSTRAINT fk_order_items_menu_item
    FOREIGN KEY (item_id) REFERENCES menu_items (item_id)
);

-- Create Payments Table

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    amount DECIMAL(8,2) NOT NULL,
    method VARCHAR(10) NOT NULL,
    payment_date DATE DEFAULT (CURRENT_DATE),
    payment_status VARCHAR(10) NOT NULL DEFAULT 'pending',

    CONSTRAINT chk_payments_amount
    CHECK (amount > 0),

    CONSTRAINT chk_payments_method
    CHECK (method IN ('cash', 'card', 'online')),

    CONSTRAINT chk_payments_status
    CHECK (payment_status IN ('pending', 'paid', 'refunded')),

    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
);

-- Create Reviews Table

CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    rating INT NOT NULL,
    comment VARCHAR(255),
    review_date DATE DEFAULT (CURRENT_DATE),

    CONSTRAINT chk_reviews_rating
    CHECK (rating BETWEEN 1 AND 5),

    CONSTRAINT fk_reviews_order_customer
    FOREIGN KEY (order_id, customer_id)
    REFERENCES orders (order_id, customer_id)
);
