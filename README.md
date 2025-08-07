# sql-intership-elevate-labs-task3
# Ecommerce SQL Project

## 📌 Objective
This project demonstrates how to extract and manipulate data from an E-commerce database using SQL. Tools used include DB Browser for SQLite.

---

## 📂 Files Included
- `schema.sql` – SQL script to create tables: customers, products, orders, order_items, payments.
- `insert_data.sql` – Inserts sample data + UPDATE and DELETE statements.
- `queries.sql` – SELECT queries using `WHERE`, `LIKE`, `BETWEEN`, `ORDER BY`, `LIMIT`, etc.
- `screenshots/` – Screenshots of query results or database view (optional).

---

## 🔍 Key SQL Concepts Used

- `SELECT *` and column-specific selection
- Filtering with `WHERE`, `AND`, `OR`, `LIKE`, `BETWEEN`
- Sorting with `ORDER BY`
- Limiting results with `LIMIT`
- `JOIN` queries for combining multiple tables
- Aliasing with `AS`
- Removing duplicates using `DISTINCT`

---

## 💻 Sample Query

```sql
SELECT first_name, email FROM customers
WHERE city LIKE '%Bangalore%'
ORDER BY first_name ASC;
