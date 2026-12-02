-- Lab 05: SQL Server Subqueries (BikeStores)

USE BikeStores;
GO

-- Task 1: Products priced above the average price (scalar subquery)
SELECT product_name,
       list_price
FROM production.products
WHERE list_price > (
    SELECT AVG(list_price)
    FROM production.products
);

-- Task 2: Customers who have placed at least one order (IN)
SELECT first_name,
       last_name
FROM sales.customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sales.orders
);

-- Task 3: Customers who have never placed an order (NOT IN)
SELECT first_name,
       last_name
FROM sales.customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM sales.orders
);

-- Task 4: Products in the 'Mountain Bikes' category, without JOINs
SELECT *
FROM production.products
WHERE category_id = (
    SELECT category_id
    FROM production.categories
    WHERE category_name = 'Mountain Bikes'
);

-- Task 5: The most expensive product
SELECT product_name,
       list_price
FROM production.products
WHERE list_price = (
    SELECT MAX(list_price)
    FROM production.products
);

-- Task 6: Staff members who work at the Rowlett store
SELECT first_name,
       last_name
FROM sales.staffs
WHERE store_id = (
    SELECT store_id
    FROM sales.stores
    WHERE city = 'Rowlett'
);

-- Task 7: Brands with at least one product priced above $3000
SELECT brand_name
FROM production.brands
WHERE brand_id IN (
    SELECT brand_id
    FROM production.products
    WHERE list_price > 3000
);

-- Task 8: Customers who placed an order in 2018
SELECT first_name,
       last_name
FROM sales.customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sales.orders
    WHERE YEAR(order_date) = 2018
);

-- Task 9: Products that have never been ordered
SELECT product_name
FROM production.products
WHERE product_id NOT IN (
    SELECT product_id
    FROM sales.order_items
);
