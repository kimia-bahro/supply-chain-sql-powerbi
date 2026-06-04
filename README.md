# Supply Chain Performance Analysis
## SQL + Power BI | 180,519 Orders

## Overview
This project analyses delivery performance across a global supply chain dataset 
of 180,519 orders using SQL for data analysis and Power BI for visualisation.

## Dashboard
![Supply Chain Dashboard](dashboard.png)

## Key Findings
- 📦 **54.83%** of all 180,519 orders were delivered late
- 🚨 **First Class** shipping has a shocking **95% late delivery rate**
- 🌍 **Central Africa** is the worst performing region at 57.96% late rate
- 🛍️ **Golf Bags & Carts** is the worst product category at 68.85% late rate
- ⏱️ The root cause is **overpromising**: actual shipping takes ~3.5 days but 
  only ~2.9 days are promised to customers

## Business Insight
The data reveals a systemic scheduling problem — not a logistics problem. 
Shipping speed is consistent across all regions (~3.5 days), but promised 
delivery windows are too optimistic. The fix is realistic scheduling, 
not faster shipping.

## SQL Queries
Five business questions answered using SQL:
1. Overall delivery status breakdown
2. Late delivery rate by region
3. Late delivery rate by shipping mode
4. Late delivery rate by product category
5. Average shipping delay by region

See [analysis.sql](analysis.sql) for all queries with explanations.

## Tools Used
- **SQL** — SQLite + DB Browser for SQLite
- **Power BI** — Microsoft Fabric (online)
- **Python** — pandas for data preparation
- **Dataset** — [DataCo Global Supply Chain Dataset](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)

## Project Structure
- `analysis.sql` — All SQL queries with business context comments
- `dashboard.png` — Power BI dashboard screenshot
- `dashboard_data.xlsx` — Cleaned query results for Power BI
- `*.csv` — Individual query result exports

## Author
**Kimia Bahrololoomi** — Economics Graduate | Supply Chain & Data Analytics
[LinkedIn](https://www.linkedin.com/in/kimia-bahrololoomi-094617226)
