
USE Assignmnet_02_OLTP;
GO

/*===========================================================*/
/*for the customer table*/
/*creating a table*/
CREATE TABLE dbo.Customers (
    Customer_Trx_ID varchar(50) NOT NULL PRIMARY KEY,
    Subscriber_ID varchar(50) NULL,
    Subscribe_Date date NULL,
    First_Order_Date date NULL,
    Customer_Postal_Code varchar(20) NULL,
    Customer_City varchar(100) NULL,
    Customer_Country varchar(100) NULL,
    Customer_Country_Code varchar(10) NULL,
    Age int NULL,
    Gender varchar(20) NULL
);

/*bulk insert of the data*/
BULK INSERT dbo.Customers
FROM "C:\customerlist.csv" 
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

/*confirmation of the data*/
SELECT COUNT(*) AS TotalRows FROM dbo.Customers;
SELECT TOP 20 * FROM dbo.Customers; 

/*===========================================================*/

/*table for the orders*/
CREATE TABLE dbo.Orders (
    Order_ID varchar(50) NOT NULL,
    Customer_Trx_ID varchar(50) NOT NULL,
    Order_Status varchar(30) NOT NULL,
    Order_Purchase_Timestamp datetime2(0) NOT NULL,
    Order_Approved_At datetime2(0) NULL,
    Order_Delivered_Carrier_Date datetime2(0) NULL,
    Order_Delivered_Customer_Date datetime2(0) NULL,
    Order_Estimated_Delivery_Date datetime2(0) NOT NULL,

    CONSTRAINT PK_Orders PRIMARY KEY (Order_ID)
);
GO

BULK INSERT dbo.Orders
FROM "C:\orderslist.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS TotalRows FROM dbo.Orders;
SELECT TOP 20 * FROM dbo.Orders; 

/*===========================================================*/

CREATE TABLE dbo.OrderItems (
    Order_ID varchar(50) NOT NULL,
    Order_Item_ID int NOT NULL,
    Product_ID varchar(50) NOT NULL,
    Seller_ID varchar(50) NOT NULL,
    Shipping_Limit_Date datetime2(0) NULL,
    Price decimal(10,2) NOT NULL,
    Freight_Value decimal(10,2) NOT NULL,

    CONSTRAINT PK_OrderItems PRIMARY KEY (Order_ID, Order_Item_ID)
);
GO

BULK INSERT dbo.OrderItems
FROM "C:\orderitemlist.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS TotalRows FROM dbo.OrderItems;
SELECT TOP 20 * FROM dbo.OrderItems; 

/*===========================================================*/


CREATE TABLE dbo.OrderPayments (
    Order_ID varchar(50) NOT NULL,
    Payment_Sequential int NOT NULL,
    Payment_Type varchar(30) NOT NULL,
    Payment_Installments int NOT NULL,
    Payment_Value decimal(10,2) NOT NULL,

    CONSTRAINT PK_OrderPayments PRIMARY KEY (Order_ID, Payment_Sequential)
);
GO

BULK INSERT dbo.OrderPayments
FROM "C:\orderpayments.csv" 
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

/*===========================================================*/

CREATE TABLE dbo.Sellers (
    Seller_ID varchar(50) NOT NULL,
    Seller_Name varchar(150) NULL,
    Seller_Postal_Code varchar(20) NULL,
    Seller_City varchar(100) NULL,
    Country_Code varchar(100) NULL,
    Seller_Country varchar(100) NULL,

    CONSTRAINT PK_Sellers PRIMARY KEY (Seller_ID)
);
GO

BULK INSERT dbo.Sellers
FROM "C:\sellerlist.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

/*===========================================================*/

CREATE TABLE dbo.Products (
    Product_ID varchar(50) NOT NULL,
    Product_Category_Name varchar(100) NULL,
    Product_Weight_Gr decimal(10,2) NULL,
    Product_Length_Cm decimal(10,2) NULL,
    Product_Height_Cm decimal(10,2) NULL,
    Product_Width_Cm decimal(10,2) NULL,

    CONSTRAINT PK_Products PRIMARY KEY (Product_ID)
);
GO

BULK INSERT dbo.Products
FROM "C:\products.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

/*===========================================================*/

CREATE TABLE dbo.Geolocations (
    Geo_Postal_Code varchar(20) NOT NULL,
    Geo_Lat varchar(100) NULL,
    Geo_Lon varchar(100) NULL,
    Geolocation_City varchar(100) NULL,
    Geo_Country varchar(100) NULL,

    CONSTRAINT PK_Geolocations PRIMARY KEY (Geo_Postal_Code)
);
GO

