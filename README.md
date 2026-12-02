# SQL Server Labs

T-SQL queries written for the Databases course at Lodz University of Technology (Erasmus+, 2026).
All queries run on the BikeStores sample database.

Setup: SQL Server in Docker, Azure Data Studio, macOS.

| File | Topic | What it covers |
| --- | --- | --- |
| lab03-joins.sql | Joins | INNER JOIN across up to 5 tables, LEFT / FULL OUTER JOIN, self join, CROSS JOIN |
| lab04-aggregation.sql | Aggregation & grouping | COUNT, AVG, MAX, SUM, GROUP BY, HAVING |
| lab05-subqueries.sql | Subqueries | Scalar subqueries, IN / NOT IN, filtering without joins |

## Example results

| Query | Result |
| --- | --- |
| Customers who bought Children Bicycles (5-table join) | 610 customers |
| Products never ordered | 14 products |
| Brand x category combinations (CROSS JOIN) | 63 rows |
| Average and highest bike price | $1,520.59 and $11,999.99 |
| Cities with more than 10 customers (GROUP BY + HAVING) | 28 cities |
