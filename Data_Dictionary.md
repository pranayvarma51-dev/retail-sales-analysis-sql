
# Data Dictionary – Retail Sales Analysis

## Database Name
retail_analytics_project

## DBMS
PostgreSQL

## 1. Customers Table

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INTEGER | Unique customer identifier (Primary Key) |
| customer_name | VARCHAR(100) | Customer name |
| email | VARCHAR(150) | Customer email address |
| city | VARCHAR(50) | Customer city |
| registration_date | DATE | Customer registration date |

## 2. Orders Table

Stores order-level information.

| Column | Data Type | Description |
|---|---|---|
| order_id | INTEGER | Unique order identifier (Primary Key) |
| customer_id | INTEGER | Customer identifier (Foreign Key) |
| order_date | DATE | Date the order was placed |
| order_status | VARCHAR(30) | Order status |
| payment_method | VARCHAR(30) | Payment method used |

## 3. Products Table

Stores product information.

| Column | Data Type | Description |
|---|---|---|
| product_id | INTEGER | Unique product identifier (Primary Key) |
| product_name | VARCHAR(100) | Product name |
| category | VARCHAR(50) | Product category |
| unit_price | NUMERIC(10,2) | Product selling price |
| stock_quantity | INTEGER | Available stock quantity |

## 4. Order_Items Table

Stores individual products included in each order.

| Column | Data Type | Description |
|---|---|---|
| order_item_id | INTEGER | Unique order item identifier (Primary Key) |
| order_id | INTEGER | Order identifier (Foreign Key) |
| product_id | INTEGER | Product identifier (Foreign Key) |
| quantity | INTEGER | Number of units purchased |
| unit_price | NUMERIC(10,2) | Price per unit at the time of purchase |

## Table Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.

## Dataset Summary

| Table | Number of Records |
|---|---:|
| Customers | 15 |
| Orders | 30 |
| Products | 12 |
| Order_Items | 38 |

## Important Business Rule

Only orders with the status 'Completed' are included when calculating realised sales revenue.
