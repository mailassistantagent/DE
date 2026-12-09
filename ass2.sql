-- Assignment 2: Online shopping database (MySQL 8.x)
CREATE DATABASE ShoppingDB;
USE ShoppingDB;
CREATE TABLE CUSTOMER(
    Cust_ID INT PRIMARY KEY, Cust_Name VARCHAR(50), Email VARCHAR(100),
    Mobile_No VARCHAR(10), City VARCHAR(30)
);
CREATE TABLE PRODUCT(
    Product_ID INT PRIMARY KEY, Product_Name VARCHAR(50), Category VARCHAR(30),
    Price DECIMAL(10,2), Stock_Quantity INT
);
CREATE TABLE ORDERS(
    Order_ID INT PRIMARY KEY, Cust_ID INT, Order_Date DATE,
    Total_Amount DECIMAL(10,2), Order_Status VARCHAR(20),
    FOREIGN KEY(Cust_ID) REFERENCES CUSTOMER(Cust_ID)
);
CREATE TABLE ORDER_DETAILS(
    OrderDetail_ID INT PRIMARY KEY, Order_ID INT, Product_ID INT,
    Quantity INT, Subtotal DECIMAL(10,2),
    FOREIGN KEY(Order_ID) REFERENCES ORDERS(Order_ID),
    FOREIGN KEY(Product_ID) REFERENCES PRODUCT(Product_ID)
);
CREATE TABLE PAYMENT(
    Payment_ID INT PRIMARY KEY, Order_ID INT, Payment_Date DATE,
    Payment_Mode VARCHAR(20), Amount DECIMAL(10,2),
    FOREIGN KEY(Order_ID) REFERENCES ORDERS(Order_ID)
);
-- Sample records: Rohan has no order; Jeans has never been ordered.
INSERT INTO CUSTOMER VALUES
(1,'Yash','yash@example.com','9876543210','Pune'),
(2,'Om','om@example.com','9876543211','Mumbai'),
(3,'Rahul','rahul@example.com','9876543212','Pune'),
(4,'Amit','amit@example.com','9876543213','Nashik'),
(5,'Rohan','rohan@example.com','9876543214','Nagpur');
INSERT INTO PRODUCT VALUES
(101,'Mouse','Electronics',500,50),
(102,'Keyboard','Electronics',1000,40),
(103,'Laptop','Electronics',40000,10),
(104,'Shirt','Clothing',800,30),
(105,'Jeans','Clothing',1200,20);
INSERT INTO ORDERS VALUES
(201,1,CURDATE(),1000,'Delivered'),
(202,1,CURDATE(),40000,'Delivered'),
(203,2,CURDATE(),1000,'Delivered'),
(204,3,CURDATE(),1600,'Pending'),
(205,4,CURDATE(),1500,'Delivered');
INSERT INTO ORDER_DETAILS VALUES
(301,201,101,2,1000),(302,202,103,1,40000),
(303,203,102,1,1000),(304,204,104,2,1600),
(305,205,101,1,500),(306,205,102,1,1000);
INSERT INTO PAYMENT VALUES
(401,201,CURDATE(),'UPI',1000),(402,202,CURDATE(),'Card',40000),
(403,203,CURDATE(),'Cash',1000),(404,205,CURDATE(),'UPI',500),
(405,205,CURDATE(),'UPI',1000);

-- Q1. Display customer details and respective orders using INNER JOIN.
SELECT c.*, o.* FROM CUSTOMER AS c
INNER JOIN ORDERS AS o ON c.Cust_ID = o.Cust_ID;
-- Q2. Display all customers, including those without orders, using LEFT JOIN.
SELECT c.*, o.* FROM CUSTOMER AS c
LEFT JOIN ORDERS AS o ON c.Cust_ID = o.Cust_ID;
-- Q3. Display product details with order quantities using RIGHT JOIN.
SELECT p.*, od.Quantity FROM ORDER_DETAILS AS od
RIGHT JOIN PRODUCT AS p ON od.Product_ID = p.Product_ID;
-- Q4. Total sales (order value), average and maximum product price.
SELECT SUM(Total_Amount) AS Total_Sales FROM ORDERS;
SELECT AVG(Price) AS Average_Price, MAX(Price) AS Maximum_Price FROM PRODUCT;
-- Q5a. Products priced above average using a subquery.
SELECT * FROM PRODUCT WHERE Price > (SELECT AVG(Price) FROM PRODUCT);
-- Q5b. Create a view with customer names and order details.
CREATE VIEW Customer_Order_View AS
SELECT c.Cust_Name, o.Order_ID, o.Order_Date, o.Total_Amount, o.Order_Status
FROM CUSTOMER AS c INNER JOIN ORDERS AS o ON c.Cust_ID = o.Cust_ID;
SELECT * FROM Customer_Order_View;
-- Expected: total order value 45100; average price 8700; max 40000.
-- Actual payments received (if asked): SELECT SUM(Amount) FROM PAYMENT;
