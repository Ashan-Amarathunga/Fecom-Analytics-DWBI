

USE Assignmnet_02_OLTP_DW;
GO

CREATE TABLE dbo.DimDate (
    DateKey int NOT NULL PRIMARY KEY,              -- yyyymmdd
    FullDate date NOT NULL,
    DayNumber int NOT NULL,
    MonthNumber int NOT NULL,
    MonthName varchar(20) NOT NULL,
    QuarterNumber int NOT NULL,
    YearNumber int NOT NULL,
    WeekNumber int NOT NULL
);
GO


CREATE TABLE dbo.DimCustomer (
    CustomerKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Customer_Trx_ID varchar(50) NOT NULL,          -- business key
    Subscriber_ID varchar(50) NULL,
    Subscribe_Date date NULL,
    First_Order_Date date NULL,
    Customer_Postal_Code varchar(20) NULL,
    Customer_City varchar(100) NULL,
    Customer_Country varchar(100) NULL,
    Customer_Country_Code varchar(10) NULL,
    Age int NULL,
    Gender varchar(20) NULL,

    EffectiveFromDate date NOT NULL,
    EffectiveToDate date NOT NULL,
    IsCurrent bit NOT NULL
);
GO


CREATE TABLE dbo.DimSeller (
    SellerKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Seller_ID varchar(50) NOT NULL,
    Seller_Name varchar(150) NULL,
    Seller_Postal_Code varchar(20) NULL,
    Seller_City varchar(100) NULL,
    Country_Code varchar(100) NULL,
    Seller_Country varchar(100) NULL
);
GO


CREATE TABLE dbo.DimProduct (
    ProductKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Product_ID varchar(50) NOT NULL,
    Product_Category_Name varchar(100) NULL,
    Product_Weight_Gr decimal(10,2) NULL,
    Product_Length_Cm decimal(10,2) NULL,
    Product_Height_Cm decimal(10,2) NULL,
    Product_Width_Cm decimal(10,2) NULL
);
GO

CREATE TABLE dbo.DimLocation (
    LocationKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Geo_Postal_Code varchar(20) NOT NULL,
    Geo_Lat varchar(100) NULL,
    Geo_Lon varchar(100) NULL,
    Geolocation_City varchar(100) NULL,
    Geo_Country varchar(100) NULL
);
GO

CREATE TABLE dbo.DimOrderStatus (
    OrderStatusKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Order_Status varchar(30) NOT NULL
);
GO

CREATE TABLE dbo.DimPayment (
    PaymentKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Payment_Type varchar(30) NOT NULL,
    Payment_Installments int NOT NULL
);
GO

