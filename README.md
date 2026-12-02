# SQL Server Labs

T-SQL queries written for the Databases course at Lodz University of Technology (Erasmus+, 2026).
All queries run on the [BikeStores](https://www.sqlservertutorial.net/getting-started/sql-server-sample-database/) sample database.

Setup: SQL Server in Docker, Azure Data Studio, macOS.

| File | Topic | What it covers |
| --- | --- | --- |
| [`lab03-joins.sql`](lab03-joins.sql) | Joins | `INNER JOIN` across up to 5 tables, `LEFT` / `FULL OUTER JOIN`, self join, `CROSS JOIN` |
| [`lab04-aggregation.sql`](lab04-aggregation.sql) | Aggregation & grouping | `COUNT`, `AVG`, `MAX`, `SUM`, `GROUP BY`, `HAVING` |
| [`lab05-subqueries.sql`](lab05-subqueries.sql) | Subqueries | Scalar subqueries, `IN` / `NOT IN`, filtering without joins, `MAX` / `AVG` in a subquery |

## Example results

| Query | Result |
| --- | --- |
| Customers who bought Children Bicycles (5-table join) | 610 customers |
| Each staff member with their manager (self join) | 10 rows, the top manager has `NULL` |
| Products never ordered (`FULL OUTER JOIN` + `IS NULL`, and `NOT IN`) | 14 products |
| Brand × category combinations (`CROSS JOIN`) | 9 × 7 = 63 rows |
| Average and highest bike price (`AVG`, `MAX`) | $1,520.59 and $11,999.99 |
| Cities with more than 10 customers (`GROUP BY` + `HAVING`) | 28 cities |
| Most expensive product (subquery with `MAX`) | Trek Domane SLR 9 Disc, $11,999.99 |
| Brands with a product above $3000 | Trek |

## Run it

1. Load the BikeStores sample database into SQL Server.
2. Open a `.sql` file in Azure Data Studio (or SSMS) and run each task on its own.
