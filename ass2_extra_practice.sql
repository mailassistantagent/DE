-- Additional practice: run after Assignment 2 on the sample database.
USE ShoppingDB;
-- 1. Display distinct cities.
SELECT DISTINCT City FROM CUSTOMER;
-- 2. Names starting with A.
SELECT * FROM CUSTOMER WHERE Cust_Name LIKE 'A%';
-- 3. Names ending with A.
SELECT * FROM CUSTOMER WHERE Cust_Name LIKE '%A';
-- 4. Products priced between 500 and 2000.
SELECT * FROM PRODUCT WHERE Price BETWEEN 500 AND 2000;
-- 5. Customers belonging to Pune or Mumbai.
SELECT * FROM CUSTOMER WHERE City IN ('Pune','Mumbai');
-- 6. Top three expensive products.
SELECT * FROM PRODUCT ORDER BY Price DESC LIMIT 3;
-- 7. Three cheapest products.
SELECT * FROM PRODUCT ORDER BY Price ASC LIMIT 3;
-- 8. Number of products.
SELECT COUNT(*) FROM PRODUCT;
-- 9. Number of products in each category.
SELECT Category, COUNT(*) FROM PRODUCT GROUP BY Category;
-- 10. Average price per category.
SELECT Category, AVG(Price) FROM PRODUCT GROUP BY Category;
-- 11. Categories having more than two products.
SELECT Category, COUNT(*) FROM PRODUCT GROUP BY Category HAVING COUNT(*) > 2;
-- 12. Categories with average price above 2000.
SELECT Category, AVG(Price) FROM PRODUCT GROUP BY Category HAVING AVG(Price) > 2000;
-- 13. Customers with no orders.
SELECT c.* FROM CUSTOMER c LEFT JOIN ORDERS o ON c.Cust_ID = o.Cust_ID
WHERE o.Order_ID IS NULL;
-- 14. Products never ordered.
SELECT p.* FROM PRODUCT p LEFT JOIN ORDER_DETAILS od ON p.Product_ID = od.Product_ID
WHERE od.OrderDetail_ID IS NULL;
-- 15. Three-table join: customer name, order ID and payment mode.
SELECT c.Cust_Name,o.Order_ID,p.Payment_Mode FROM CUSTOMER c
JOIN ORDERS o ON c.Cust_ID=o.Cust_ID JOIN PAYMENT p ON o.Order_ID=p.Order_ID;
-- 16. Four-table join: customer names and ordered products.
SELECT c.Cust_Name,p.Product_Name FROM CUSTOMER c
JOIN ORDERS o ON c.Cust_ID=o.Cust_ID
JOIN ORDER_DETAILS od ON o.Order_ID=od.Order_ID
JOIN PRODUCT p ON od.Product_ID=p.Product_ID;
-- 17. Most expensive products.
SELECT * FROM PRODUCT WHERE Price=(SELECT MAX(Price) FROM PRODUCT);
-- 18. Second-highest distinct price.
SELECT MAX(Price) FROM PRODUCT WHERE Price < (SELECT MAX(Price) FROM PRODUCT);
-- 19. Customers who placed orders using a subquery.
SELECT * FROM CUSTOMER WHERE Cust_ID IN (SELECT Cust_ID FROM ORDERS);
-- 20. Total order amount by customer.
SELECT Cust_ID,SUM(Total_Amount) FROM ORDERS GROUP BY Cust_ID;
-- 21. Customers who placed more than one order.
SELECT Cust_ID,COUNT(*) FROM ORDERS GROUP BY Cust_ID HAVING COUNT(*) > 1;
-- 22. Order count for every customer, including zero.
SELECT c.Cust_ID,c.Cust_Name,COUNT(o.Order_ID) FROM CUSTOMER c
LEFT JOIN ORDERS o ON c.Cust_ID=o.Cust_ID GROUP BY c.Cust_ID,c.Cust_Name;
-- 23. Total ordered quantity by product.
SELECT p.Product_ID,p.Product_Name,SUM(od.Quantity) FROM PRODUCT p
JOIN ORDER_DETAILS od ON p.Product_ID=od.Product_ID GROUP BY p.Product_ID,p.Product_Name;
-- 24. FULL OUTER JOIN emulation in MySQL.
SELECT c.Cust_Name,o.Order_ID FROM CUSTOMER c LEFT JOIN ORDERS o ON c.Cust_ID=o.Cust_ID
UNION ALL
SELECT c.Cust_Name,o.Order_ID FROM CUSTOMER c RIGHT JOIN ORDERS o ON c.Cust_ID=o.Cust_ID
WHERE c.Cust_ID IS NULL;
-- 25. Increase all product prices by 15%.
-- For practice only; Workbench safe-update mode may reject unrestricted UPDATE.
UPDATE PRODUCT SET Price=Price*1.15;
-- 26. Decrease electronics prices by 10%.
UPDATE PRODUCT SET Price=Price*0.90 WHERE Category='Electronics';
-- 27. Add a column.
ALTER TABLE CUSTOMER ADD Address VARCHAR(100);
-- 28. Modify column size.
ALTER TABLE CUSTOMER MODIFY Address VARCHAR(200);
-- 29. Rename a column.
ALTER TABLE CUSTOMER RENAME COLUMN Address TO Residential_Address;
-- 30. Drop a column.
ALTER TABLE CUSTOMER DROP COLUMN Residential_Address;
-- 31. Add unique constraint.
ALTER TABLE CUSTOMER ADD UNIQUE(Mobile_No);
-- 32. Create index.
CREATE INDEX idx_product ON PRODUCT(Product_Name);
-- 33. Drop index.
DROP INDEX idx_product ON PRODUCT;
-- 34. Create a view.
CREATE VIEW Expensive_Products AS SELECT * FROM PRODUCT WHERE Price>10000;
-- 35. Display a view.
SELECT * FROM Expensive_Products;
-- 36. Drop a view.
DROP VIEW Expensive_Products;
