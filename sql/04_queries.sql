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
    WHERE o.status = 'delivered'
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
JOIN order_items AS oi
    ON oi.item_id = mi.item_id
JOIN orders AS o
    ON o.order_id = oi.order_id
WHERE o.status = 'delivered'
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

-- Q9: Show the number of deliveries and days worked for each courier
SELECT c.courier_id,
CONCAT(c.first_name , ' ', c.last_name) AS courier_name ,
COUNT(o.order_id) AS total_deliveries,
DATEDIFF(CURRENT_DATE(), c.hire_date) AS days_worked
FROM couriers AS c
LEFT JOIN orders AS o
 ON c.courier_id = o.courier_id
 AND o.status ='delivered'
GROUP BY
 c.courier_id,
 c.first_name,
 c.last_name,
 c.hire_date
ORDER BY total_deliveries DESC;

-- Q10: Count orders by status and display readable status labels
SELECT 
    CASE status 
        WHEN 'pending' THEN 'Waiting for confirmation'
        WHEN 'preparing' THEN 'Being prepared'
        WHEN 'on_the_way' THEN 'Out for delivery'
        WHEN 'delivered' THEN 'Successfully delivered'
        WHEN 'cancelled' THEN 'Cancelled order'
    END AS order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- Q11: Calculate daily food revenue for the last 30 days
SELECT 
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS daily_revenue
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_date >= SUBDATE(CURRENT_DATE(), INTERVAL 30 DAY)
    AND o.order_date <= CURRENT_DATE()
    AND o.status = 'delivered'
GROUP BY o.order_date
ORDER BY o.order_date;

-- Q12: Display each order with its customer, restaurant and courier
SELECT 
    o.order_id,
    CONCAT (c.first_name , ' ', c.last_name) AS customer_name,
    r.name AS restaurant_name,
    COALESCE(
        CONCAT(cr.first_name, ' ', cr.last_name),
        'Not assigned'
    ) AS courier_name,
    o.order_date,
    o.status
FROM orders AS o
JOIN customers AS c
    ON o.customer_id = c.customer_id
JOIN restaurants AS r
    ON o.restaurant_id = r.restaurant_id
LEFT JOIN couriers AS cr
    ON o.courier_id = cr.courier_id
ORDER BY o.order_id;    


-- Q13: Total revenue, number of payments and average payment for each payment method.
SELECT
    method,
    COUNT(*) AS number_of_payments,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_payment
FROM payments
WHERE payment_status = 'paid'
GROUP BY method
ORDER BY total_revenue DESC;

-- Q14: Restaurants with an average order payment above the overall average.
SELECT
    r.name AS restaurant_name,
    COUNT(p.payment_id) AS paid_orders,
    ROUND(AVG(p.amount), 2) AS average_order_value
FROM restaurants AS r
JOIN orders AS o
    ON r.restaurant_id = o.restaurant_id
JOIN payments AS p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'paid'
GROUP BY
    r.restaurant_id,
    r.name
HAVING AVG(p.amount) > (
    SELECT AVG(amount)
    FROM payments
    WHERE payment_status = 'paid'
)
ORDER BY average_order_value DESC;

-- Q15: Show low ratings (1 or 2 stars) with the first 30 characters of the comment.
SELECT
    rv.review_id,
    rv.review_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    r.name AS restaurant_name,
    rv.rating,
    SUBSTR(rv.comment, 1, 30) AS comment_preview,
    LENGTH(rv.comment) AS comment_length
FROM reviews AS rv
JOIN customers AS c
    ON rv.customer_id = c.customer_id
JOIN orders AS o
    ON rv.order_id = o.order_id
JOIN restaurants AS r
    ON o.restaurant_id = r.restaurant_id
WHERE rv.rating BETWEEN 1 AND 2
ORDER BY rv.rating, rv.review_date DESC;

-- Q16: Customers who ordered from both Turkish and Italian restaurants.
SELECT c.customer_id, c.first_name, c.last_name
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN restaurants AS r ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine_type = 'Italian'
INTERSECT
SELECT c.customer_id, c.first_name, c.last_name
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN restaurants AS r ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine_type = 'Turkish';