-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics Using Joins, Subqueries & Aggregates
-- ============================================================

DROP TABLE IF EXISTS Order_Item, Orders, Product, Customer CASCADE;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES Customer(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE Order_Item (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Product(product_id),
    quantity INT CHECK (quantity > 0)
);

INSERT INTO Customer VALUES (1,'Ritesh','Raipur'), (2,'Aditi','Delhi'), (3,'Karan','Mumbai');
INSERT INTO Product VALUES
(10,'Laptop','Electronics',55000), (11,'Mouse','Electronics',800),
(12,'Chair','Furniture',4500),     (13,'Desk Lamp','Furniture',1200);
INSERT INTO Orders VALUES (101,1,'2026-10-05'), (102,2,'2026-10-18'), (103,1,'2026-11-02');
INSERT INTO Order_Item (order_id, product_id, quantity) VALUES
(101,10,1), (101,11,2), (102,12,2), (103,11,3);

-- 1. Customer-wise order totals
SELECT c.name, COALESCE(SUM(oi.quantity * p.price), 0) AS total_spent
FROM Customer c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Order_Item oi ON o.order_id = oi.order_id
LEFT JOIN Product p ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- 2. Products never ordered
SELECT p.product_name
FROM Product p
LEFT JOIN Order_Item oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- 3. Highest-value order
SELECT o.order_id, SUM(oi.quantity * p.price) AS order_total
FROM Orders o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id
GROUP BY o.order_id
ORDER BY order_total DESC
LIMIT 1;

-- 4. Monthly revenue
SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS month, SUM(oi.quantity * p.price) AS revenue
FROM Orders o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id
GROUP BY month ORDER BY month;

-- 5. Category-wise sales
SELECT p.category, SUM(oi.quantity * p.price) AS category_sales
FROM Product p
JOIN Order_Item oi ON p.product_id = oi.product_id
GROUP BY p.category;

-- 6. Customers spending above average (Subquery + HAVING)
SELECT c.name, SUM(oi.quantity * p.price) AS spent
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id
GROUP BY c.name
HAVING SUM(oi.quantity * p.price) > (
    SELECT AVG(cust_total) FROM (
        SELECT SUM(oi2.quantity * p2.price) AS cust_total
        FROM Orders o2
        JOIN Order_Item oi2 ON o2.order_id = oi2.order_id
        JOIN Product p2 ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) sub
);