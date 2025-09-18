# 🏥 Project 1: Revenue & Cost Analysis

This project analyzes **hospital revenue and cost patterns** using SQL.  
It focuses on billing, insurance providers, admission types, and hospital revenue growth.

---

## 📊 Key Insights

- Identify **top insurance providers** by revenue  
- Compare **average billing by admission type**  
- Rank **hospitals by revenue and efficiency**  
- Detect **outliers in billing patterns**  
- Track **revenue growth trends**  

---

## 📂 Files

- `queries.sql` → Contains **20 SQL queries** (beginner → advanced)  
- `project1-revenue.pbix` → Power BI dashboard  

---

## ⚡ Example Queries

- **Total Revenue**  
  ```sql
  SELECT SUM(billing_amount) AS total_revenue
  FROM healthcare_dataset;


📊 Dashboard

Revenue Trends by Month

Top Insurance Providers Contribution

Billing Outliers (Scatter Plot)

Revenue Concentration (Pareto Chart)