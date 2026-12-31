/*
-- FROM raw_sales_data;UPDATE raw_sales_data SET email = 'not_provided@gmail.com' WHERE email is NULL;
-- DELETE FRPOM raw_sales_data WHERE Order_ID NOT IN (SELECT MIN(Order_iD) FROM raw_sales_date GROUP BY Customer_Name, Email);
-- UPDATE raw_sales_data SET Order_Date = STR_TO_DATE(Order_Date, %m%d%Y);


SELECT *
FROM raw_sales_data;*/
/*
CREATE TABLE orders (
    Order_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) text,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) INT,
    Product_Category VARCHAR(50) text,
    Order_Date text,
    Revenue DECIMAL(10,2) INT,
    Discount DECIMAL(5,2) INT
);*/

CREATE TABLE company (
	Order_Id INT PRIMARY KEY,  
    Customer_Name VARCHAR(100) NOT NULL,  
    Email VARCHAR(100),  
    Phone VARCHAR(15),   
    Product_Category VARCHAR(50) NOT NULL,  
    Order_Date text,  
    Revenue DECIMAL(10, 2) NOT NULL,  
    Discount DECIMAL(5, 2)
);

SELECT *
FROM company;

INSERT INTO company (Order_ID, Customer_Name, Email, Phone, Product_Category, Order_Date, Revenue, Discount)  
VALUES  
    (101, 'John Doe', 'john@email.com', '9876543210', 'Electronics', '2023-12-31', 1200.00, 10.00),  
    (102, 'Alice Smith', NULL, '9898989898', 'Clothing', '2024-01-05', 500.00, NULL),  
    (103, 'Bob Miller', 'bob@email.com', NULL, 'Electronics', '2024-01-12', 3000.00, 20.00),  
    (104, 'John Doe', 'john@email.com', '9876543210', 'Electronics', '2023-12-31', 1200.00, 10.00),  
    (105, 'David White', 'david@email.com', '9123456789', 'Furniture', '2024-02-15', 2500.00, 15.00),  
    (106, 'Emma Brown', 'emma@email.com', '9234567890', 'Clothing', '2024-03-08', 700.00, 5.00),  
    (107, 'Chris Green', NULL, '9345678901', 'Furniture', '2024-04-10', 1800.00, 25.00),  
    (108, 'Alice Smith', 'alice@email.com', NULL, 'Clothing', '2024-03-08', 500.00, NULL);

SELECT *
FROM company;

CREATE TABLE company_orders
LIKE company;

SELECT *
FROM company_orders;

INSERT company_orders
SELECT *
FROM company;

SELECT *
FROM company_orders;
/*
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY Customer_Name, Email, Phone, Product_Category, Order_Date, Revenue, Discount ) as row_num  
FROM clean_orders;

WITH duplicate_cte AS
(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY Customer_Name, Email, Phone, Product_Category, Order_Date, Revenue, Discount ) AS row_num  
FROM clean_orders
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;
*/
-- To find missing_values
SELECT *
FROM company_orders 
WHERE Email is NULL OR Phone is NULL OR Discount IS NULL;

-- To handle missing values.

UPDATE company_orders
SET Phone = '0000000000'
WHERE Phone IS NULL;

UPDATE company_orders
SET Discount = '0.00'
WHERE Discount IS NULL;

SELECT *
FROM company_orders;

UPDATE company_orders
SET Email = 'not_provided'
WHERE Email IS NULL;

SELECT *
FROM company_orders;
/*
-- To count the duplicate value.

SELECT Customer_name, Email, COUNT(*) 
FROM company_orders 
GROUP BY Customer_name, Email 
HAVING COUNT(*) > 1;

-- Delete Duplicate values.

DELETE FROM company_orders
WHERE Order_Id NOT IN (
	SELECT MIN(Order_Id)
	FROM modern
    GROUP BY Customer_name, Email
);
*/

WITH duplicate_cte AS
(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY Customer_Name, Email) AS row_num  
FROM company_orders
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;


SELECT *
FROM company_orders;

CREATE TABLE `company_orders2` (
  `Order_Id` int NOT NULL,
  `Customer_Name` varchar(100) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Product_Category` varchar(50) NOT NULL,
  `Order_Date` text,
  `Revenue` decimal(10,2) NOT NULL,
  `Discount` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`Order_Id`),
  row_num INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM company_orders2;

INSERT INTO company_orders2
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY Customer_Name, Email, Phone, Product_Category, Order_Date, Revenue, Discount) AS row_num  
FROM company_orders;

SELECT *
FROM company_orders2
WHERE row_num > 1;

DELETE 
FROM company_orders2
WHERE row_num > 1; 

SELECT *
FROM company_orders2

SELECT Order_Id,
	CASE
		WHEN phone = '0000000000' THEN 'No Phone'
        WHEN LENGTH(Phone) < 10 THEN 'Invalid format'
        ELSE 'Valid Phone'
	END AS phone_category
FROM company_Orders;

ALTER TABLE company_orders2
DROP COLUMN row_num;

SELECT *
FROM company_orders2;

SELECT Product_Category, SUM(Revenue) AS Total_Revenue
FROM company_orders2
GROUP BY Product_category;

SELECT Product_Category, Avg(Discount) AS Avg_Discount
FROM company_orders2
GROUP BY Product_category;

ALTER TABLE company_orders2
MODIFY Order_Date Date;
UPDATE company_orders2
SET Order_Date = str_to_date(Order_Date,"%Y-%m-%d");

SELECT Order_Id, Customer_Name, EXTRACT(MONTH FROM Order_Date) as Month_Date 
FROM company_orders2;

SELECT Customer_Name, 
Order_Date, 
EXTRACT(MONTH FROM Order_Date) as Month_Date, 
Product_Category, Revenue, Discount, 
SUM(Revenue) AS Total_Revenue, Avg(Discount) AS Avg_Discount, SUM(Revenue) AS Total_Sales    
FROM company_orders2
GROUP BY Customer_Name, Order_Date, Month_Date, Product_Category, Revenue, Discount;

ALTER TABLE company_orders2
ADD Total_Revenue decimal(5,2);

ALTER TABLE company_orders2
ADD Avg_Discount decimal(5,2);

ALTER TABLE company_orders2
ADD Month_Date date;

CREATE TABLE company_orders3
LIKE company_orders2;


ALTER TABLE company_orders2
ADD Total_Revenue decimal(5,2);

ALTER TABLE company_orders2
ADD Avg_Discount decimal(5,2);

ALTER TABLE company_orders2
DROP COLUMN Month_Date;

ALTER TABLE company_orders2
DROP COLUMN Avg_Discount;

ALTER TABLE company_orders2
DROP COLUMN Total_Revenue;

ALTER TABLE company_orders2
DROP COLUMN Total_sales;
SELECT *
FROM company_orders2;