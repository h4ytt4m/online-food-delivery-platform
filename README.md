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

- **Connection:** SQLTools connected to database `railway`; the read-only connection check returned MySQL `9.7.4` and user `root@%`. No password was displayed. Shell environment variables `MYSQLHOST`, `MYSQLPORT`, `MYSQLDATABASE`, `MYSQLUSER`, `MYSQLPASSWORD`, and `MYSQL_URL` were not set; the live check used a local VS Code SQLTools profile outside this repository.
- **Before DDL:** `SHOW TABLES` returned no tables in the selected database.
- **DDL:** `sql/01_ddl.sql` was executed. A following `SHOW TABLES` returned `categories`, `menu_items`, and `restaurants`.
- **Seed statements:** `sql/02_dml_inster.sql` was submitted through SQLTools and its three INSERT statements appeared in query history. Row counts were not independently checked, so expected counts are not reported as verified.
- **Q5:** Execution failed with `Table 'railway.reviews' doesn't exist`.
- **Q6–Q8, constraints, UPDATE, DELETE:** Not verified in this session. Do not treat query-history entries or script contents as successful execution evidence.

The project scripts do not embed Railway credentials. For CLI/manual use, set `MYSQLHOST`, `MYSQLPORT`, `MYSQLDATABASE`, `MYSQLUSER`, and `MYSQLPASSWORD` in the local environment (or use Railway's `MYSQL_URL` if supplied) and connect with a MySQL client without putting the values in source control. The local SQLTools profile credentials should be moved to a secret-backed environment configuration before claiming the app itself is configured to use environment variables.

### Evidence checklist

In MySQL Workbench or the team's Railway-connected SQL client, capture genuine result
screenshots after running the scripts above:

1. Successful execution of `01_ddl.sql` and the table list showing all three tables.
2. Row counts after `02_dml_inster.sql`: 10 restaurants, 10 categories, 12 menu items.
3. Q5 result grid (after integrating `reviews`).
4. Q6 result grid (after integrating `order_item`).
5. Q7 result grid.
6. Q8 result grid.
7. The two UPDATE statements and a SELECT confirming the changed phone and price.
8. The DELETE statement and a SELECT confirming menu item ID 999 is absent.

Do not present screenshots for Q5 or Q6 until the required team tables have been
integrated and the queries have run successfully.
