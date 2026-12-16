-- Q1: Rank customers by their total spending.
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spending DESC;

-- Q2: Display customer names in uppercase and their email domains.
SELECT
    UPPER(CONCAT(first_name, ' ', last_name)) AS customer_name,
    SUBSTR(email, INSTR(email, '@') + 1) AS email_domain
FROM customers;


-- Q3: Find customers who have never placed an order.
SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

-- Q4: Count the number of new customers registered each month in 2026.
SELECT
    YEAR(registration_date) AS registration_year,
    MONTH(registration_date) AS registration_month,
    COUNT(customer_id) AS new_customers
FROM customers
WHERE YEAR(registration_date) = 2026
GROUP BY
    YEAR(registration_date),
    MONTH(registration_date)
ORDER BY
    registration_year,
    registration_month;


-- Q5: Calculate the average review rating for restaurants with at least three reviews.
SELECT r.name AS restaurant_name, AVG(rv.rating) AS average_rating
FROM restaurants AS r
LEFT JOIN orders AS o ON o.restaurant_id = r.restaurant_id
LEFT JOIN reviews AS rv ON rv.order_id = o.order_id
GROUP BY r.restaurant_id, r.name
HAVING COUNT(rv.rating) >= 3
ORDER BY r.name;

-- Q6: Total units sold per menu item, highest first.
SELECT mi.item_name, SUM(oi.quantity) AS total_quantity_sold
FROM menu_items AS mi
JOIN order_items AS oi ON oi.item_id = mi.item_id
GROUP BY mi.item_id, mi.item_name
ORDER BY total_quantity_sold DESC, mi.item_name;

-- Q7: Menu items priced above the overall average menu-item price.
SELECT mi.item_id, r.name AS restaurant_name, mi.item_name, mi.price
FROM menu_items AS mi
JOIN restaurants AS r ON r.restaurant_id = mi.restaurant_id
WHERE mi.price > (SELECT AVG(price) FROM menu_items)
ORDER BY mi.price DESC, mi.item_name;

-- Q8: Item count for each restaurant/category combination, including zeroes.
SELECT r.name AS restaurant_name, c.category_name, COUNT(mi.item_id) AS item_count
FROM restaurants AS r
CROSS JOIN categories AS c
LEFT JOIN menu_items AS mi
    ON mi.restaurant_id = r.restaurant_id
   AND mi.category_id = c.category_id
GROUP BY r.restaurant_id, r.name, c.category_id, c.category_name
ORDER BY r.name, c.category_name;