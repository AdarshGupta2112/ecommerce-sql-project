📦 E-Commerce SQL Analytics Project (PostgreSQL + Python + Power BI)

A full end-to-end Data Analyst project using PostgreSQL, Python, and Power BI, built on the Brazilian E-Commerce Public Dataset (Olist).
This project demonstrates real industry workflows: data modeling, ETL, cleaning, SQL analytics, visualization, and insights reporting.


🚀 Project Overview

This project analyzes an E-Commerce business dataset to extract insights such as:
Total revenue & profit trends
Monthly sales and seasonality
Top-performing products & categories
Customer segmentation (RFM)
Delivery performance & delays
Payment behavior
Repeat vs new customers
Ratings & reviews analysis
The goal is to simulate real Data Analyst tasks performed in companies like Amazon, Flipkart, Meesho, and Myntra.


🛠️ Tech Stack
Area----------------->Tools
Database------------->PostgreSQL
Querying------------->SQL (CTEs, Window Functions, Joins, Aggregations)
Programming---------->ython (psycopg2, pandas, matplotlib)
BI Dashboard--------->ower BI
Version Control------>it & GitHub
Dataset-------------->list Brazilian E-Commerce Dataset


📁 Project Structure

ecommerce-sql-project/
│
├── data/
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── products.csv
│   ├── payments.csv
│   ├── reviews.csv
│
├── sql/
│   ├── ddl_create_tables.sql
│   ├── etl_load.sql
│   └── queries/
│       ├── 01_total_revenue.sql
│       ├── 02_monthly_revenue.sql
│       ├── 03_top_products.sql
│       ├── 04_revenue_by_category.sql
│       ├── 05_avg_delivery_time.sql
│       ├── 06_new_vs_returning_customers.sql
│       ├── 07_rfm_analysis.sql
│       ├── 08_payment_type_distribution.sql
│       ├── 09_total_customers.sql
│       ├── 10_cancellation_rate.sql
│       └── (and more…)
│
├── notebooks/
│   ├── cleaning/
│   └── analysis/
│       └── EDA.ipynb
│
├── powerbi/
│   └── dashboard.pbix
│
├── docs/
│   ├── ERD.png
│   └── images/
│       └── dashboard_screenshots.png
│
└── README.md


🧱 1. Database Schema (DDL)

The tables are created using the file:
      -sql/ddl_create_tables.sql

Tables created:
      -customers
      -orders
      -order_items
      -products
      -payments
      -reviews
      -sellers

This schema matches the relational structure used in real E-Commerce analytics.      


🔄 2. Data Loading (ETL)

CSV files are loaded into PostgreSQL using:
      -sql/etl_load.sql

Data is imported using PostgreSQL’s:

COPY table_name
FROM 'path'
DELIMITER ','
CSV HEADER;

After loading, row counts were validated:
Table	      Rows
customers	  ~99,441
orders	    ~99,441
order_items	~112,650
payments	  ~99,441
products	  ~32,000


🔍 3. SQL Analysis (25+ Queries)
Stored inside sql/queries/.

Some key analyses included:
✔ Total Revenue:
SELECT SUM(price * order_item_id) FROM order_items;

✔ Monthly Revenue Trend:
SELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,
       SUM(price) AS revenue
FROM orders
JOIN order_items USING (order_id)
GROUP BY month
ORDER BY month;

✔ Top Selling Products:
SELECT product_id, SUM(price) AS revenue
FROM order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;

✔ New vs Returning Customers
✔ Payment Method Distribution
✔ Average Delivery Time
✔ RFM Segmentation
✔ Category-Level Performance


🐍 4. Python Integration

Python is used for:
      -Database connection
      -Data extraction into DataFrames
      -Visualization (matplotlib)
      -EDA

Example connection code:
import psycopg2
import pandas as pd

conn = psycopg2.connect(
    host="localhost",
    database="ecommerce",
    user="postgres",
    password="7001"
)

Example EDA visualization:
plt.figure(figsize=(10,5))
plt.plot(df['month'], df['revenue'])
plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.show()

Full EDA notebook is inside:
notebooks/analysis/EDA.ipynb


📊 5. Power BI Dashboard

A full interactive dashboard is created using PostgreSQL data.

Dashboard includes:
      -Total Revenue
      -Monthly Revenue Trend
      -Top Categories
      -Top 10 Products
      -Customer Segments (New vs Returning)
      -Delivery Performance
      -Ratings Analysis
      -Payment Method Usage

Dashboard file:
powerbi/dashboard.pbix

Screenshots stored in:
docs/images/


📌 6. Insights & Recommendations

Based on analysis:

🔹 Customer Insights
      -Returning customers contribute 60%+ revenue → focus on loyalty programs
      -High churn in customers with delivery delays

🔹 Product Insights
      -Electronics & Beauty categories generate the highest margins
      -Some categories have high return rates → quality issues

🔹 Operations Insights
      -Average delivery delay impacts review score
      -COD orders show slower fulfillment patterns


🎓 7. What I Learned
      -Designing relational schemas
      -Writing advanced SQL (CTEs, Window Functions)
      -ETL in PostgreSQL
      -Building KPIs and metrics
      -Creating professional dashboards
      -Using Git/GitHub for project versioning
      -Integrating Python with SQL for EDA   


📬 Contact

Adarsh Gupta
Email: adarshh9336@gmail.com
GitHub: github.com/AdarshGupta2112
      
