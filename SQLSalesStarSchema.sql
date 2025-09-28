--Create products dimension table
CREATE TABLE psProducts(
ProductKey INT IDENTITY (1,1) PRIMARY KEY,
Name nvarchar(50),
ProductNumber nvarchar(25),
Color nvarchar(15),
SafetyStockLevel smallint,
ReorderPoint smallint,
StandardCost money,
ListPrice money,
Size nvarchar(5),
SizeUnitMeasureCode nchar(3),
WeightUnitMeasureCode nchar(3),
Weight decimal (8,2),
DaysToManufacture int,
ProductLine nchar(2),
Class nchar(2),
Style nchar(2),
ProductSubcategoryID INT,
ProductModelID INT,
SellStartDate datetime,
SellEndDate datetime,
DiscontinuedDate datetime);

INSERT INTO psProducts(Name,ProductNumber, Color,SafetyStockLevel, ReorderPoint,StandardCost,ListPrice,Size,SizeUnitMeasureCode,WeightUnitMeasureCode,Weight,DaysToManufacture, ProductLine, Class, Style, ProductSubcategoryID, ProductModelID, SellStartDate, SellEndDate, DiscontinuedDate)
SELECT Name,ProductNumber, Color,SafetyStockLevel, ReorderPoint,StandardCost,ListPrice,Size,SizeUnitMeasureCode,WeightUnitMeasureCode,Weight,DaysToManufacture, ProductLine, Class, Style, ProductSubcategoryID, ProductModelID, SellStartDate, SellEndDate, DiscontinuedDate
FROM AdventureWorks2022.Production.Product

--Create customer dimension table
CREATE TABLE psCustomer (
CustomerKey INT IDENTITY (1,1) PRIMARY KEY,
FirstName nvarchar(50),
LastName nvarchar(50),
EmailAddress nvarchar(100),
Phone nvarchar(25),
AddressLine1 nvarchar(50),
City nvarchar(50),
StateProvince nvarchar(50),
CountryRegion nvarchar(50),
PostalCode nvarchar(20));

INSERT INTO psCustomer (FirstName, LastName, EmailAddress, Phone, AddressLine1, City, StateProvince, CountryRegion, PostalCode)
SELECT c.FirstName, c.LastName, c.EmailAddress, c.Phone, c.AddressLine1, c.City, c.StateProvince, c.CountryRegion, c.PostalCode
FROM AdventureWorks2022.dbo.DimCustomer c

--Create sales person dimension table
CREATE TABLE psSalesPerson (
BusinessEntity INT IDENTITY (1,1) PRIMARY KEY,
TeritorryID INT,
SalesQuota money,
Bonus money,
CommissionPCT smallmoney,
SalesYTD money,
SalesLastYear money);

INSERT INTO psSalesPerson (TeritorryID, SalesQuota, Bonus, CommissionPCT, SalesYTD, SalesLastYear)
SELECT sp.TerritoryID, sp.SalesQuota, sp.Bonus, sp.CommissionPCT, sp.SalesYTD, sp.SalesLastYear
from AdventureWorks2022.Sales.SalesPerson sp

--Create sales teritory dimension table
CREATE TABLE psSalesTerritory (
TerritoryID INT IDENTITY (1,1) PRIMARY KEY,
Name nvarchar(50),
CountryRegionCode nvarchar(3),
GroupName nvarchar(50));

INSERT INTO psSalesTerritory (Name, CountryRegionCode, GroupName)
SELECT st.Name, st.CountryRegionCode, st.[Group]
FROM AdventureWorks2022.Sales.SalesTerritory st

--Create currency rate dimension table
CREATE TABLE psCurrencyRate (
CurrencyRateID INT IDENTITY (1,1) PRIMARY KEY,
CurrencyRateDate datetime,
FromCurrencyCode nchar (3),
ToCurrencyCode nchar(3),
AverageRate money,
EndOfDayRate money);

