# Online Food Delivery Platform

**CMPE343 – Database Management Systems and Programming I**

## Introduction

This project focuses on designing and implementing a relational database for an online food delivery platform.

The database is designed to manage customers, restaurants, menu items, delivery addresses, couriers, orders, payments, and customer reviews.

## ER Diagram

![ER Diagram](erd/ERD_online_delivery_platform.jpeg)

The editable ER diagram is available in [Draw.io format](erd/online_food_delivery_erd.drawio).

## Relational Data Model

The relational data model presents the database tables, their attributes, primary keys, and foreign-key relationships.

[View Relational Data Model](erd/Relational_model.md)

## Database Tables

| Table | Description |
|---|---|
| Customers | Stores customer information. |
| Restaurants | Stores restaurant information. |
| Categories | Organizes menu items into categories. |
| Couriers | Stores delivery courier information. |
| Addresses | Stores customer delivery addresses. |
| Menu_Items | Stores restaurant menu items and their details. |
| Orders | Stores customer order information. |
| Order_Items | Stores the items included in each order. |
| Payments | Stores payment information. |
| Reviews | Stores customer ratings and comments. |

## SQL Files

| File | Description |
|---|---|
| `01_ddl.sql` | Creates database tables. |
| `02_dml_insert.sql` | Inserts sample data. |
| `03_dml_update_delete.sql` | Demonstrates UPDATE and DELETE operations. |
| `04_queries.sql` | Contains the assigned SQL queries. |

## How to Run

Execute the SQL scripts in the following order using MySQL:

1. `01_ddl.sql` – Create the tables.
2. `02_dml_insert.sql` – Insert sample data.
3. `03_dml_update_delete.sql` – Perform UPDATE and DELETE operations.
4. `04_queries.sql` – Execute the database queries.

## Technologies

- MySQL
- Railway
- Draw.io

## Project Structure

```text
online-food-delivery-platform/
│
├── erd/
│   ├── ERD_online_delivery_platform.jpeg
│   ├── online_food_delivery_erd.drawio
│   └── Relational_model.md
│
├── sql/
│   ├── 01_ddl.sql
│   ├── 02_dml_insert.sql
│   ├── 03_dml_update_delete.sql
│   └── 04_queries.sql
│
├── screenshots/
│   ├── tables/
│   └── queries/
│
├── report/
│   └── Final_Report.pdf
│
├── README.md
└── .gitignore
```

## Project Team

CMPE343 – Database Management Systems and Programming I

| Student ID | Name and Surname | Contribution |
|---|---|---|
| 22312046 | HAITAM BOUZID | Designed the database structure and managed the project. Implemented the Customers and Addresses tables, sample data, and Queries Q1–Q4. Prepared the README and managed the GitHub repository.|
|22211675  | AHMED ABASS | Implemented the Restaurants, Categories, and Menu Items tables, including their sample data and modification operations. Developed Queries Q5–Q8. |
|22319642 |ABDELRAHMAN MOHAMMED  |Implemented the Couriers, Orders, and Order Items tables, including their sample data and modification operations. Developed Queries Q9–Q12.|
|22211329 | Saman Mirzayi |Implemented the Payments and Reviews tables, including their sample data and modification operations. Developed Queries Q13–Q16.|
