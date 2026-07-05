# E-Commerce Sales Analysis (SQL + Excel)

Basic SQL project using a sample e-commerce dataset (1000 orders - product, category, quantity, price, city, date). Practiced core SQL, pulled out some business-relevant numbers, then cross-checked the main ones in Excel.

## Files

- `ecommerce_sales_1000_records.csv` - raw data
- `create_table.sql` - table structure + notes on loading the csv in
- `queries.sql` - all queries, in the order I wrote them
- `ecommerce_analysis.xlsx` - same numbers via SUMIF/COUNTIF + charts, mainly to sanity-check the SQL

## About the data

Order_ID, Product, Category, Quantity, Price, City, Date - 7 columns, 1000 rows, Jan-June 2026. 14 products across 5 categories, 10 cities. No blanks or duplicates, so no cleanup needed.

Kept it as one table (`sales`) - already flat, no real reason to split it up for something this size.

## Running it

Used MySQL Workbench locally. 

## What's in queries.sql

Simple to more involved:
- counts and totals (orders, revenue, avg order value)
- revenue by category, orders by city
- top 5 products by units sold vs. by revenue (different lists)
- subquery in a WHERE (orders priced above average)
- HAVING (categories with 100+ orders)
- CASE statement bucketing orders into Low/Medium/High value
- revenue by month
- cheapest/priciest item per category

## What I found

- **Electronics drives revenue disproportionately**: ~a third of orders (328/1000) but ~78% of revenue - laptops/tablets are just expensive. Books is the opposite (66 orders, barely any revenue).
- **Best-seller depends on the metric**: Laptop/Tablet/Smartphone are the top 3 by revenue (Laptop alone ~11.4M of ~27.6M total), but T-Shirt leads by units sold (259).
- **No single city dominates**: Mumbai has the most orders (126), but Bangalore has the highest avg order value (~35,776) with fewer orders (88) - likely more Electronics-heavy.
- **June dipped**: revenue fairly steady Jan-May, then dropped from ~4.86M (May) to ~3.8M (June). 

## Notes on the Excel file

Three summary sheets besides raw Data: by Category, by City, by Month (each with a chart). All formula driven (SUMIF/COUNTIF, Revenue = Quantity × Price), so it updates if the Data tab changes. Used it to cross check the SQL numbers matched.
