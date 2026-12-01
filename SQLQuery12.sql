create database Market_Data;

select * 
from dbo.[Product Master];

select DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Product Master'
AND COLUMN_NAME = 'Unit_Price_INR';

update dbo.[Product Master]
set Unit_Price_INR = REPLACE(

replace(Unit_Price_INR, '?', ' '),
                        '' ,' '
                        );



select * from dbo.[Product Master];
 
select * from dbo.[Forcast & Actual]

select * from [dbo].[Purchase order ];

select * from [dbo].[Sales Transactions Data]

select * from dbo.Alerts

select * from [dbo].[SKU Unit]

select * from [dbo].[Promotions]

select * from [dbo].[Model Perfomance]

select * from [dbo].[Region Unit] 

select * from [dbo].[Inventory Level]











select * from [dbo].[Sales Transactions Data]


select * from [dbo].[Purchase order ]

select count(*)
from dbo.[Product Master]

SELECT '' AS Table_Name, COUNT(*) AS Record_Count
FROM

SELECT SUM(Total_amount) as Total_Revunue
FROM  [dbo].[Sales Transactions Data];

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;

SELECT 
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
ORDER BY s.name, t.name;

SELECT top(10) *
FROM [dbo].[Sales Transactions Data];

select * 
from dbo.[Sales Transactions Data];

SELECT * 
FROM dbo.[SKU Unit];

SELECT COUNT(*) As Total_Rows
from dbo.[Model Perfomance];


SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Market_Data';

SELECT *
FROM dbo.[SKU Unit]
WHERE SKU_ID IS NULL
   OR Product_ID IS NULL;

select COUNT(*) As Total_Rows
from dbo.[SKU Unit];

SELECT SKU_ID, COUNT(*) AS Duplicate_Count
FROM dbo.[SKU Unit]
GROUP BY SKU_ID
HAVING COUNT(*) > 1;

select 
    SUM(Unit_Price * Quantity_Sold)
AS Total_Sales 
FROM dbo.[Sales Transactions Data]


SELECT *
FROM dbo.[Sales Transactions Data]
WHERE Transaction_ID IS NULL
   OR [Date] IS NULL
   OR SKU_ID IS NULL
   OR Quantity_Sold IS NULL
   OR Total_Amount IS NULL;

SELECT *
FROM dbo.[Product Master]
WHERE Product_ID IN
(
    SELECT Product_ID
    FROM dbo.[Product Master]
    GROUP BY Product_ID
    HAVING COUNT(*) > 1
);

SELECT
    [Date],
    SKU_ID,
    Warehouse_ID,
    COUNT(*) AS Duplicate_Count
FROM dbo.[Inventory Level]
GROUP BY [Date], SKU_ID, Warehouse_ID
HAVING COUNT(*) > 1;

select 'product_ master ' as table_name , COUNT (*)as Recortd_Count
from dbo.[Product Master]
UNION ALL
select 'Sku_Unit' , COUNT(*) 
from dbo.[SKU Unit]
UNION ALL
select 'Region_Master' ,COUNT(*)
from dbo.[Region Unit]
UNION ALL
select 'Inventory_Level' , COUNT(*)
from dbo.[Inventory Level]
UNION ALL
select 'Warehouse_Master' , COUNT(*)
from dbo.[WareHouse master ]
UNION ALL
select 'Alerts' , COUNT(*)
from dbo.Alerts
UNION ALL
select ' Forcast&Actual' , COUNT(*) 
from dbo.[Forcast & Actual]
UNION ALL
select 'Model_Perfomance' , COUNT(*)
from dbo.[Model Perfomance]
UNION ALL 
select ' Promotions' , COUNT(*)
from dbo.Promotions
union all
select 'Sales_Transactions_Data' , COUNT(*)
from dbo.[Sales Transactions Data]
union all
select ' Purchase_Order' , COUNT(*)
from dbo.[Purchase order ];

select * 
from dbo.[Sales Transactions Data]
where Transaction_ID IS Null
OR SKU_ID IS NULL
OR Region_ID IS NULL
OR Quantity_Sold  IS NULL
OR Total_Amount IS NULL ;

select 
    Transaction_ID,
    COUNT(*) as Duplicate_Count
from dbo.[Sales Transactions Data]
group by Transaction_ID
having COUNT(*)  > 1;

select 
    SKU_ID,
    COUNT(*) AS Duplicate_Count
from dbo.[SKU Unit]
group by SKU_ID
having COUNT (*) > 1;

select * 
from dbo.[Sales Transactions Data]
where Total_Amount < 0;

