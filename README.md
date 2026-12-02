# Superstore Sales Analysis

## 1. Project Overview

This project focuses on analyzing Superstore sales data using MySQL to understand sales performance, profitability, customer segments, product performance, and shipping efficiency.

The main objective is to identify business insights and understand factors that may affect the company's sales and profitability.

## 2. Tools Used

- MySQL
- MySQL Workbench
- GitHub

## 3. Dataset Description

The dataset contains Superstore sales transaction records with information such as:

- Order ID
- Order Date
- Ship Date
- Ship Mode
- Customer ID
- Customer Name
- Segment
- Region
- Category
- Sub-Category
- Product Name
- Sales
- Quantity
- Discount
- Profit

## 4. Data Preparation & Cleaning

The following steps were performed using SQL:

- Explored the dataset and reviewed table structure.
- Checked total number of records.
- Identified duplicate records using ROW_NUMBER().
- Created a working table for analysis.
- Checked missing values (NULL).
- Converted text date values into DATE format for shipping analysis.

## 5. Exploratory Data Analysis (EDA)

The analysis includes:

**Sales Analysis**
- Total sales by product category.
- Sales performance by category.

**Profitability Analysis**
- Total profit by sub-category.
- Identified products with negative profit.

**Customer Analysis**
- Number of unique customers by segment.
- Sales and profit by customer segment.

**Product Analysis**
- Top 10 products based on total sales.

**Shipping Analysis**
- Average shipping duration by ship mode.
- Shipping duration for individual orders.

**Loss Analysis**
- Identified the 10 records with the highest losses.
- Investigated the relationship between discount and profit.

## 6. Key Business Questions

- Which product category generates the highest sales?
- Which sub-category generates the highest profit?
- Which customer segment contributes the most sales?
- Which products have the highest sales?
- Which shipping mode has the shortest average shipping duration?
- Which products or transactions generate negative profit?

## 7. SQL Skills Demonstrated

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- AVG()
- DISTINCT
- ROW_NUMBER()
- Common Table Expressions (CTE)
- STR_TO_DATE()
- DATEDIFF()
- Aggregate Functions

## 8. Project Files

- `superstore_analysis.sql` – SQL queries used for data exploration, cleaning, and analysis.

## 9. Conclusion

This project demonstrates the use of SQL to explore, clean, and analyze retail sales data. The analysis aims to identify sales trends, understand profitability, evaluate customer segments, and uncover potential business improvement opportunities.
