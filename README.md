
# Retail Sales Analysis using SQL

## Project Overview
This project focuses on analysing retail sales data using PostgreSQL to identify sales trends, customer purchasing behaviour, product performance, and business opportunities.

The dataset is simulated for learning and portfolio purposes.

## Tools and Technologies
- PostgreSQL
- pgAdmin 4
- SQL

## Database Structure

The project contains four tables:

1. customers – Customer information
2. orders – Order details and order status
3. products – Product information and pricing
4. order_items – Products purchased in each order, quantities and prices

## Business Objectives

- Analyse overall sales performance.
- Identify top-performing products and categories.
- Analyse city-wise sales.
- Identify high-value and repeat customers.
- Track monthly sales trends.
- Calculate Average Order Value (AOV).
- Analyse payment method performance.
- Calculate order cancellation rate.
- Identify inactive customers.
- Identify frequently purchased products.

## Key Business Findings

- Total orders: 30
- Completed orders: 21
- Cancelled orders: 4
- Completed sales revenue: ₹5,68,900
- Average Order Value: ₹27,090.48
- Cancellation rate: 13.33%

### Product Performance
- Laptop generated the highest product revenue.
- Notebook Pack recorded the highest units sold.
- Monitor and Headphones had the lowest units sold.

### Category Performance
- Electronics generated the highest category revenue.
- Stationery generated the lowest category revenue.

### City Performance
- Hyderabad recorded the highest completed sales revenue.
- Hyderabad also had the highest number of completed orders.

### Monthly Sales
- February recorded the highest monthly revenue.
- April recorded the lowest monthly revenue.
- Revenue recovered in May after the April decline.

### Payment Method
- UPI generated the highest completed sales revenue.
- Credit Card ranked second.
- UPI also had the highest number of completed orders.

### Customer Analysis
- 10 repeat customers were identified.
- Ananya Das was the highest-spending repeat customer.
- 4 customers met the project's inactivity criteria.

## Business Recommendations

1. Monitor inventory for high-performing products.
2. Investigate the reasons behind low sales volume for certain products.
3. Study the factors contributing to Hyderabad's sales performance.
4. Investigate the sharp revenue decline in April.
5. Continue supporting popular payment methods such as UPI and Credit Card.
6. Investigate order cancellation reasons.
7. Consider loyalty programmes for repeat customers.
8. Run targeted re-engagement campaigns for inactive customers.

## SQL Concepts Practised

- SELECT, WHERE, ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- CASE statements
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- Date and time functions
- NULL handling
- Conditional aggregation

## Project Files

- 01_Retail_Analysis_Queries.sql – SQL analysis queries
- README.md – Project documentation
- Data_Dictionary.md – Database table and column descriptions
- Project_Insights.xlsx – Business findings and analysis

## Important Note

This project uses simulated retail sales data. The findings represent analysis of the sample dataset and should not be interpreted as actual business performance.