BULK INSERT dbo.Geolocations
FROM "C:\Geolocations-1.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

/*===========================================================*/

SELECT COUNT(*) AS TotalRows
FROM dbo.Customers c
LEFT JOIN dbo.Geolocations g
ON c.Customer_Postal_Code = g.Geo_Postal_Code
WHERE c.Customer_Postal_Code IS NOT NULL
  AND g.Geo_Postal_Code IS NOT NULL;

SELECT s.*
FROM dbo.Sellers s
LEFT JOIN dbo.Geolocations g
    ON s.Seller_Postal_Code = g.Geo_Postal_Code
WHERE s.Seller_Postal_Code IS NOT NULL
  AND g.Geo_Postal_Code IS NOT NULL;


  /*===========================================================*/

ALTER TABLE dbo.Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (Customer_Trx_ID)
REFERENCES dbo.Customers(Customer_Trx_ID);
GO

ALTER TABLE dbo.OrderItems
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (Order_ID)
REFERENCES dbo.Orders(Order_ID);
GO

ALTER TABLE dbo.OrderItems
ADD CONSTRAINT FK_OrderItems_Sellers
FOREIGN KEY (Seller_ID)
REFERENCES dbo.Sellers(Seller_ID);
GO

ALTER TABLE dbo.OrderItems
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (Product_ID)
REFERENCES dbo.Products(Product_ID);
GO

ALTER TABLE dbo.OrderPayments
ADD CONSTRAINT FK_OrderPayments_Orders
FOREIGN KEY (Order_ID)
REFERENCES dbo.Orders(Order_ID);
GO

ALTER TABLE dbo.Customers
ADD CONSTRAINT FK_Customers_Geolocations
FOREIGN KEY (Customer_Postal_Code)
REFERENCES dbo.Geolocations(Geo_Postal_Code);
GO

/*===========================================================*/

SELECT DISTINCT
    s.Seller_Postal_Code
FROM dbo.Sellers s
LEFT JOIN dbo.Geolocations g
    ON LTRIM(RTRIM(s.Seller_Postal_Code)) = LTRIM(RTRIM(g.Geo_Postal_Code))
WHERE s.Seller_Postal_Code IS NOT NULL
  AND LTRIM(RTRIM(s.Seller_Postal_Code)) <> ''
  AND g.Geo_Postal_Code IS NULL
ORDER BY s.Seller_Postal_Code;

SELECT TOP 50
    s.Seller_ID,
    s.Seller_Postal_Code,
    LEN(s.Seller_Postal_Code) AS SellerLen
FROM dbo.Sellers s
LEFT JOIN dbo.Geolocations g
    ON LTRIM(RTRIM(s.Seller_Postal_Code)) = LTRIM(RTRIM(g.Geo_Postal_Code))
WHERE s.Seller_Postal_Code IS NOT NULL
  AND LTRIM(RTRIM(s.Seller_Postal_Code)) <> ''
  AND g.Geo_Postal_Code IS NULL;

UPDATE dbo.Sellers
SET Seller_Postal_Code = LTRIM(RTRIM(Seller_Postal_Code))
WHERE Seller_Postal_Code IS NOT NULL;

UPDATE dbo.Geolocations
SET Geo_Postal_Code = LTRIM(RTRIM(Geo_Postal_Code))
WHERE Geo_Postal_Code IS NOT NULL;

SELECT COUNT(*) AS UnmatchedSellerPostalCodes
FROM dbo.Sellers s
LEFT JOIN dbo.Geolocations g
    ON s.Seller_Postal_Code = g.Geo_Postal_Code
WHERE s.Seller_Postal_Code IS NOT NULL
  AND s.Seller_Postal_Code <> ''
  AND g.Geo_Postal_Code IS NULL;

UPDATE s
SET Seller_Postal_Code = NULL
FROM dbo.Sellers s
LEFT JOIN dbo.Geolocations g
    ON s.Seller_Postal_Code = g.Geo_Postal_Code
WHERE s.Seller_Postal_Code IS NOT NULL
  AND s.Seller_Postal_Code <> ''
  AND g.Geo_Postal_Code IS NULL;

/*===========================================================*/

ALTER TABLE dbo.Sellers
ADD CONSTRAINT FK_Sellers_Geolocations
FOREIGN KEY (Seller_Postal_Code)
REFERENCES dbo.Geolocations(Geo_Postal_Code);
GO