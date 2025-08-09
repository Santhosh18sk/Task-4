create database ecommerce;
use ecommerce;
show tables;

alter table olist_customers_dataset rename customers;
alter table olist_geolocation_dataset rename geolocation;
alter table olist_order_items_dataset rename items;
alter table olist_order_payments_dataset rename payments;
alter table olist_order_reviews_dataset rename reviews;
alter table olist_orders_dataset rename orders_dataset;
alter table olist_products_dataset rename products_dataset;
alter table olist_sellers_dataset rename sellers;
alter table product_category_name_translation rename category_name;




-- List 10 customers from the state 'SP'
SELECT customer_id, customer_city, customer_state
FROM customers
WHERE customer_state = 'SP'
LIMIT 10;


-- Top 10 most expensive items sold
SELECT order_id, product_id, price
FROM items
ORDER BY price DESC
LIMIT 10;


--  INNER JOIN
-- Orders with customer details
SELECT o.order_id, o.order_status, o.order_purchase_timestamp, 
c.customer_unique_id, c.customer_city
FROM orders_dataset o
INNER JOIN customers c ON o.customer_id = c.customer_id
LIMIT 10;

-- LEFT JOIN
-- All products and their sellers (show even if seller info missing)
SELECT i.product_id, s.seller_id, s.seller_city
FROM items i
LEFT JOIN sellers s ON i.seller_id = s.seller_id
LIMIT 10;

-- RIGHT JOIN
-- All sellers and any products they sold (show sellers even if no sale)
SELECT s.seller_id, i.product_id
FROM items i
RIGHT JOIN sellers s ON i.seller_id = s.seller_id
LIMIT 10;


--  Subquery
-- Customers who spent more than the average
SELECT customer_id, total_spent
FROM (
    SELECT o.customer_id, SUM(i.price) AS total_spent
    FROM orders_dataset o
    JOIN items i ON o.order_id = i.order_id
    GROUP BY o.customer_id
) AS customer_totals
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT o.customer_id, SUM(i.price) AS total_spent
        FROM orders_dataset o
        JOIN items i ON o.order_id = i.order_id
        GROUP BY o.customer_id
    ) AS avg_table
)
ORDER BY total_spent DESC;


--  Aggregate Functions
-- Average freight value per seller
SELECT s.seller_id, ROUND(AVG(i.freight_value), 2) AS avg_freight
FROM items i
JOIN sellers s ON i.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY avg_freight DESC
LIMIT 10;


-- Total sales by payment type
SELECT payment_type, ROUND(SUM(payment_value), 2) AS total_value
FROM payments
GROUP BY payment_type
ORDER BY total_value DESC;

-- Top 10 customers by number of orders
SELECT c.customer_unique_id, COUNT(o.order_id) AS order_count
FROM orders_dataset o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id
ORDER BY order_count DESC
LIMIT 10;


-- Orders delivered after estimated date
SELECT order_id, order_delivered_customer_date, order_estimated_delivery_date
FROM orders_dataset
WHERE STR_TO_DATE(order_delivered_customer_date, '%d-%m-%Y %H:%i') >
      STR_TO_DATE(order_estimated_delivery_date, '%d-%m-%Y %H:%i');
      
-- Top 10 orders delivered in the shortest time
SELECT order_id,
TIMESTAMPDIFF(HOUR, STR_TO_DATE(order_purchase_timestamp, '%d-%m-%Y %H:%i'),
STR_TO_DATE(order_delivered_customer_date, '%d-%m-%Y %H:%i')) AS delivery_hours
FROM orders_dataset
WHERE order_delivered_customer_date IS NOT NULL
ORDER BY delivery_hours ASC
LIMIT 10;


-- Top 10 sellers by sales value
SELECT s.seller_id, ROUND(SUM(i.price), 2) AS total_sales
FROM sellers s
JOIN items i ON s.seller_id = i.seller_id
GROUP BY s.seller_id
ORDER BY total_sales DESC
LIMIT 10;

-- Number of orders by city
SELECT c.customer_city, COUNT(o.order_id) AS total_orders
FROM orders_dataset o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_city
ORDER BY total_orders DESC
LIMIT 10;


-- Orders with freight value greater than 100
SELECT order_id, freight_value
FROM items
WHERE freight_value > 100
ORDER BY freight_value DESC;

-- Orders with customer city and geolocation
SELECT o.order_id, c.customer_city, g.geolocation_lat, g.geolocation_lng
FROM orders_dataset o
JOIN customers c ON o.customer_id = c.customer_id
JOIN geolocation g ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
LIMIT 10;

CREATE INDEX idx_customers_zip 
ON customers(customer_zip_code_prefix(10));





