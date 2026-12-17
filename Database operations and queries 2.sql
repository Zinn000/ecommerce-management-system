
-- Select database
USE ecommerce_management;
SHOW TABLES;

-- 1. Show all customers
SELECT *
FROM orders;


-- 2. Add one new customer
SELECT * from Customers;
INSERT INTO Customers
(first_name, last_name, email, phone, address)
VALUES
('Anna', 'Miller', 'anna.miller@email.com',
 '07678901234', 'Berlin, Germany');

-- 3. Change a customer's address
UPDATE Customers
SET address = 'Dresden, Germany'
WHERE customer_id = 1;


-- 4. Delete the customer added later
DELETE FROM Customers
WHERE email = 'anna.miller@email.com';


-- 5. Show orders with customer names
SELECT
    Orders.order_id,
    Customers.first_name,
    Customers.last_name,
    Orders.status,
    Orders.total_amount
FROM Orders
INNER JOIN Customers
ON Orders.customer_id = Customers.customer_id;


-- 6. Calculate total sales
SELECT
    SUM(total_amount) AS total_sales
FROM Orders;


-- 7. Count all products
SELECT
    COUNT(*) AS total_products
FROM Products;


-- 8. Calculate the average product price
SELECT
    AVG(price) AS average_product_price
FROM Products;


-- 9. Show products that cost more than 50 euros
SELECT
    product_name,
    price
FROM Products
WHERE price > 50;


-- 10. Show products from cheapest to most expensive
SELECT
    product_name,
    price
FROM Products
ORDER BY price ASC;


-- 11. Count how many products are in each category
SELECT
    Categories.category_name,
    COUNT(Products.product_id) AS number_of_products
FROM Categories
INNER JOIN Products
ON Categories.category_id = Products.category_id
GROUP BY Categories.category_name;
