# coffee-sales-analysis_sql_project
SQL analysis of 149,116 coffee shop sales across 3 stores using MySQL: data cleaning, ER diagram, JOINs, CTEs, window functions, and business insights and recommendations.
# Coffee Shop Sales Analysis (MySQL)

## Problem
Which stores, products and times drive sales at a three-store coffee chain, and where can revenue grow?

## Dataset
Coffee Shop Sales, January to June 2023, 149,116 transactions.
Source: Maven Analytics, **paste the dataset link here**

## Schema
`stores` (1) → `transactions` (N) ← (1) `products`

![ER diagram](er_diagram.png)

## Data cleaning
- No nulls in the transaction columns.
- 345 groups of rows share date, time, store, product, quantity and price. They have different transaction IDs, so they were kept.
- Text trimmed; size "Not Defined" converted to NULL.

## SQL concepts used
Aggregates and filters, INNER and LEFT JOIN, GROUP BY, CASE WHEN, subqueries, CTEs, window functions (LAG, RANK, running total), a user-defined function and a stored procedure.

## Repository files
| File | Contents |
|---|---|
| `data/` | stores, products and transactions CSVs |
| `schema.sql` | Tables, constraints, data load and cleaning |
| `queries.sql` | 16 business queries, function and procedure |
| `er_diagram.png` | Schema diagram |

## Key insights
1. Total revenue was 698,812 from 149,116 sales (average bill 4.69).
2. Monthly revenue roughly doubled from January (81,678) to June (166,486), with a dip in February.
3. Coffee (38.6%) and Tea (28.1%) give about two thirds of revenue.
4. Sales before 11 AM are about 49% of revenue, and 10 AM is the busiest hour in every store.
5. The three stores are close: 230k to 237k each.
6. Weekday and weekend revenue per day are almost equal (3,874 vs 3,828).

## Recommendations
1. Put more staff and stock on the morning shift, especially around 10 AM.
2. Test afternoon combo offers (drink + bakery item) to lift slower hours.
3. Review low sellers such as Packaged Chocolate and Flavours before reordering.

## How to run
From this folder: `mysql --local-infile=1 -u root -p < schema.sql`, then run `queries.sql`.

## Tools
MySQL, SQL
