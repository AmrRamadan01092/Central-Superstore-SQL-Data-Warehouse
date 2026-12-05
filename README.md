# 📊 Central Superstore — SQL Data Warehouse & Business Intelligence Analysis

An end-to-end **SQL Server Data Warehousing & Analytical Project** transforming the raw `Central_Superstore` dataset into a normalized **3NF Star Schema** to uncover regional profitability drivers, discount impacts, and seasonal sales trends.

---

## 🏗️ Data Warehouse Architecture (Star Schema)

The raw flat table was decomposed into a **5-table Star Schema** to eliminate data redundancy and enforce referential integrity via Primary and Foreign Keys:

* **`Fact_Superstore`**: Central fact table storing transactional metrics (`Sales`, `Quantity`, `Discount`, `Profit`) linked via foreign keys.
* **`Dim_Product`**: Product hierarchy (`Product_ID`, `Category`, `Sub_Category`, `Product_Name`).
* **`Dim_Customer`**: Customer profiles and segmentation (`Customer_ID`, `Customer_Name`, `Segment`).
* **`Dim_Region`**: Geographic hierarchy (`Postal_Code`, `City`, `State`, `Region`, `Country`).
* **`Dim_Date`**: Continuous calendar dimension (`Date_Key`, `Year`, `Quarter`, `Month`, `Day`, `Month_Name`, `Day_Name`).

![Star Schema Diagram](Star%20Schema.png)

---

## 📈 Key Performance Indicators (KPIs)

| Metric | Result | Description |
| :--- | :---: | :--- |
| **Total Sales** | **$501,239.89** | Gross revenue generated across all Central region orders |
| **Average Profit** | **$17.09** | Mean net profit per transaction line item |
| **Maximum Sales** | **$17,499.95** | Highest single-order sales value recorded |
| **Discount Percentage** | **24.04%** | Overall average discount rate across all orders |

---

## 🔍 Key Business Insights & Recommendations

1. **The Texas & Illinois Profitability Paradox:** Texas ($170,188) and Illinois ($80,166) lead in sales volume but are the **only loss-making states** (-$25,729 and -$12,608 respectively) due to heavy discounting.
2. **Discount Impact by Category:** **Furniture** averages a **29.74%** discount rate, severely eroding margins, whereas **Technology** maintains a disciplined **13.31%** average discount with high profitability.
3. **B2B Segment Efficiency:** **Corporate** (~11.8% margin) and **Home Office** (~13.6% margin) deliver more than **3x the profit margin** of the **Consumer** segment (~3.4% margin).
4. **Actionable Recommendations:** Cap maximum discounts below 15–20% in Texas and Illinois, prioritize B2B retention in Corporate/Home Office segments, and align inventory levels with Q3/Q4 seasonal demand peaks.

---

## 📂 Repository Structure

* `Fact and Dimension Tables.sql` — DDL & ETL scripts creating the 3NF Star Schema and populating all 5 tables.
* `SQL Query Development.sql` — 14+ analytical queries using `JOIN`, `CASE`, nested `Subqueries`, `CTEs`, and KPI calculations.
* `Central Superstore Sales & Profitability Analysis.pdf` — Full executive report containing KPIs, insights, recommendations, and schema documentation.
* `Star Schema.png` — Entity-Relationship diagram exported from SQL Server Management Studio (SSMS).
* `Central_Superstore.xlsx` — Raw source dataset.

---

## 👨‍💻 Author

**Amr Abdel Majeed Abdullah Ramadan**  
*Data Analyst & Computer Systems Engineering Student*  
 
* **LinkedIn:** [amr-abdel-majeed-ramadan](https://www.linkedin.com/in/amr-abdel-majeed-ramadan)
