-- Member 2 modification demonstrations. Run after 02_dml_inster.sql.
UPDATE restaurants
SET phone = '+357 22 100011'
WHERE restaurant_id = 1;

UPDATE menu_items
SET price = 11.00
WHERE menu_item_id = 1;

-- Temporary demonstration row is inserted and then removed without touching
-- seeded menu data or violating foreign keys. Re-running remains safe.
INSERT IGNORE INTO menu_items
    (menu_item_id, restaurant_id, category_id, item_name, description, price, is_available)
VALUES
(999, 10, 10, 'Temporary Demo Drink', 'Row for DELETE demonstration', 1.00, FALSE);

DELETE FROM menu_items
WHERE menu_item_id = 999
  AND item_name = 'Temporary Demo Drink';
