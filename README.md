# E-Commerce Dataset SQL Analysis

## 📌 Project Overview
This project performs SQL-based analysis on the Brazilian E-Commerce Public Dataset from Kaggle using MySQL.  
It demonstrates key SQL concepts such as joins, subqueries, aggregate functions, views, and query optimization with indexes to extract meaningful business insights.

## 📂 Dataset
The dataset is sourced from Kaggle's **[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)** and contains:
- Customers
- Orders
- Order Items
- Payments
- Reviews
- Products
- Sellers
- Geolocation
- Product Category Name Translation

## 🛠️ Tools Used
- **MySQL** for query execution
- **MySQL Workbench** for database management and screenshots

## 📊 SQL Features Demonstrated
- Basic `SELECT`, `WHERE`, and `ORDER BY` queries
- Different joins: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`
- Subqueries for advanced filtering
- Aggregate functions: `SUM`, `AVG`, `COUNT`
- `CREATE VIEW` for reusable queries
- Index creation for performance optimization
- Business-oriented queries:
  - Top customers & sellers
  - Monthly sales summary
  - Orders by city
  - Fastest & delayed deliveries
  - High freight cost orders

## 📁 Project Structure
📦 ecommerce-sql-analysis
┣ 📜 ecommerce_analysis.sql # All SQL queries
┣ 📂 screenshots # Query outputs
┗ 📜 README.md # Project documentation


## 🚀 How to Run
1. Create and select the database:
   ```sql
   CREATE DATABASE ecommerce;
   USE ecommerce;
   
📈 Outcome
This project showcases the ability to:
Query structured data efficiently
Apply SQL techniques for data analysis
Generate business insights from e-commerce sales data
