# E-Commerce Sales & Customer Analysis

## Project overview
A beginner-friendly Data Analyst portfolio project analyzing e-commerce orders, sales, profit, products, cities, categories, monthly trends and payment methods.

## Tools
- Excel: data review, pivot-style summaries and basic analysis
- SQL (MySQL): business queries and aggregations
- Power BI: dashboard visuals using the supplied CSV/Excel data and DAX measures

## Dataset
`ecommerce_orders.csv` contains 600 rows of **synthetic practice data**. It is not real company or customer data.

## Files
- `ecommerce_orders.csv` — raw dataset
- `Ecommerce_Sales_Analysis.xlsx` — raw data and summary worksheets
- `Ecommerce_Analysis.sql` — table definition and 10 analysis queries
- `PowerBI_DAX_Measures.txt` — suggested DAX measures
- `PowerBI_Dark_Navy_Theme.json` — optional Power BI theme
- `README_Project_Guide.md` — this guide

## Suggested Power BI dashboard
1. Import `ecommerce_orders.csv`.
2. Check data types: Order_Date as Date; numeric fields as decimal/whole number.
3. Add measures from `PowerBI_DAX_Measures.txt` (adjust table name if needed).
4. Add KPI cards: Total Sales, Total Profit, Total Orders, Average Order Value.
5. Add charts: sales by month, sales by category, profit by city, top products, payment method split.
6. Add slicers for Order_Date, City and Category.
7. Optionally import `PowerBI_Dark_Navy_Theme.json` using View > Themes > Browse for themes.
8. Save your report as `Ecommerce_Sales_Dashboard.pbix`.

## SQL
Create the database/table using `Ecommerce_Analysis.sql`, then import the CSV into the table and run the queries.

## Portfolio note
This repository contains practice data and analysis resources. Do not describe the synthetic dataset as work performed for a real client or company. The Power BI `.pbix` report is not included; create and add it after building the dashboard in Power BI Desktop.
