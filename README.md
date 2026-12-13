# online-food-delivery-platform
CMPE343 Database Management Systems and Programming I project — Online Food Delivery Platform


## Description
A database management project system for an online food delivery platform.


## Technologies 
-MYSQL
-Railway

## Database Tables 
-1- Customers 
-2- Addresses 
-3- restaurants
-4- categories 
-5- menu_items
-6- couriers
-7- orders
-8- order_item
-9- reviews


## Project Structure 
- erd/
- sql/
- screenshots/
- report/

## Member 2 – Database Implementation

### Responsibilities and tables

Member 2 implemented `restaurants`, `categories`, and `menu_items` in `sql/01_ddl.sql`.
`restaurants` stores a name, address, and phone number. `categories` stores unique
category names. `menu_items` stores an item name, description, price, and availability,
with foreign keys to both its restaurant and category. Prices use `DECIMAL(8,2)` and
are constrained to non-negative values.

The repository did not include the ER diagram or complete schema requirements when
this work was prepared. These columns and constraints are a documented provisional
design based on the table responsibilities; compare them with the official ER diagram
before merging with the full team DDL.

### Sample and modification data

`sql/02_dml_inster.sql` inserts 10 restaurants, 10 categories, and 12 menu items with
valid relationships. It uses `INSERT IGNORE` with stable IDs for practical repeat
runs. `sql/03_dml_update_delete.sql` demonstrates two targeted updates and inserts
then deletes a temporary menu item (ID 999) so the DELETE example does not remove
the seed data used by the queries.

### Assigned queries

The four assigned queries are in `sql/04_queries.sql`:

- **Q5** averages review ratings per restaurant and retains restaurants with no reviews.
- **Q6** sums quantities sold per menu item and sorts from highest to lowest.
- **Q7** uses a subquery to select menu items above the overall average price.
- **Q8** counts items for every restaurant/category pair, including pairs with zero items.

The repository does not yet contain DDL for `reviews` or `order_item`. Q5 currently
assumes `reviews(restaurant_id, rating)`; Q6 assumes
`order_item(menu_item_id, quantity)`. Confirm these exact names and columns against
the owning members' final schema before running Q5/Q6. The README's table list uses
the singular name `order_item`, so Q6 follows that listed name.

### Run order and verification status

Run the scripts in this order in MySQL: `01_ddl.sql`, `02_dml_inster.sql`,
`03_dml_update_delete.sql`, then `04_queries.sql`. Q5 and Q6 require the other
members' tables to exist first. This repository contains no ERD, screenshot/report
assets, Railway connection configuration, or other members' DDL. The verification
results below were obtained later through a local VS Code SQLTools profile.

### Railway verification performed (2026-12-13)

- **Connection:** SQLTools connected to database `railway`; the read-only connection check returned MySQL `9.7.4` and user `root@%`. The connection test selected no password field. Shell environment variables `MYSQLHOST`, `MYSQLPORT`, `MYSQLDATABASE`, `MYSQLUSER`, `MYSQLPASSWORD`, and `MYSQL_URL` were not set; the live check used a local VS Code SQLTools profile outside this repository.
- **Before DDL:** `SHOW TABLES` returned no tables in the selected database.
- **DDL:** `sql/01_ddl.sql` was executed. A following `SHOW TABLES` returned `categories`, `menu_items`, and `restaurants`.
- **Seed data:** Live counts are `restaurants=10`, `categories=10`, and `menu_items=12`.
- **Keys:** `information_schema.KEY_COLUMN_USAGE` confirmed primary keys on all three tables, unique keys on restaurant/category names, and both `menu_items` foreign keys to `restaurants.restaurant_id` and `categories.category_id`.
- **Q5:** Executed; failed because `railway.reviews` does not exist.
- **Q6:** Executed; failed because `railway.order_item` does not exist.
- **Q7:** Executed successfully; returned six menu items above average: Cypriot Meze Plate (19.00), Salmon Nigiri Set (18.00), Seafood Linguine (16.50), Classic Beef Burger (14.50), Chicken Tikka (14.00), and Margherita Pizza (13.00).
- **Q8:** Executed successfully; returned 100 rows (10 restaurants × 10 categories), including zero-count pairs.
- **UPDATE:** Both statements in `sql/03_dml_update_delete.sql` ran. Verification returned restaurant 1's phone as `+357 22 100011` and menu item 1's price as `11.00`.
- **DELETE:** The test inserted and deleted temporary menu item 999. Verification returned zero matching rows.
The project scripts do not embed Railway credentials. Copy `.env.example` to `.env` and fill it locally from Railway's MySQL service variables, or use Railway's `MYSQL_URL` if supplied. `.env` is ignored by Git. This repository contains SQL scripts only, not an application connection module; the SQLTools session used a local profile, so the app itself has not been configured or verified to load environment variables.

Q5 and Q6 can be rerun after the owning members integrate `reviews(restaurant_id, rating)` and `order_item(menu_item_id, quantity)` with the expected columns. No other member's tables were changed.
