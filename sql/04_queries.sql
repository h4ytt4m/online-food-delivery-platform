-- Member 2 Q5-Q8. Q5 and Q6 assume the not-yet-provided team tables use
-- reviews(restaurant_id, rating) and order_item(menu_item_id, quantity).
-- Confirm those names/columns with the owning members before integrated execution.

-- Q5: Average review rating per restaurant, including restaurants with no reviews.
SELECT r.restaurant_name, AVG(rv.rating) AS average_rating
FROM restaurants AS r
LEFT JOIN reviews AS rv ON rv.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY r.restaurant_name;

-- Q6: Total units sold per menu item, highest first.
SELECT mi.item_name, SUM(oi.quantity) AS total_quantity_sold
FROM menu_items AS mi
JOIN order_item AS oi ON oi.menu_item_id = mi.menu_item_id
GROUP BY mi.menu_item_id, mi.item_name
ORDER BY total_quantity_sold DESC, mi.item_name;

-- Q7: Menu items priced above the overall average menu-item price.
SELECT mi.menu_item_id, r.restaurant_name, mi.item_name, mi.price
FROM menu_items AS mi
JOIN restaurants AS r ON r.restaurant_id = mi.restaurant_id
WHERE mi.price > (SELECT AVG(price) FROM menu_items)
ORDER BY mi.price DESC, mi.item_name;

-- Q8: Item count for each restaurant/category combination, including zeroes.
SELECT r.restaurant_name, c.category_name, COUNT(mi.menu_item_id) AS item_count
FROM restaurants AS r
CROSS JOIN categories AS c
LEFT JOIN menu_items AS mi
    ON mi.restaurant_id = r.restaurant_id
   AND mi.category_id = c.category_id
GROUP BY r.restaurant_id, r.restaurant_name, c.category_id, c.category_name
ORDER BY r.restaurant_name, c.category_name;
