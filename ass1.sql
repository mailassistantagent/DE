-- Assignment 1: Automobile service center (MySQL 8.x)
-- Manage customers, vehicles, mechanics, services and bills.
-- Q1. Create VehicleServiceDB and all five tables with constraints.
CREATE DATABASE VehicleServiceDB;
USE VehicleServiceDB;

CREATE TABLE CUSTOMER(
    Cust_ID INT PRIMARY KEY,
    Cust_Name VARCHAR(50) NOT NULL,
    Mobile_No VARCHAR(10),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(30)
);
CREATE TABLE VEHICLE(
    Vehicle_ID INT PRIMARY KEY,
    Cust_ID INT NOT NULL,
    Vehicle_Number VARCHAR(15) NOT NULL,
    Brand VARCHAR(30), Model VARCHAR(30), Fuel_Type VARCHAR(20),
    FOREIGN KEY(Cust_ID) REFERENCES CUSTOMER(Cust_ID)
);
CREATE TABLE MECHANIC(
    Mechanic_ID INT PRIMARY KEY,
    Mechanic_Name VARCHAR(50), Specialization VARCHAR(50),
    Salary DECIMAL(10,2) CHECK(Salary > 0), Contact_No VARCHAR(10)
);
CREATE TABLE SERVICE(
    Service_ID INT PRIMARY KEY,
    Vehicle_ID INT NOT NULL, Mechanic_ID INT NOT NULL,
    Service_Date DATE, Service_Type VARCHAR(50),
    Service_Cost DECIMAL(10,2) CHECK(Service_Cost >= 0),
    FOREIGN KEY(Vehicle_ID) REFERENCES VEHICLE(Vehicle_ID),
    FOREIGN KEY(Mechanic_ID) REFERENCES MECHANIC(Mechanic_ID)
);
CREATE TABLE BILL(
    Bill_ID INT PRIMARY KEY,
    Service_ID INT NOT NULL, Bill_Date DATE,
    Total_Amount DECIMAL(10,2) CHECK(Total_Amount >= 0),
    Payment_Status VARCHAR(20) DEFAULT 'Pending',
    CONSTRAINT fk_bill_service FOREIGN KEY(Service_ID)
        REFERENCES SERVICE(Service_ID)
);

-- Q2a. Add Address to CUSTOMER.
ALTER TABLE CUSTOMER ADD Address VARCHAR(100);
-- Q2b. Modify the size of Vehicle_Number.
ALTER TABLE VEHICLE MODIFY Vehicle_Number VARCHAR(25) NOT NULL;
-- Q2c. Add Experience to MECHANIC.
ALTER TABLE MECHANIC ADD Experience INT;

-- Q3. Insert at least five records into each table.
INSERT INTO CUSTOMER VALUES
(1,'Yash','9876543210','yash@example.com','Pune','Akurdi'),
(2,'Om','9876543211','om@example.com','Mumbai','Dadar'),
(3,'Rahul','9876543212','rahul@example.com','Nashik','MG Road'),
(4,'Amit','9876543213','amit@example.com','Pune','Nigdi'),
(5,'Rohan','9876543214','rohan@example.com','Nagpur','Civil Lines');
INSERT INTO VEHICLE VALUES
(101,1,'MH14AB1234','Tata','Nexon','Petrol'),
(102,2,'MH01AB1234','Hyundai','Creta','Diesel'),
(103,3,'MH15AB1234','Tata','Punch','Petrol'),
(104,4,'MH14CD1234','Maruti','Swift','Petrol'),
(105,5,'MH31AB1234','Honda','City','Petrol');
INSERT INTO MECHANIC VALUES
(201,'Raj','Engine',35000,'9000000001',5),
(202,'Sam','Electrical',28000,'9000000002',3),
(203,'Vijay','Brakes',40000,'9000000003',8),
(204,'Ajay','General',25000,'9000000004',2),
(205,'Ravi','Transmission',45000,'9000000005',10);
INSERT INTO SERVICE VALUES
(301,101,201,CURDATE(),'Engine Repair',5000),
(302,102,202,CURDATE(),'Electrical Repair',2000),
(303,103,203,CURDATE(),'Brake Repair',3000),
(304,104,204,CURDATE(),'Oil Change',1500),
(305,105,205,CURDATE(),'General Service',4000);
INSERT INTO BILL VALUES
(401,301,CURDATE(),5000,'Paid'),
(402,302,CURDATE(),2000,'Pending'),
(403,303,CURDATE(),3000,'Paid'),
(404,304,CURDATE(),1500,'Pending'),
(405,305,CURDATE(),4000,'Paid');
-- Q3a. Update salary of a mechanic.
UPDATE MECHANIC SET Salary = 38000 WHERE Mechanic_ID = 201;
-- Q3b. Update mobile number of a customer.
UPDATE CUSTOMER SET Mobile_No = '9999999999' WHERE Cust_ID = 1;

-- Q4a. Display all vehicles.
SELECT * FROM VEHICLE;
-- Q4b. Display vehicles of a particular brand.
SELECT * FROM VEHICLE WHERE Brand = 'Tata';
-- Q4c. Display mechanics with salary greater than 30000.
SELECT * FROM MECHANIC WHERE Salary > 30000;
-- Q4d. Delete a particular bill.
DELETE FROM BILL WHERE Bill_ID = 401;

-- Q5a. Create index on Vehicle_Number.
CREATE INDEX idx_vehicle ON VEHICLE(Vehicle_Number);
SHOW INDEX FROM VEHICLE;
-- Q5b. Truncate SERVICE. Direct TRUNCATE is blocked by BILL's FK.
-- Only for the disposable practical database: this also deletes remaining bills.
-- BILL has no dependent tables in this schema, so it can be truncated first.
TRUNCATE TABLE BILL;
ALTER TABLE BILL DROP FOREIGN KEY fk_bill_service;
TRUNCATE TABLE SERVICE;
ALTER TABLE BILL ADD CONSTRAINT fk_bill_service
    FOREIGN KEY(Service_ID) REFERENCES SERVICE(Service_ID);
-- Q5c. Drop index.
DROP INDEX idx_vehicle ON VEHICLE;
