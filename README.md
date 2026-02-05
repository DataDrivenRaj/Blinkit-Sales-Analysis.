\# Blinkit Sales Analysis Project



\## Project Overview

This project analyzes Blinkit sales data using SQL.  

The goal is to understand sales performance, product and outlet trends, and customer preferences using aggregation, grouping, and pivoting techniques.



The project uses \*\*SSMS (SQL Server)\*\* and a \*\*CSV dataset\*\* containing sales, product, outlet, and rating information.



---



\## Tools Used

\- SQL Server (SSMS)

\- CSV dataset



---



\## Dataset

Blinkit sales dataset contains information about:

\- Items sold (Item\_Type, Item\_Fat\_Content)

\- Sales revenue (Sales)

\- Customer ratings (Rating)

\- Outlet details (Outlet\_Location\_Type, Outlet\_Size, Outlet\_Type, Outlet\_Establishment\_Year)



---



\## Business Questions Answered

1\. \*\*Total number of records\*\* in the dataset  

2\. \*\*Data cleaning\*\* for inconsistent values in `Item\_Fat\_Content`  

3\. \*\*Total sales\*\* and average sales per item  

4\. \*\*Total count of items sold\*\*  

5\. \*\*Sales and metrics by fat content\*\* (`Low Fat`, `Regular`)  

6\. \*\*Top 5 and bottom 5 item types\*\* by total sales  

7\. \*\*Sales by outlet location type\*\* and `Item\_Fat\_Content`  

8\. \*\*Pivot analysis\*\*: Sales by fat content across outlet locations  

9\. \*\*Total sales by outlet establishment year\*\*  

10\. \*\*Percentage of sales by outlet size\*\*  

11\. \*\*All metrics by outlet type\*\*  



---



\## SQL Concepts Used

\- `SELECT` and `DISTINCT`  

\- `UPDATE` with `CASE` statements for data cleaning  

\- Aggregation: `SUM()`, `AVG()`, `COUNT()`  

\- `GROUP BY` for category, fat content, outlet type, and item type  

\- `ORDER BY` for ranking top/bottom performers  

\- `TOP` clause for top/bottom items  

\- Pivoting data for comparative analysis using `PIVOT()`  

\- Window functions for percentage calculation (`SUM() OVER()`)



---



\## Key Insights (from analysis)

\- \*\*Low Fat\*\* and \*\*Regular\*\* items have different sales patterns across outlets  

\- Top 5 item types generate most revenue, while bottom 5 items contribute very little  

\- Outlet location type and size strongly influence total sales  

\- Older outlets (by establishment year) tend to generate higher total sales  

\- Average ratings indicate customer preference and satisfaction trends  

\- Pivot tables and grouping reveal comparative insights for business decision-making



---



\## Project Files

\- `blinkit\_sales.sql` → All SQL queries used for analysis  

\- `blinkit\_data/` → Dataset files  



---



\## Conclusion

This project demonstrates practical SQL skills for data analysis including:

\- Data cleaning  

\- Aggregation and summarization  

\- Comparative analysis using pivot tables  

\- Business insights derivation  



It is a strong \*\*portfolio-ready project\*\* for a \*\*Data Analyst\*\* role.



