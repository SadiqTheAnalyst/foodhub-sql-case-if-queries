# FoodHub: Conditional Logic in SQL (IF and CASE)

MySQL queries on a food delivery database that turn three business requests into SQL: flagging orders, scoring restaurants and producing a board-level revenue summary. Each query lists the results it should return, so the output can be checked.

## Database

Three tables:

- `restaurants`: restaurant_id, name, cuisine, avg_rating (10 rows)
- `customers`: customer_id, name, city (10 rows)
- `orders`: order_id, customer_id, restaurant_id, item_name, quantity, price, order_date (20 rows)

## The three requests

1. **Flag every order (IF):** Bulk Order when quantity is above 2, otherwise Standard Order. High Value when price is above 20, otherwise Regular. Two separate columns. Result: 4 Bulk Orders and 3 High Value orders.
2. **Score every restaurant (CASE):** Excellent for a rating of 4.5 or more, Good for 4.0 to 4.4, Acceptable for 3.5 to 3.9, and Needs Improvement below 3.5, sorted by rating. Result: 3 Excellent, 4 Good and 3 Acceptable.
3. **Board summary (CASE with GROUP BY):** the number of orders and total revenue in each price tier (Premium above 20, Mid-Range 10 to 20, Budget below 10), sorted by revenue.

| Price Tier | Total Orders | Total Revenue |
|---|---|---|
| Mid-Range | 11 | 295.00 |
| Premium | 3 | 171.50 |
| Budget | 6 | 83.00 |

## Checks and lessons

- Boundaries decide the result: an order with quantity exactly 2 stays Standard, an order priced exactly 20.00 is Mid-Range, and a rating of exactly 4.5 is Excellent.
- `IF()` suits two outcomes. For four outcomes, `CASE` is easier to read and change than nested `IF()` calls, and it works in other SQL databases.
- In a `CASE`, conditions are tested from top to bottom and the first match wins, so rating bands must run from highest to lowest.
- The price tier is not a column in the table, so the summary groups by the `CASE` result. Grouping by `price` would produce one row per distinct price.
- The summary reconciles with the raw data: 20 orders and 549.50 total revenue across the three tiers.
- Revenue is calculated as quantity multiplied by price, which assumes price is the price of one item.

## Files

- `foodhub_seed.sql`: creates the `foodhub` database and fills the tables. Run it once.
- `foodhub_queries.sql`: the three queries, with comments and expected results.

## Author

Abdulrahim
