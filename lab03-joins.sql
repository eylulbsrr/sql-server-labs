-- Lab 03: SQL Server Joins (BikeStores)

USE BikeStores;
GO

-- ============================================
-- INNER JOIN
-- ============================================

-- Task 1: Staff details with their store name and city
SELECT st.staff_id,
       st.first_name,
       st.last_name,
       st.store_id,
       s.store_name,
       s.city
FROM sales.staffs AS st
INNER JOIN sales.stores AS s
    ON st.store_id = s.store_id;

-- Task 2: Customers who bought products from 'Children Bicycles'
SELECT DISTINCT c.*
FROM sales.customers AS c
INNER JOIN sales.orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN sales.order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN production.products AS p
    ON oi.product_id = p.product_id
INNER JOIN production.categories AS cat
    ON p.category_id = cat.category_id
WHERE cat.category_name = 'Children Bicycles';

-- Task 3: Store names for orders placed on 2016-01-01
SELECT o.order_id,
       o.order_date,
       s.store_name
FROM sales.orders AS o
INNER JOIN sales.stores AS s
    ON o.store_id = s.store_id
WHERE o.order_date = '2016-01-01';

-- Task 4: Staff members whose store is in 'Santa Cruz'
SELECT st.first_name,
       st.last_name
FROM sales.staffs AS st
INNER JOIN sales.stores AS s
    ON st.store_id = s.store_id
WHERE s.city = 'Santa Cruz';

-- Task 5: Brands currently stocked in 'Baldwin Bikes'
SELECT DISTINCT b.brand_name
FROM production.brands AS b
INNER JOIN production.products AS p
    ON b.brand_id = p.brand_id
INNER JOIN production.stocks AS sk
    ON p.product_id = sk.product_id
INNER JOIN sales.stores AS s
    ON sk.store_id = s.store_id
WHERE s.store_name = 'Baldwin Bikes'
  AND sk.quantity > 0;

-- ============================================
-- OUTER JOIN
-- ============================================

-- Task 6: All customers with their order IDs and dates (LEFT OUTER JOIN)
SELECT c.*,
       o.order_id,
       o.order_date
FROM sales.customers AS c
LEFT OUTER JOIN sales.orders AS o
    ON c.customer_id = o.customer_id;

-- Task 7: Staff members and their manager's first name (SELF LEFT JOIN)
SELECT e.first_name,
       e.last_name,
       m.first_name AS manager_first_name
FROM sales.staffs AS e
LEFT JOIN sales.staffs AS m
    ON e.manager_id = m.staff_id;

-- Task 8a: All products and their order items (FULL OUTER JOIN)
SELECT p.*,
       oi.*
FROM production.products AS p
FULL OUTER JOIN sales.order_items AS oi
    ON p.product_id = oi.product_id;

-- Task 8b: Products that have never been ordered
SELECT p.*
FROM production.products AS p
FULL OUTER JOIN sales.order_items AS oi
    ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

-- ============================================
-- CROSS JOIN
-- ============================================

-- Task 9: All possible brand-category combinations
SELECT b.*,
       c.*
FROM production.brands AS b
CROSS JOIN production.categories AS c;
