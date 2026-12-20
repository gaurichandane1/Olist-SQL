# Olist E-commerce Analysis (SQL)

A SQL analysis of a Brazilian e-commerce marketplace. The project answers business questions about **sales, customers, delivery performance, payments, sellers and customer reviews** using MySQL.

## Business Questions
1. How do orders and revenue change month by month?
2. Which product categories earn the most revenue?
3. Which states have the most customers?
4. How long does delivery take, and how many orders arrive late?
5. Which payment methods do customers use?
6. Who are the top sellers?
7. How many customers buy again (repeat customers)?
8. Does late delivery lower the review score?

## Dataset
- **Source:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Size:** about 100,000 orders from 2016 to 2018, across 8 tables used here (the geolocation table is not used)
- The CSV files are not included in this repository because of their size. Download them from Kaggle.

## Tables and Relationships
```
customers ──< orders >── order_payments
                 │
                 ├──< order_items >── products >── product_category_name_translation
                 │          │
                 │          └──────── sellers
                 └──< order_reviews
```
| Join | Key |
|---|---|
| orders to customers | `customer_id` |
| order_items to orders | `order_id` |
| order_items to products | `product_id` |
| order_items to sellers | `seller_id` |
| order_payments, order_reviews to orders | `order_id` |
| products to translation | `product_category_name` |

## Project Files
| File | Purpose |
|---|---|
| `01_create_tables.sql` | Creates the database and 8 tables |
| `02_data_cleaning.sql` | Data quality checks: row counts, duplicates, NULLs, orphan rows |
| `03_analysis_queries.sql` | 12 analysis queries |
| `screenshots/` | Query result screenshots |

## SQL Concepts Used
- Multi-table `JOIN`s (INNER and LEFT, up to 4 tables)
- `GROUP BY`, `HAVING` and aggregate functions
- Subqueries and CTEs (`WITH`)
- Window functions: `RANK()`, running total with `SUM() OVER`, `LAG()` for month-over-month growth
- `CASE WHEN` for delivery-delay buckets
- Date functions: `DATE_FORMAT`, `DATEDIFF`

## Key Insights
> Replace each placeholder with the real numbers from your own query results.

1. **Revenue trend:** Monthly revenue grew from R$ ____ in ____ to R$ ____ in ____. The peak month was ____.
2. **Top categories:** The top 3 categories by revenue are ____, ____ and ____, together about ___% of revenue.
3. **Customers by state:** ____ has the most customers (____), followed by ____ and ____.
4. **Delivery:** Average delivery time is ____ days, and ___% of delivered orders arrived after the estimated date.
5. **Payments:** ____ is the most used payment method (___% of payments).
6. **Sellers:** The top 10 sellers generate about R$ ____ in revenue.
7. **Repeat customers:** Only ___% of customers placed more than one order.
8. **Reviews vs delivery:** Orders delivered on time average a review score of ____, while orders more than 10 days late average ____.

## How to Run
1. Download the dataset from Kaggle and extract the CSV files.
2. Run `01_create_tables.sql` in MySQL Workbench.
3. Import each CSV into its table (Table Data Import Wizard, choose **Use existing table**). Import `order_reviews` last, since it has line breaks in comments.
4. Check the imports with `02_data_cleaning.sql` (the first query shows all row counts).
5. Run the queries in `03_analysis_queries.sql` one by one.

## Author
**Ashish** | GitHub: [Ashish127-droid](https://github.com/Ashish127-droid)
