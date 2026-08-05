# SQL Retail Sales Analysis

A SQL-based follow-up to my [Online Retail Sales Analysis](https://github.com/amritmxlhi/retail_analysis) — this project answers the same core business questions using raw SQL queries instead of pandas, to demonstrate direct database querying skills (SELECT, GROUP BY, HAVING, JOIN, window functions).

## Project Goal
Re-derive and validate the key findings from my original pandas-based analysis using pure SQL, and use SQL-specific techniques (window functions, joins, HAVING) that pandas doesn't require but real analyst roles do.

## Dataset
Same source as prior projects: [Online Retail II Dataset](https://www.kaggle.com/) (Kaggle), UK e-commerce transactions, 2009-2011.

## Tools Used
- Python + pandas (data cleaning, loading into SQL)
- SQLite (database)
- SQL (SELECT, GROUP BY, HAVING, JOIN, window functions)
- Jupyter Notebook

## Method
1. Cleaned the dataset in pandas (removed duplicates, returns, missing Customer IDs)
2. Loaded the cleaned data into a SQLite database using `df.to_sql()`
3. Wrote and ran SQL queries directly against the database via `pd.read_sql()`
4. Cross-validated SQL results against the original pandas analysis to confirm accuracy

## Key Queries & Findings

### Revenue by country
The United Kingdom dominates revenue at ~£14.4M, with Ireland (EIRE) a distant second at ~£617K — confirming the business is heavily UK-concentrated.

### Top products by revenue
The Regency Cakestand and White Hanging Heart T-Light Holder remain the top two products by revenue, consistent with the original analysis — home decor and gifting items dominate sales.

### Monthly revenue trend
Revenue consistently peaks in October–November each year (e.g. £1.16M in Nov 2011 vs ~£450-650K in most other months), confirming a strong seasonal, holiday-driven buying pattern.

### Countries with revenue above £100,000 (HAVING)
Only 8 countries clear the £100,000 revenue threshold — the vast majority of the business's international footprint is concentrated in a small handful of markets (UK, Ireland, Netherlands, Germany, France, Australia, Spain, Switzerland).

### Top customers by revenue (window function — RANK)
Using `RANK() OVER (ORDER BY Revenue DESC)`, the top customer (ID 18102) generated ~£581K — nearly 10% more than the second-highest customer, and multiples above the rest of the top 10. This matches the concentration finding from the RFM segmentation project.

## Why This Project Matters
Most of my earlier analysis was done in pandas. This project demonstrates the same reasoning translated into raw SQL — the language most commonly required in data analyst job postings and technical interviews — and shows that both approaches converge on identical, validated findings.

## Files
- `sql_analysis.ipynb` — full notebook (cleaning, database setup, all queries)
- `queries.sql` — the core SQL queries on their own, for quick review
- `README.md` — this summary

## Author
Amritpal Singh — [LinkedIn](http://www.linkedin.com/in/amritpal-singh-3a848139b)
