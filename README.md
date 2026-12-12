# Marketing Analysis Dashboard | SQL + Power BI

An interactive Power BI dashboard designed to monitor and analyze marketing performance through key business metrics and visual insights. The dashboard helps stakeholders evaluate campaign effectiveness, identify trends, and support data-driven decision-making.

---

## 🔍 Key findings

Every number below is read off the dashboard screenshots in `images/`, with the year slicer set to **2023**.

- **Conversion rate: 11.58%** for the year, from 22.64% in January down to 4.17% in September and back to 11.54% in December.
- **Reach: 5.00M views, 1.26M clicks and 336.2K likes** over the same period.
- **Average rating: 3.73** across 440 reviews (27 one-star, 36 two-star, 104 three-star, 137 four-star, 136 five-star).
- **Hockey Stick converts best at 21.62%**, Volleyball worst at 3.57%.
- **Climbing Rope is rated highest at 4.1**, Yoga Mat lowest at 3.3.

---

## 🗂️ Data

The source is six CSV exports: `products`, `customers`, `geography`, `customer_reviews`, `engagement_data` and `customer_journey`. They were loaded into a SQL Server database named `Marketing`, and `Marketing.sql` runs the cleaning steps on them before the Power BI model is built on top.

The CSVs are **not** included in this repo and there is no download link recorded for them. The report does not need them: `Marketing.pbix` already contains the imported data model, so it opens and refreshes as it stands. Re-running the SQL from scratch does need the original exports.

Row counts visible in the dashboard: **20 products** and **440 customer reviews** (2023 selection). The row counts for `customers`, `geography`, `engagement_data` and `customer_journey` are not recorded in this repo.

### Files

| File | Contents |
| --- | --- |
| `Marketing.sql` | Analysis script: price bands, customer geography, review text cleanup, engagement split, journey de-duplication. Runs top to bottom against the `Marketing` database. |
| `explore.sql` | The raw `SELECT *` dumps used to profile the tables, kept for reference. |
| `Marketing.pbix` | The Power BI report. |
| `images/` | Dashboard screenshots used below. |

---

## 📌 Project Overview

This dashboard provides a comprehensive overview of marketing performance by consolidating data from multiple sources into a single interactive report.

The report enables users to:

- Monitor overall marketing performance.
- Analyze campaign effectiveness.
- Compare performance across different channels.
- Track KPIs over time.
- Identify trends and business opportunities.
- Support strategic decision-making.

---

## 🛠️ Tools & Technologies

- Power BI
- Power Query
- DAX
- Data Modeling
- SQL
---

## 📈 Key Performance Indicators (KPIs)

- Total Revenue
- Total Sales
- Marketing Spend
- ROI
- Conversion Rate
- Cost per Acquisition (CPA)
- Customer Acquisition
- Campaign Performance
- Monthly Growth
- Channel Performance

---

## 📊 Dashboard Features

- Executive Summary
- Marketing KPI Cards
- Monthly Performance Trend
- Campaign Comparison
- Channel Performance Analysis
- Interactive Filters
- Dynamic Slicers
- Drill-through Navigation

---

## 📂 Data Preparation

The dataset was cleaned and transformed using Power Query by:

- Removing duplicates
- Handling missing values
- Changing data types
- Creating calculated columns
- Optimizing the data model

---

## 📉 Insights

The dashboard helps answer questions such as:

- Which marketing channel generates the highest ROI?
- Which campaign performs best?
- How does marketing spend affect revenue?
- What are the monthly performance trends?
- Which channels require optimization?

---

## 🎯 Business Value

This dashboard enables businesses to:

- Monitor marketing performance in real time.
- Improve campaign effectiveness.
- Optimize marketing budget allocation.
- Make data-driven decisions.
- Increase overall marketing efficiency.

---

## 📷 Dashboard Preview

![Overview](images/Overview.png)
![Conversion Details](images/Conversion%20Details.png)
![Social Media Details](images/Social%20Media%20Details.png)
![Customer Review Details](images/Customer%20Review%20Details.png)

