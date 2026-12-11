# FreshCart – E-commerce Data Analysis

**LogicByte Data Analyst Virtual Internship | Project 1**

An end-to-end e-commerce order analysis project using **Python, Excel and SQL** to evaluate sales performance, profitability, product categories, payment methods and order cancellations.

## Project Overview

FreshCart is an e-commerce order analysis project focused on transforming raw order data into meaningful business insights.

The project covers data cleaning, data preparation, KPI calculations, SQL querying, Excel reporting and data visualization.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib
- **Database:** SQLite
- **Spreadsheet:** Microsoft Excel
- **Environment:** Google Colab
- **Version Control:** GitHub

## Dataset Information

- Original orders dataset: 2,657 records
- Product master dataset: 36 products
- Final cleaned orders dataset: 2,577 records
- Columns in original orders dataset: 12

## Data Cleaning & Preparation

The following operations were performed:

- Removed 57 duplicate records.
- Removed 23 records with blank quantities.
- Standardized city, category and payment labels.
- Converted dates into YYYY-MM-DD format.
- Replaced missing discount values with 0% and retained a flag to identify originally blank discounts.
- Matched all 36 products with their cost prices.
- Prepared an analysis-ready dataset with revenue, profit, margin and month columns.

## Business Metrics

- Revenue = Quantity × Unit Price × (1 − Discount % / 100)
- Profit = Revenue − (Quantity × Cost Price)
- Profit Margin = (Profit / Revenue) × 100
- Cancellation Rate = Cancelled Orders / Total Orders × 100

Revenue and profit for Cancelled and Returned orders were treated as zero.

## Key Performance Indicators

| Metric                |       Result |
| --------------------- | -----------: |
| Delivered Revenue     | ₹8,09,220.15 |
| Delivered Profit      | ₹1,03,087.15 |
| Overall Profit Margin |       12.74% |
| Cancellation Rate     |        9.27% |
| Return Rate           |        3.03% |

## Business Insights

1. **Monthly Performance:** November recorded the highest revenue of ₹90,820.20.
2. **Profit Performance:** August generated the highest monthly profit of ₹12,416.
3. **Category Performance:** Fruits & Vegetables generated the highest category profit of ₹20,817.50.
4. **Low-Margin Category:** Staples recorded the lowest profit margin at 3.92%.
5. **City Performance:** Kolkata recorded the highest cancellation rate at 21.05%.

## Data Visualizations

### 1. Monthly Revenue & Profit
<img width="3600" height="1800" alt="chart1_monthly_revenue_profit" src="https://github.com/user-attachments/assets/804cbf21-cf34-4fe6-8b64-273f427e1c6f" />

### 2. Category Profit Margin
<img width="3300" height="1800" alt="chart2_category_profit_margin" src="https://github.com/user-attachments/assets/f942f6e0-d85a-4ed6-8b22-285da78c370c" />

### 3. City Cancellation Rate
<img width="3000" height="1800" alt="chart3_city_cancellation_rate" src="https://github.com/user-attachments/assets/83d41617-5059-4f8f-9020-1edb5903a6a8" />

## Project Deliverables

- Completed Python analysis notebook
- Cleaned orders dataset
- Analysis-ready dataset
- Excel analysis workbook
- SQL schema and queries
- SQL output files
- Three business analysis charts
- Project process report

## Recommendations

- Review pricing and cost structures in low-margin categories, especially Staples.
- Investigate the reasons behind high cancellations in Kolkata.
- Analyse monthly sales trends to improve inventory and promotional planning.
- Focus on products and categories that contribute strongly to profitability.

## Conclusion

This project demonstrates an end-to-end data analysis workflow, from raw data cleaning to business reporting and insight generation.

It provided practical experience in Python-based data analysis, SQL database querying, Excel reporting and data visualization.

---

**Project by:** GURUPRASATH R
**Internship:** LogicByte – Data Analyst Virtual Internship
**Project:** FreshCart – Project 1