select * 
from dbo.[Sales Transactions Data]
where Quantity_Sold < 0;

select 
    SUM(Total_Amount) as Total_Revunue
from dbo.[Sales Transactions Data];

select 
    SUM(Quantity_Sold) as Total_Quantity_Sold
from dbo.[Sales Transactions Data]

select 
   AVG(Total_Amount) as Average_Sales
from dbo.[Sales Transactions Data];

  # sales Byy orders

select 
  SKU_ID,                                  
  SUM(Quantity_Sold) as Total_Quantity ,
  SUM(Total_Amount) as Total_Revunue
from dbo.[Sales Transactions Data]
group by SKU_ID
order by Total_Revunue desc ;

# Region BYY Sales 

select 
   Region_ID,
   SUM(Quantity_Sold) as Total_Quantity,
   SUM(Total_Amount) as Total_Revunue
from dbo.[Sales Transactions Data]
group by Region_ID
order by Total_Revunue desc ;

select * from dbo.[Sales Transactions Data]

# Monthly Sales

select 
   YEAR([Date])  as Sales_Year,
   MONTH([Date])  as Sales_Month,
   SUM(Total_Amount) as Total_Revunue
from dbo.[Sales Transactions Data]
group by 
   YEAR([Date]),
   MONTH([Date])
order by 
    Sales_Year,
    Sales_Month;


select 
  s.Transaction_ID,
  s.Date ,
  s.SKU_ID,
  P.Product_Name,
  s.Region_ID,
  r.Region_Name,
  s.Quantity_Sold,
  s.Total_Amount
from dbo.[Sales Transactions Data] s
INNER JOIN  dbo.[SKU Unit] p
     ON s.SKU_ID =  p.SKU_ID
INNER JOIN dbo.[Region Unit] r
    ON s.Region_ID = r.Region_ID

select 
    SUM(Current_Stock) as Total_Stock
from dbo.[Inventory Level];

select 
    SUM(Available_Stock) as Total_Available_Stock
from dbo.[Inventory Level];


select
   SKU_ID,
   SUM(Current_Stock) as Total_Stock
from dbo.[Inventory Level]
group by SKU_ID
order by Total_Stock; 

select 
   SKU_ID,
   Current_Stock,
   Reserved_Stock
from dbo.[Inventory Level]
where Current_Stock > Reserved_Stock ;

select 
   Warehouse_ID,
   SUM(Current_Stock) as Total_Stock
from dbo.[Inventory Level]
group by Warehouse_ID
order by Total_Stock desc ;

select 
   Predicted_Quantity,
   Actual_Quantity,
   Actual_Quantity - Predicted_Quantity as varience
from dbo.[Forcast & Actual]


select 
   SKU_ID
   Predicted_Quantity,
   Actual_Quantity,
   ABS (Predicted_Quantity - Actual_Quantity) as Absoloute_Difference
from dbo.[Forcast & Actual];

select 
   AVG(ABS(Predicted_Quantity - Actual_Quantity )) as Average_Diifernce
FROM dbo.[Forcast & Actual];



 select 
    count(*) as Total_Promotions
from dbo.Promotions;

select top 10 *
from dbo.Promotions;


SELECT 
    Product_ID,
    COUNT(*) AS Product_Count
from dbo.Promotions
group by Product_ID
order by Product_Count desc ;

select 
   Discount_Type,
   COUNT(*)  as Total_Discount
from dbo.Promotions
group by Discount_Type
order by Total_Discount desc;

select 
   Discount_Value,
   AVG(Discount_Value) as Average_Discount
from dbo.Promotions
group by Discount_Value
order by Average_Discount desc ;

 
 select 
     Discount_Value,
     COUNT(*) as Total_Discount,
     AVG(Discount_Value) as Avg_Discount
from dbo.Promotions
group by Discount_Value
order by Total_Discount desc ;

select 
    sum (Order_Quantity) as Total_Orders
from dbo.[Purchase order ];

select
    SKU_ID,
    Count(*) as Order_Count,
    SUM(Order_Quantity) as Total_Orders
from dbo.[Purchase order ]
group by SKU_ID
order by Total_Orders desc ;

select
    Warehouse_ID,
    Count(*) as Order_Count,
    SUM(Order_Quantity) as Total_Orders
from dbo.[Purchase order ]
group by Warehouse_ID
order by Total_Orders desc ;

SELECT 
    COUNT(*) AS TOTAL_ALERTS
FROM dbo.Alerts;

SELECT 
    Alert_Type,
    COUNT(*) as Total_Alerts
from dbo.Alerts
group by Alert_Type
order by Total_Alerts desc ;