INSERT INTO psCurrencyRate (CurrencyRateDate, FromCurrencyCode,ToCurrencyCode,AverageRate, EndOfDayRate)
SELECT cr.CurrencyRateDate, cr.FromCurrencyCode, cr.ToCurrencyCode, cr.AverageRate, cr.EndOfDayRate
FROM AdventureWorks2022.Sales.CurrencyRate cr

--Create ship method dimension table
CREATE TABLE psShipMethod (
ShipMethodID INT IDENTITY (1,1) PRIMARY KEY,
Name nvarchar(50),
ShipBase money,
ShipRate money);

INSERT INTO psShipMethod (Name, ShipBase, ShipRate)
SELECT sm.name, sm.ShipBase, sm.ShipRate
FROM AdventureWorks2022.Purchasing.ShipMethod sm

--Create special offer dimension table
CREATE TABLE psSpecialOffer (
SpecialOffer INT IDENTITY (1,1) PRIMARY KEY,
Description nvarchar(255),
DiscountPct smallmoney,
Type nvarchar (50),
Category nvarchar(50),
StartDate datetime,
EndDate datetime,
MinQty int,
MaxQty int);

INSERT INTO psSpecialOffer (Description, DiscountPct, Type, Category, StartDate, EndDate, MinQty, MaxQty)
SELECT Description, so.DiscountPct, so.Type, so.Category, so.StartDate, so.EndDate, so.MinQty, so.MaxQty
FROM AdventureWorks2022.Sales.SpecialOffer so

--Create person address dimension table
CREATE TABLE psPersonAddress (
AddressID INT IDENTITY(1,1) PRIMARY KEY,
AddressLine1 nvarchar(60),
AddressLine2 nvarchar(60),
City nvarchar(50),
StateProvinceID int,
PostalCode nvarchar(15));

INSERT INTO psPersonAddress (AddressLine1, AddressLine2, City, StateProvinceID, PostalCode)
SELECT a.AddressLine1, a.AddressLine2, a.City, a.StateProvinceID, a.PostalCode
FROM AdventureWorks2022.Person.Address a

--Create state province dimension table
CREATE TABLE psStateProvince (
StateProvinceID INT IDENTITY(1,1) PRIMARY KEY,
StateProvinceCode nchar(3),
CountryRegionCode nchar(3),
Name nvarchar(50),
TerritoryID INT);

INSERT INTO psStateProvince (StateProvinceCode,CountryRegionCode,Name, TerritoryID)
SELECT sp.StateProvinceCode, sp.CountryRegionCode, sp.Name, sp.TerritoryID
FROM AdventureWorks2022.Person.StateProvince sp

--Create date dimensio table
CREATE TABLE psDimDate (
    DateKey INT PRIMARY KEY,         -- e.g., 20250913 for Sept 13, 2025
    FullDate DATE NOT NULL,          -- actual date
    DayOfMonth TINYINT,              -- 1 - 31
    DayName NVARCHAR(20),            -- Monday, Tuesday...
    DayOfWeek TINYINT,               -- 1 = Sunday, 2 = Monday...
    WeekOfYear TINYINT,              -- 1 - 53
    MonthName NVARCHAR(20),          -- January, February...
    MonthOfYear TINYINT,             -- 1 - 12
    Quarter TINYINT,                 -- 1 - 4
    Year INT,
    FiscalMonth TINYINT,
    FiscalQuarter TINYINT,
    FiscalYear INT,
    IsWeekend BIT
);

