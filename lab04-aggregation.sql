-- Lab 04: SQL Server Aggregation & Grouping (BikeStores)

USE BikeStores;
GO

-- Task 1: COUNT - total number of orders
SELECT COUNT(*) AS total_orders
FROM sales.orders;

-- Task 2: AVG & MAX - average and maximum list price of all bikes
SELECT AVG(list_price) AS average_price,
       MAX(list_price) AS max_price
FROM production.products;

-- Task 3: GROUP BY (Counting) - number of products in each category
SELECT category_id,
       COUNT(*) AS product_count
FROM production.products
GROUP BY category_id;

-- Task 4: GROUP BY (Summing) - total stock quantity for each store
SELECT store_id,
       SUM(quantity) AS total_quantity
FROM production.stocks
GROUP BY store_id;

-- Task 5: HAVING - cities with more than 10 customers
SELECT city,
       COUNT(*) AS customer_count
FROM sales.customers
GROUP BY city
HAVING COUNT(*) > 10;