select *
from dbo.Alerts
where Severity = ('High') ;

select 
   AVG(MAE) AS Average_MAE,
   AVG(RMSE) AS Average_RMSE
FROM dbo.[Model Perfomance];

SELECT 
 s.*
 from dbo.[Sales Transactions Data] s
 left join dbo.[SKU Unit] p
     ON s.SKU_ID = P.SKU_ID 
  WHERE P.SKU_ID IS NULL ;

  select
   i.*
   from dbo.[Inventory Level] i 
    LEFT JOIN dbo.[WareHouse master ] W
       ON W.Warehouse_ID = i.Warehouse_ID
    WHERE W.Warehouse_ID IS NULL ;

    SELECT
     S.*
     FROM dbo.[Sales Transactions Data] S
     LEFT JOIN dbo.[Region Unit] R
         ON S.Region_ID = R.Region_ID
     WHERE R.Region_ID IS NULL ;

     CREATE VIEW  dbo.vw_Total_Revunue
     AS
     SELECT 
         s.Transaction_id,
         s.Transaction_ID,
         s.SKU_ID,
         p.Product_Name,
         s.Region_ID,
         r.region_Name,
         s.Quantity_Sold,
         s.Total_Amount
    from dbo.[Sales Transactions Data] s
    LEFT JOIN dbo.[SKU Unit] p
        on s.SKU_ID = p.SKU_ID
    LEFT JOIN dbo.[Region Unit] r
        on s.Region_ID = r.Region_ID;
    GO

create view dbo.vw_Total_Revunue
as
select
         s.Transaction_ID,
         s.SKU_ID,
         p.Product_Name,
         s.Region_ID,
         r.region_Name,
         s.Quantity_Sold,
         s.Total_Amount
    from dbo.[Sales Transactions Data] s
    LEFT JOIN dbo.[SKU Unit] p
        on s.SKU_ID = p.SKU_ID
    LEFT JOIN dbo.[Region Unit] r
        on s.Region_ID = r.Region_ID;
    GO


select * 
 from dbo.vw_Total_Revunue;

 CREATE VIEW dbo.vw_Inventory_Stock_Health
AS
SELECT
    i.SKU_ID,
    p.Product_Name,
    i.Warehouse_ID,
    i.Current_Stock,
    i.Reserved_Stock,
    CASE
        WHEN i.Current_Stock = 0 THEN 'Out of Stock'
        WHEN i.Current_Stock < i.Reserved_Stock THEN 'Low Stock'
        ELSE 'Healthy'
    END AS Stock_Status
FROM dbo.[Inventory Level] i
LEFT JOIN dbo.[SKU Unit] p
    ON i.SKU_ID = p.SKU_ID;
GO

select *
from dbo.vw_Inventory_Stock_Health;


 CREATE VIEW dbo.vw_Forecast_Accuracy_Level
AS
SELECT
    SKU_ID,
    Actual_Quantity,
    Predicted_Quantity,
    Actual_Quantity - Predicted_Quantity AS Variance,

    CASE
        WHEN Actual_Quantity = 0 THEN 0
        ELSE
            100 - (
                ABS(Actual_Quantity - Predicted_Quantity) 
                / NULLIF(CAST(Actual_Quantity AS DECIMAL(18,2)), 0)
            ) * 100
    END AS Forecast_Accuracy_Level

FROM dbo.[Forcast & Actual];

select *
from dbo.vw_Forecast_Accuracy_Level

create view dbo.Promotion_View 
as
select
    P.Promotion_ID,
    p.SKU_ID,
    pr.Product_Name,
    P.Discount_Value,
    P.Discount_Type
from dbo.Promotions as p
LEFT JOIN dbo.[SKU Unit] as pr
    ON p.SKU_ID = pr.SKU_ID
GO

CREATE VIEW dbo.Promotion_View
AS
SELECT
    p.Promotion_ID,
    p.Product_ID,
    pr.Product_Name,
    p.Discount_Value,
    p.Discount_Type
FROM dbo.Promotions as p
LEFT JOIN dbo.[SKU Unit] as pr
    ON p.Product_ID = pr.Product_ID
GO

SELECT *
FROM dbo.Promotion_View;

create view dbo.vw_Purchase_Orders
as
select
   po.Product_Name,
   po.SKU_ID,
   p.Product_ID,
   po.Order_Quantity,
   po.Unit_Cost,
   po.Total_Cost
from dbo.[Purchase order ] po
LEFT JOIN dbo.[SKU Unit] p
    on p.Product_ID = po.Product_ID;
go


select * 
from dbo.vw_Purchase_Orders;

   