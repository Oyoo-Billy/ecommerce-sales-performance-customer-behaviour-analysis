/<img width="2000" height="1103" alt="download" src="https://github.com/user-attachments/assets/105f0db4-7871-4cf7-9c3b-588accef454d" />


# E-commerce Sales Performance and Customer Behaviour Analysis

**End-to-End Data Analytics Project | Excel · MySQL · Power BI**

## Project Overview

This project explores e-commerce sales data to understand revenue performance, product contribution, website traffic, marketing channels, device usage, and refunds. The goal was to turn raw data into meaningful business insights that can support decision-making and identify areas for further investigation.

I worked through the full analytics process, from data preparation and SQL-based analysis to data modelling and dashboard development in Power BI.

## Business Questions

- How has revenue changed over time?
- Which products contribute the most to total revenue?
- Which marketing channels drive the most website traffic?
- Which devices do visitors use to access the website?
- How do website sessions relate to recorded orders?
- What does refund activity reveal about sales performance?

## Tools & Technologies

- **Excel** – Data cleaning, preparation, and validation
- **MySQL** – Data querying, analysis, and business metrics
- **Power BI** – Data modelling, interactive dashboard, KPI reporting, and visualisation

## Key Findings

- **$1,938,509.75** in recorded revenue across **32,313 orders**
- **$59.99** average order value
- The Original Mr. Fuzzy contributed approximately **62.5% of recorded revenue**
- Google search (`gsearch`) accounted for approximately **81.8% of recorded website sessions**
- Desktop accounted for approximately **72.9% of website sessions**
- Recorded refunds totalled **$85,338.69** across **1,731 refund records**
- The matched session-to-order data produced a **3.77% rate**, which should not be interpreted as a verified site-wide conversion rate due to incomplete matching between session and order records

## Dashboard

The Power BI dashboard provides an interactive overview of sales and website performance, including:

- KPI cards for orders, revenue, refunds, average order value, sessions, and conversion rate
- Monthly revenue trends
- Product revenue and sales comparison
- Marketing channel traffic
- Device usage breakdown
- Refund analysis

Interactive slicers allow filtering by date, product, and marketing channel.

## Project Structure


data/ — Cleaned datasets
sql/ — SQL queries and analysis
powerbi/ — Power BI dashboard
report/ — Analytical report
screenshots/ — Dashboard screenshots
README.md — Project documentation

## Data Quality & Limitations

The analysis identified a mismatch between website session records and recorded orders. As a result, the session-to-order matching metric is presented with a data limitation rather than treated as a confirmed website conversion rate.

The dataset also contains four products and does not include a product category field, so product analysis focuses on individual products rather than categories.

## Deliverables

- Cleaned datasets
- SQL analysis scripts
- Power BI dashboard
- Analytical report
- Business insights and recommendations

## Conclusion

This project demonstrates the use of Excel, MySQL, and Power BI to prepare, analyse, and visualise business data. It combines data cleaning, SQL analysis, data modelling, dashboard development, and interpretation of findings to highlight sales performance and areas requiring further investigation.

---

*Dataset: Maven Fuzzy Factory (e-commerce database).*