CREATE TABLE dbo.FactOrderItems (
    FactOrderItemKey bigint IDENTITY(1,1) NOT NULL PRIMARY KEY,

    Order_ID varchar(50) NOT NULL,
    Order_Item_ID int NOT NULL,

    OrderDateKey int NOT NULL,
    ApprovedDateKey int NULL,
    DeliveredDateKey int NULL,
    EstimatedDeliveryDateKey int NULL,

    CustomerKey int NOT NULL,
    SellerKey int NOT NULL,
    ProductKey int NOT NULL,
    LocationKey int NULL,
    OrderStatusKey int NOT NULL,
    PaymentKey int NULL,

    Sales_Amount decimal(10,2) NOT NULL,
    Freight_Amount decimal(10,2) NOT NULL,
    Item_Count int NOT NULL,
    Delivery_Days int NULL,
    Estimated_Delivery_Days int NULL
);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimDate_Order
FOREIGN KEY (OrderDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimDate_Approved
FOREIGN KEY (ApprovedDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimDate_Delivered
FOREIGN KEY (DeliveredDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimDate_Estimated
FOREIGN KEY (EstimatedDeliveryDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimCustomer
FOREIGN KEY (CustomerKey) REFERENCES dbo.DimCustomer(CustomerKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimSeller
FOREIGN KEY (SellerKey) REFERENCES dbo.DimSeller(SellerKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimProduct
FOREIGN KEY (ProductKey) REFERENCES dbo.DimProduct(ProductKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimLocation
FOREIGN KEY (LocationKey) REFERENCES dbo.DimLocation(LocationKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimOrderStatus
FOREIGN KEY (OrderStatusKey) REFERENCES dbo.DimOrderStatus(OrderStatusKey);
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_DimPayment
FOREIGN KEY (PaymentKey) REFERENCES dbo.DimPayment(PaymentKey);
GO


INSERT INTO dbo.DimCustomer (
    Customer_Trx_ID,
    Subscriber_ID,
    Subscribe_Date,
    First_Order_Date,
    Customer_Postal_Code,
    Customer_City,
    Customer_Country,
    Customer_Country_Code,
    Age,
    Gender,
    EffectiveFromDate,
    EffectiveToDate,
    IsCurrent
)
SELECT
    c.Customer_Trx_ID,
    c.Subscriber_ID,
    c.Subscribe_Date,
    c.First_Order_Date,
    c.Customer_Postal_Code,
    c.Customer_City,
    c.Customer_Country,
    c.Customer_Country_Code,
    c.Age,
    c.Gender,
    CAST(GETDATE() AS date) AS EffectiveFromDate,
    '9999-12-31' AS EffectiveToDate,
    1 AS IsCurrent
FROM Assignmnet_02_OLTP.dbo.Customers c;
GO


INSERT INTO dbo.DimSeller (
    Seller_ID,
    Seller_Name,
    Seller_Postal_Code,
    Seller_City,
    Country_Code,
    Seller_Country
)
SELECT
    Seller_ID,
    Seller_Name,
    Seller_Postal_Code,
    Seller_City,
    Country_Code,
    Seller_Country
FROM Assignmnet_02_OLTP.dbo.Sellers;
GO

INSERT INTO dbo.DimProduct (
    Product_ID,
    Product_Category_Name,
    Product_Weight_Gr,
    Product_Length_Cm,
    Product_Height_Cm,
    Product_Width_Cm
)
SELECT
    Product_ID,
    Product_Category_Name,
    Product_Weight_Gr,
    Product_Length_Cm,
    Product_Height_Cm,
    Product_Width_Cm
FROM Assignmnet_02_OLTP.dbo.Products;
GO

INSERT INTO dbo.DimLocation (
    Geo_Postal_Code,
    Geo_Lat,
    Geo_Lon,
    Geolocation_City,
    Geo_Country
)
SELECT
    Geo_Postal_Code,
    Geo_Lat,
    Geo_Lon,
    Geolocation_City,
    Geo_Country
FROM Assignmnet_02_OLTP.dbo.Geolocations;
GO

INSERT INTO dbo.DimOrderStatus (Order_Status)
SELECT DISTINCT Order_Status
FROM Assignmnet_02_OLTP.dbo.Orders;
GO

INSERT INTO dbo.DimPayment (
    Payment_Type,
    Payment_Installments
)
SELECT DISTINCT
    Payment_Type,
    Payment_Installments
FROM Assignmnet_02_OLTP.dbo.OrderPayments;
GO


INSERT INTO dbo.DimDate (
    DateKey,
    FullDate,
    DayNumber,
    MonthNumber,
    MonthName,
    QuarterNumber,
    YearNumber,
    WeekNumber
)
SELECT DISTINCT
    CAST(CONVERT(char(8), d.FullDate, 112) AS int) AS DateKey,
    d.FullDate,
    DAY(d.FullDate),
    MONTH(d.FullDate),
    DATENAME(MONTH, d.FullDate),
    DATEPART(QUARTER, d.FullDate),
    YEAR(d.FullDate),
    DATEPART(WEEK, d.FullDate)
FROM (
    SELECT CAST(Order_Purchase_Timestamp AS date) AS FullDate
    FROM Assignmnet_02_OLTP.dbo.Orders
    UNION
    SELECT CAST(Order_Approved_At AS date)
    FROM Assignmnet_02_OLTP.dbo.Orders
    WHERE Order_Approved_At IS NOT NULL
    UNION
    SELECT CAST(Order_Delivered_Customer_Date AS date)
    FROM Assignmnet_02_OLTP.dbo.Orders
    WHERE Order_Delivered_Customer_Date IS NOT NULL
    UNION
    SELECT CAST(Order_Estimated_Delivery_Date AS date)
    FROM Assignmnet_02_OLTP.dbo.Orders
) d;
GO

INSERT INTO dbo.FactOrderItems (
    Order_ID,
    Order_Item_ID,
    OrderDateKey,
    ApprovedDateKey,
    DeliveredDateKey,
    EstimatedDeliveryDateKey,
    CustomerKey,
    SellerKey,
    ProductKey,
    LocationKey,
    OrderStatusKey,
    PaymentKey,
    Sales_Amount,
    Freight_Amount,
    Item_Count,
    Delivery_Days,
    Estimated_Delivery_Days
)
SELECT
    oi.Order_ID,
    oi.Order_Item_ID,

    CAST(CONVERT(char(8), CAST(o.Order_Purchase_Timestamp AS date), 112) AS int) AS OrderDateKey,
    CASE WHEN o.Order_Approved_At IS NOT NULL
        THEN CAST(CONVERT(char(8), CAST(o.Order_Approved_At AS date), 112) AS int)
        ELSE NULL END AS ApprovedDateKey,
    CASE WHEN o.Order_Delivered_Customer_Date IS NOT NULL
        THEN CAST(CONVERT(char(8), CAST(o.Order_Delivered_Customer_Date AS date), 112) AS int)
        ELSE NULL END AS DeliveredDateKey,
    CAST(CONVERT(char(8), CAST(o.Order_Estimated_Delivery_Date AS date), 112) AS int) AS EstimatedDeliveryDateKey,

    dc.CustomerKey,
    ds.SellerKey,
    dp.ProductKey,
    dl.LocationKey,
    dos.OrderStatusKey,
    pay.PaymentKey,

    oi.Price AS Sales_Amount,
    oi.Freight_Value AS Freight_Amount,
    1 AS Item_Count,
    CASE 
        WHEN o.Order_Delivered_Customer_Date IS NOT NULL
        THEN DATEDIFF(DAY, CAST(o.Order_Purchase_Timestamp AS date), CAST(o.Order_Delivered_Customer_Date AS date))
        ELSE NULL
    END AS Delivery_Days,
    DATEDIFF(DAY, CAST(o.Order_Purchase_Timestamp AS date), CAST(o.Order_Estimated_Delivery_Date AS date)) AS Estimated_Delivery_Days

FROM Assignmnet_02_OLTP.dbo.OrderItems oi
INNER JOIN Assignmnet_02_OLTP.dbo.Orders o
    ON oi.Order_ID = o.Order_ID
INNER JOIN dbo.DimCustomer dc
    ON o.Customer_Trx_ID = dc.Customer_Trx_ID
   AND dc.IsCurrent = 1
INNER JOIN dbo.DimSeller ds
    ON oi.Seller_ID = ds.Seller_ID
INNER JOIN dbo.DimProduct dp
    ON oi.Product_ID = dp.Product_ID
LEFT JOIN dbo.DimLocation dl
    ON dl.Geo_Postal_Code = (
        SELECT TOP 1 s.Seller_Postal_Code
        FROM Assignmnet_02_OLTP.dbo.Sellers s
        WHERE s.Seller_ID = oi.Seller_ID
    )
INNER JOIN dbo.DimOrderStatus dos
    ON o.Order_Status = dos.Order_Status
LEFT JOIN (
    SELECT op.Order_ID, MIN(p.PaymentKey) AS PaymentKey
    FROM Assignmnet_02_OLTP.dbo.OrderPayments op
    INNER JOIN dbo.DimPayment p
        ON op.Payment_Type = p.Payment_Type
       AND op.Payment_Installments = p.Payment_Installments
    GROUP BY op.Order_ID
) pay
    ON oi.Order_ID = pay.Order_ID;
GO




SELECT COUNT(*) AS DimCustomerCount FROM dbo.DimCustomer;
SELECT COUNT(*) AS DimSellerCount FROM dbo.DimSeller;
SELECT COUNT(*) AS DimProductCount FROM dbo.DimProduct;
SELECT COUNT(*) AS DimLocationCount FROM dbo.DimLocation;
SELECT COUNT(*) AS DimOrderStatusCount FROM dbo.DimOrderStatus;
SELECT COUNT(*) AS DimPaymentCount FROM dbo.DimPayment;
SELECT COUNT(*) AS DimDateCount FROM dbo.DimDate;
SELECT COUNT(*) AS FactOrderItemsCount FROM dbo.FactOrderItems;

SELECT TOP 20 * FROM dbo.FactOrderItems;



