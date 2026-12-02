-- Create database Superstore and show.
CREATE DATABASE superstore_sales;
USE superstore_sales;
SHOW TABLES;

SELECT *
FROM superstore;

-- Mengira jumlah keseluruhan rekod (rows) dalam dataset.
SELECT COUNT(*) AS total_records
FROM superstore;

-- Mengenal pasti duplicate records
SELECT *,
ROW_NUMBER()OVER(
PARTITION BY `Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`, `Customer ID`, `Customer Name`, `Segment`,
`Country`, `City`, `State`, `Postal Code`, `Region`, `Product ID`, `Category`, `Sub-Category`, `Product Name`, `Sales`, 
`Quantity`, `Discount`, `Profit`) AS row_num
FROM superstore;

-- Menggunakan CTE untuk mengenal pasti duplicate records.
-- row_num > 1 menunjukkan rekod yang berulang selepas rekod pertama.
WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER()OVER(
PARTITION BY `Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`, `Customer ID`, `Customer Name`, `Segment`,
`Country`, `City`, `State`, `Postal Code`, `Region`, `Product ID`, `Category`, `Sub-Category`, `Product Name`, `Sales`, 
`Quantity`, `Discount`, `Profit`) AS row_num
FROM superstore
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;


-- Menggunakan CTE untuk mengenal pasti duplicate records.
-- row_num > 1 menunjukkan rekod yang berulang selepas rekod pertama.
DESCRIBE superstore;

-- duplicate the table for data cleaning and analysis.
CREATE TABLE superstore2
LIKE superstore;

INSERT superstore2
SELECT *
FROM superstore;

SELECT *
FROM superstore2;

-- Mengenal pasti missing values sebelum data analysis.
SELECT *
FROM superstore2
WHERE `Row ID` IS NULL
   OR `Order ID` IS NULL
   OR `Order Date` IS NULL
   OR `Ship Date` IS NULL
   OR `Ship Mode` IS NULL
   OR `Customer ID` IS NULL
   OR `Customer Name` IS NULL
   OR `Segment` IS NULL
   OR `Country` IS NULL
   OR `City` IS NULL
   OR `State` IS NULL
   OR `Postal Code` IS NULL
   OR `Region` IS NULL
   OR `Product ID` IS NULL
   OR `Category` IS NULL
   OR `Sub-Category` IS NULL
   OR `Product Name` IS NULL
   OR `Sales` IS NULL
   OR `Quantity` IS NULL
   OR `Discount` IS NULL
   OR `Profit` IS NULL;
 
 
-- Mengenal pasti jenis customer segment dan jumlah rekod bagi setiap segmen
SELECT DISTINCT `Segment`, COUNT(*) AS total
FROM superstore2
GROUP BY `Segment`
ORDER BY total DESC;
  

-- Mengenal pasti category yang menyumbang sales tertinggi.
SELECT Category, SUM(sales) as total_sales
FROM superstore2
GROUP BY Category
ORDER BY total_sales DESC;


-- Mengenal pasti sub-category yang paling menguntungkan dan paling rendah.
SELECT `Sub-Category`,
SUM(Sales) AS total_sales,
SUM(Profit) AS total_profit
FROM superstore2
GROUP BY `Sub-Category`
ORDER BY total_profit DESC;

-- Membandingkan customer segment berdasarkan sumbangan
-- kepada sales dan profit syarikat.
SELECT Segment,
COUNT(DISTINCT `Customer ID`) AS total_customer,
SUM(Sales) AS total_sales,
SUM(Profit) AS total_profit
FROM superstore2
GROUP BY Segment;

-- Mengenal pasti 10 produk dengan jumlah sales tertinggi.
SELECT `Product Name`,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore2
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- tukar format tarikh dari TEXT ke DATE STR_TO_DATE().
SELECT
    STR_TO_DATE(`Order Date`, '%m/%d/%Y') AS Order_Date,
    STR_TO_DATE(`Ship Date`, '%m/%d/%Y') AS Ship_Date
FROM superstore2;

-- Membandingkan kelajuan penghantaran bagi setiap ship mode.
SELECT
    `Ship Mode`,
    AVG(
        DATEDIFF(
            STR_TO_DATE(`Ship Date`, '%m/%d/%Y'),
            STR_TO_DATE(`Order Date`, '%m/%d/%Y')
        )
    ) AS Avg_Shipping_Days
FROM superstore2
GROUP BY `Ship Mode`;

-- Mengenal pasti tempoh penghantaran bagi setiap order.
SELECT
    `Order ID`,
    `Order Date`,
    `Ship Date`,
    `Ship Mode`,
    DATEDIFF(
        STR_TO_DATE(`Ship Date`, '%m/%d/%Y'),
        STR_TO_DATE(`Order Date`, '%m/%d/%Y')
    ) AS Shipping_Duration
FROM superstore2;

-- Mengenal pasti produk dan transaksi yang menyumbang kepada kerugian.
SELECT
    `Product Name`,
    Category,
    Sales,
    Quantity,
    Discount,
    Profit
FROM superstore2
WHERE Profit < 0
ORDER BY Profit ASC
LIMIT 10;