create database Business;
use Business;

-- 1. Create table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    event_name VARCHAR(50),
    event_date DATE
);

-- Insert 5 orders with different values
INSERT INTO orders VALUES
(1, 'Apple', 5, 150, 'Sale', '2025-08-01'),
(2, 'Banana', 2, 80, 'Festival', '2025-08-05'),
(3, 'Avocado', 3, 300, 'Offer', '2025-08-10'),
(4, 'Orange', 1, 550, 'Discount', '2025-08-12'),
(5, 'Apricot', 4, 450, 'Expo', '2025-08-15');

-- 2. Select all orders where quantity > 2
SELECT * 
FROM orders
WHERE quantity > 2;

-- 3. Select orders where price is between 100 and 500
SELECT * 
FROM orders
WHERE price BETWEEN 100 AND 500;

-- 4. Fetch orders with product_name starting with 'A'
SELECT * 
FROM orders
WHERE product_name LIKE 'A%';

-- 5. Fetch orders sorted by quantity in descending order
SELECT * 
FROM orders
ORDER BY quantity DESC;

-- 6. Use CONCAT() to combine event_name and event_date
SELECT CONCAT(event_name, ' - ', event_date) AS event_details
FROM orders;