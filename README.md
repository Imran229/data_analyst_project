# Sales Data Analysis — Python & SQL

## Project Overview

This project analyzes sales data to identify key business trends, top-performing products, regional performance, monthly sales patterns, and category-level performance.

The project uses **Python for data cleaning** and **MySQL for business analysis**.

## Tools & Technologies

* Python
* Pandas
* Jupyter Notebook
* MySQL
* MySQL Workbench
* SQL
* Git & GitHub

## Project Workflow

```text
Raw Dataset
     ↓
Data Cleaning using Python & Pandas
     ↓
Cleaned Dataset
     ↓
Import into MySQL
     ↓
Business Analysis using SQL
     ↓
Business Insights
```

## Data Cleaning

The dataset was cleaned and prepared using Python and Pandas before performing SQL analysis.

The cleaning process included:

* Inspecting the dataset structure
* Checking for missing values
* Checking for duplicate records
* Reviewing and correcting data types
* Preparing the dataset for SQL analysis

> The detailed data-cleaning process is available in the Jupyter Notebook.

## SQL Business Analysis

The following business problems were analyzed using MySQL:

### 1. Top 10 Highest Revenue-Generating Products

Identified the top 10 products based on total revenue calculated using:

`quantity × sale_price`

This helps identify the products contributing the most to overall revenue.

### 2. Top 5 Best-Selling Products in Each Region

Used `ROW_NUMBER()` with `PARTITION BY` to identify the five highest-selling products within each region.

This provides a region-wise view of product performance.

### 3. Month-over-Month Comparison of 2022 vs 2023 Sales

Compared monthly sales between 2022 and 2023.

For example:

* January 2022 vs January 2023
* February 2022 vs February 2023
* March 2022 vs March 2023

This helps identify changes in monthly sales performance across years.

### 4. Highest-Sales Month for Each Category

Calculated monthly sales for each category and identified the month in which each category achieved its highest sales.

This can help identify seasonal patterns in category performance.

### 5. Sub-Category with the Highest Sales Growth in 2023 vs 2022

Compared sales for each sub-category between 2022 and 2023 and identified the sub-category with the highest increase in sales.

> Note: This analysis measures **sales growth**, not profit growth, because the calculation uses `sale_price`.

## SQL Concepts Used

This project demonstrates practical use of:

* `GROUP BY`
* `ORDER BY`
* `LIMIT`
* `CASE WHEN`
* Common Table Expressions (`CTE`)
* Window Functions
* `ROW_NUMBER()`
* `PARTITION BY`
* `YEAR()`
* `MONTH()`
* Aggregation functions such as `SUM()`

## Key Insights

The analysis produced insights related to:

* Highest revenue-generating products
* Best-selling products by region
* Year-over-year monthly sales performance
* Peak sales months by category
* Highest-growth sub-category between 2022 and 2023

> Actual numerical findings are reported from the SQL query results and should be added here after completing the analysis.

## Project Structure

```text
sales-data-analysis/
│
├── data/
│   └── cleaned_data.csv
│
├── python/
│   └── data_cleaning.ipynb
│
├── sql/
│   └── business_analysis.sql
│
└── README.md
```

## Conclusion

This project demonstrates an end-to-end data analysis workflow, starting with data preparation in Python and followed by SQL-based business analysis.

The analysis focuses on transforming raw sales data into meaningful business information that can support product, regional, and sales-performance decisions.
