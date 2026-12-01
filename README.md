# 🛒 Quick-Commerce Dynamic Pricing & Stockout Intelligence Pipeline

## 📌 Project Overview
An end-to-end Data Analytics project simulating and analyzing 15 days of dynamic pricing, discount strategies, and inventory stockouts across Indian quick-commerce categories (Dairy, Staples, Snacks, Beverages, Bakery, and Instant Food). 

The goal is to identify weekend discount surges, track daily price fluctuations, and highlight high-risk stockout categories to optimize inventory restocking.

## 🛠️ Tech Stack Used
* **Python (Pandas, NumPy, Matplotlib, Seaborn):** Automated time-series dataset generation, data cleaning, and Exploratory Data Analysis (EDA).
* **Google BigQuery (SQL):** Cloud data warehousing and advanced querying using **CTEs, Conditional Aggregations, and Window Functions (`LAG`)**.
* **Microsoft Power BI:** Interactive executive dashboard featuring KPI cards, trend lines, and category-level slicers.

## 🔍 Key Business Insights Discovered
1. **Weekend Discount Surge:** Average discounts increased significantly during weekends (10%–24%) compared to weekdays (0%–9%), directly driving higher order volumes.
2. **High Stockout Risk:** Essential categories like **Staples** and **Snacks** experienced the highest frequency of stockouts during peak weekend demand.
3. **Price Volatility:** Dynamic pricing tracking via SQL `LAG()` functions revealed sharp weekend price drops followed by immediate weekday price restorations.

## 📊 Power BI Dashboard Preview
![Dashboard Preview](dashboard_preview.png)

## 📂 Repository Structure
* `quick_commerce_15days.csv` - 15-day granular pricing and inventory dataset.
* `data_pipeline_eda.ipynb` - Python script for data generation and statistical summary.
* `bigquery_analysis.sql` - SQL queries for stockout risk, weekday vs. weekend comparison, and price change tracking.
* `dashboard_preview.png` - Visual snapshot of the interactive Power BI report.