;WITH DateSequence AS
(
    SELECT CAST('2000-01-01' AS DATE) AS DateValue
    UNION ALL
    SELECT DATEADD(DAY, 1, DateValue)
    FROM DateSequence
    WHERE DateValue < '2030-12-31'
)
INSERT INTO psDimDate
(
    DateKey, FullDate, DayOfMonth, DayName, DayOfWeek,
    WeekOfYear, MonthName, MonthOfYear, Quarter, Year,
    FiscalMonth, FiscalQuarter, FiscalYear, IsWeekend
)
SELECT
    CONVERT(INT, FORMAT(DateValue, 'yyyyMMdd')) AS DateKey,
    DateValue AS FullDate,
    DAY(DateValue) AS DayOfMonth,
    DATENAME(WEEKDAY, DateValue) AS DayName,
    DATEPART(WEEKDAY, DateValue) AS DayOfWeek,
    DATEPART(WEEK, DateValue) AS WeekOfYear,
    DATENAME(MONTH, DateValue) AS MonthName,
    MONTH(DateValue) AS MonthOfYear,
    DATEPART(QUARTER, DateValue) AS Quarter,
    YEAR(DateValue) AS Year,
    -- Example: Fiscal year starts in July
    ((MONTH(DateValue)+5) % 12) + 1 AS FiscalMonth,
    ((DATEPART(QUARTER, DATEADD(MONTH,-6,DateValue))) ) AS FiscalQuarter,
    CASE WHEN MONTH(DateValue) >= 7 THEN YEAR(DateValue)+1 ELSE YEAR(DateValue) END AS FiscalYear,
    CASE WHEN DATENAME(WEEKDAY, DateValue) IN ('Saturday','Sunday') THEN 1 ELSE 0 END AS IsWeekend
FROM DateSequence
OPTION (MAXRECURSION 0);

-- Create fact table
CREATE TABLE psFactSalesDetail (
    SalesOrderDetailID INT NOT NULL,

    -- Foreign keys
    ProductKey INT NOT NULL,
    CustomerKey INT NOT NULL,
    SalesPersonID INT NULL,
    TerritoryID INT NULL,
    CurrencyRateID INT NULL,
    BillToAddressID INT NULL,
    ShipToAddressID INT NULL,
    CreditCardID INT NULL,
    SpecialOfferID INT NULL,
    OrderDateKey INT NOT NULL,
    DueDateKey INT NOT NULL,
    ShipDateKey INT NULL,

    -- Measures
    OrderQty INT NOT NULL,
    UnitPrice MONEY NOT NULL,
    UnitPriceDiscount FLOAT NOT NULL,
    DiscountAmount AS (OrderQty * UnitPrice * UnitPriceDiscount) PERSISTED,
    LineTotal MONEY NOT NULL,

    -- Surrogate key
    FactSalesDetailKey INT IDENTITY(1,1) PRIMARY KEY
);

-- Populate fact table
INSERT INTO psFactSalesDetail (
    SalesOrderDetailID, ProductKey, CustomerKey,
    SalesPersonID, TerritoryID, CurrencyRateID,
    BillToAddressID, ShipToAddressID, CreditCardID, SpecialOfferID,
    OrderDateKey, DueDateKey, ShipDateKey,
    OrderQty, UnitPrice, UnitPriceDiscount, LineTotal
)
SELECT
    sod.SalesOrderDetailID,
    sod.ProductID,
    soh.CustomerID,
    soh.SalesPersonID,
    soh.TerritoryID,
    soh.CurrencyRateID,
    soh.BillToAddressID,
    soh.ShipToAddressID,
    soh.CreditCardID,
    sod.SpecialOfferID,

    CONVERT(INT, FORMAT(soh.OrderDate, 'yyyyMMdd')) AS OrderDateKey,
    CONVERT(INT, FORMAT(soh.DueDate, 'yyyyMMdd')) AS DueDateKey,
    CONVERT(INT, FORMAT(soh.ShipDate, 'yyyyMMdd')) AS ShipDateKey,

    sod.OrderQty,
    sod.UnitPrice,
    sod.UnitPriceDiscount,
    sod.LineTotal
FROM AdventureWorks2022.Sales.SalesOrderDetail sod
JOIN AdventureWorks2022.Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID;
