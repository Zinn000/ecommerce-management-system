
-- Create our e-commerce database
CREATE DATABASE ecommerce_management;

-- Select the database
USE ecommerce_management;


-- Create the Customers table

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Show the structure of the Customers table
DESCRIBE Customers;

-- Create the Categories table

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);


-- Create the Products table

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- Connect Products to Categories
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id),

    -- Make sure price and stock are not negative
    CHECK (price >= 0),
    CHECK (stock_quantity >= 0)
);
-- Show the structure of the Products table
DESCRIBE Products;

-- Create the Orders table

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,

    -- Connect Orders to Customers
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    -- Check that the total amount is not negative
    CHECK (total_amount >= 0)
);


-- Create the Order Items table

CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    -- Connect Order Items to Orders
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    -- Connect Order Items to Products
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id),

    -- Check quantity and price
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CHECK (amount >= 0)
);

Show Tables;

SHOW DATABASES;


USE ecommerce_management;

-- =====================================
-- 1. INSERT 5 CUSTOMERS
-- =====================================

INSERT INTO Customers
(first_name, last_name, email, phone, address)
VALUES
('John', 'Smith', 'john.smith@email.com', '07123456789', 'Berlin, Germany'),
('Sarah', 'Johnson', 'sarah.j@email.com', '07234567890', 'Hamburg, Germany'),
('Michael', 'Brown', 'michael.b@email.com', '07345678901', 'Munich, Germany'),
('Emma', 'Wilson', 'emma.w@email.com', '07456789012', 'Frankfurt, Germany'),
('David', 'Taylor', 'david.t@email.com', '07567890123', 'Cologne, Germany');


-- =====================================
-- 2. INSERT 5 CATEGORIES
-- =====================================

INSERT INTO Categories
(category_name, description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothing', 'Clothes and fashion products'),
('Books', 'Educational and general books'),
('Home Appliances', 'Appliances for household use'),
('Sports', 'Sports equipment and accessories');


-- =====================================
-- 3. INSERT 10 PRODUCTS
-- =====================================

INSERT INTO Products
(category_id, product_name, description, price, stock_quantity)
VALUES
(1, 'Laptop', '15-inch business laptop', 899.99, 20),
(1, 'Smartphone', 'Android smartphone', 599.99, 30),
(1, 'Headphones', 'Wireless Bluetooth headphones', 79.99, 50),
(2, 'T-Shirt', 'Cotton casual T-shirt', 19.99, 100),
(2, 'Jeans', 'Blue denim jeans', 49.99, 60),
(3, 'SQL Basics', 'Introduction to SQL databases', 29.99, 40),
(3, 'Data Science', 'Beginner guide to data science', 39.99, 25),
(4, 'Coffee Maker', 'Automatic coffee machine', 89.99, 15),
(4, 'Microwave', 'Digital microwave oven', 129.99, 10),
(5, 'Football', 'Standard size football', 24.99, 35);


-- =====================================
-- 4. INSERT 5 ORDERS
-- =====================================

INSERT INTO Orders
(customer_id, status, total_amount)
VALUES
(1, 'Delivered', 1059.97),
(2, 'Shipped', 109.96),
(3, 'Processing', 99.97),
(4, 'Delivered', 219.98),
(5, 'Pending', 649.97);


-- =====================================
-- 5. INSERT 11 ORDER ITEMS
-- =====================================

INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
-- Order 1
(1, 1, 1, 899.99),
(1, 3, 2, 79.99),

-- Order 2
(2, 5, 1, 49.99),
(2, 4, 3, 19.99),

-- Order 3
(3, 4, 1, 19.99),
(3, 5, 1, 49.99),
(3, 6, 1, 29.99),

-- Order 4
(4, 8, 1, 89.99),
(4, 9, 1, 129.99),

-- Order 5
(5, 2, 1, 599.99),
(5, 10, 2, 24.99);


-- =====================================
-- 6. INSERT 5 PAYMENTS
-- =====================================

INSERT INTO Payments
(order_id, amount, payment_method, payment_status)
VALUES
(1, 1059.97, 'Credit Card', 'Completed'),
(2, 109.96, 'PayPal', 'Completed'),
(3, 99.97, 'Bank Transfer', 'Pending'),
(4, 219.98, 'Debit Card', 'Completed'),
(5, 649.97, 'Credit Card', 'Pending');
