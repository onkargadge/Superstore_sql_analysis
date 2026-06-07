-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS superstore_db;
USE superstore_db;

-- Step 2: Create Table
CREATE TABLE IF NOT EXISTS superstore (
    Row_ID        INT PRIMARY KEY,
    Order_ID      VARCHAR(20),
    Order_Date    DATE,
    Ship_Date     DATE,
    Ship_Mode     VARCHAR(20),
    Customer_ID   VARCHAR(20),
    Customer_Name VARCHAR(50),
    Segment       VARCHAR(20),
    Country       VARCHAR(50),
    City          VARCHAR(50),
    State         VARCHAR(50),
    Postal_Code   INT,
    Region        VARCHAR(20),
    Product_ID    VARCHAR(20),
    Category      VARCHAR(30),
    Sub_Category  VARCHAR(30),
    Product_Name  VARCHAR(150),
    Sales         DECIMAL(10,2),
    Quantity      INT,
    Discount      DECIMAL(4,2),
    Profit        DECIMAL(10,2)
);

-- Step 3: Verify
SELECT COUNT(*) AS Total_Rows FROM superstore;

