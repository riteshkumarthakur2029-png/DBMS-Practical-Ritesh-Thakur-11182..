-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study (1NF to BCNF)
-- ============================================================

/*
UNNORMALIZED TABLE:
Order_Raw(Order_ID, Order_Date, Customer_ID, Customer_Name, Customer_City,
          Product_ID, Product_Name, Unit_Price, Quantity)

ANOMALIES:
- Insertion: Cannot add a new product until someone orders it.
- Deletion: Deleting the last order of a customer loses customer details.
- Update: Changing a customer's city requires updating every order row.

STEP-BY-STEP NORMALIZATION:
1NF: Atomic values, PK = (Order_ID, Product_ID).
2NF: Remove partial dependencies:
     - Order_Header(Order_ID, Order_Date, Customer_ID, Customer_Name, Customer_City)
     - Product_Info(Product_ID, Product_Name, Unit_Price)
     - Order_Detail(Order_ID, Product_ID, Quantity)
3NF & BCNF: Remove transitive dependency (Customer_ID -> Customer_Name, Customer_City):
     - Customers(Customer_ID, Customer_Name, Customer_City)
     - Orders(Order_ID, Order_Date, Customer_ID)
     - Products(Product_ID, Product_Name, Unit_Price)
     - Order_Items(Order_ID, Product_ID, Quantity)
All determinants are now superkeys => BCNF achieved, lossless join & dependency preserved.
*/

DROP TABLE IF EXISTS Order_Items_4_2, Orders_4_2, Products_4_2, Customers_4_2 CASCADE;

CREATE TABLE Customers_4_2 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE Products_4_2 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE Orders_4_2 (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES Customers_4_2(customer_id)
);

CREATE TABLE Order_Items_4_2 (
    order_id INT REFERENCES Orders_4_2(order_id),
    product_id INT REFERENCES Products_4_2(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);