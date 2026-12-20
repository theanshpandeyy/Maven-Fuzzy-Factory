# Maven Fuzzy Factory: E-commerce Performance, Marketing & Profitability Analysis

*An end-to-end data analytics project using MySQL, Excel and Power BI*

---

## Disclaimer

Maven Fuzzy Factory is a fictional e-commerce business used for this educational portfolio project. The analysis is based on a provided dataset and is intended for learning and demonstration purposes. The business metrics and financial figures presented in this project should not be interpreted as the actual performance of a real-world company.

---

## Project Overview

This project focuses on analyzing the business performance of Maven Fuzzy Factory, an e-commerce business, using SQL and Power BI.

The objective was to transform raw website activity, order, product and refund data into meaningful business insights that help understand website conversion performance, marketing channel effectiveness, customer purchasing behaviour and product profitability.

The project follows an end-to-end data analytics workflow, starting with business requirement definition and data validation, followed by SQL-based business analysis, result cross-checking in Excel and the development of an interactive Power BI dashboard.

The final outcome is a two-page business intelligence dashboard designed to communicate important performance metrics and support data-driven business decisions.

---

## My Thinking Process

Rather than starting directly with charts and dashboards, I began by understanding the business requirements and defining the questions the analysis needed to answer.

I prepared a Business Requirements Document (BRD) to establish the project's scope, business objectives and analytical requirements before working with the data.

After understanding the requirements, I examined the available datasets, imported the six tables into MySQL and performed data validation to check data quality and relational integrity.

I then used SQL to investigate the business questions through joins, aggregations, CTEs, conditional logic and window functions.

Excel was used to cross-check and validate the SQL analysis results. Finally, I developed a two-page Power BI dashboard to present the findings in a clear and interactive format.

The focus throughout the project was not just to calculate metrics, but to understand what those metrics reveal about business performance.

---

## Business Problem

The business needs a consolidated understanding of its website performance, marketing effectiveness, conversion funnel and product profitability.

Without a structured analytical view, it becomes difficult to identify where potential customers drop off, which traffic sources and campaigns perform better, how device performance differs and which products contribute most to revenue and profit.

The objective of this project is to analyze these areas and identify opportunities for improving conversion performance and business profitability.

---

## Business Questions Answered

1. How do website sessions, orders and conversion rates change over time?
2. Which traffic sources and marketing campaigns generate better conversion rates?
3. How does website conversion performance differ between desktop and mobile devices?
4. At which stages of the website funnel do visitors drop off?
5. What are the overall revenue, cost of goods sold, gross profit and refund amounts?
6. Which products generate the highest revenue and gross profit, and how do their margins and refunds compare?
7. How do single-item and multi-item orders differ in revenue and average order value, and which products are frequently purchased together?

---

## Key Findings & Business Insights

### 1. Overall Website Performance

- The website recorded **472,871 sessions** and **32,313 orders**.
- Overall session conversion rate was **6.83%**.
- The business generated a substantial volume of website traffic, but conversion performance varied across different channels and devices.

### 2. Marketing Channel Performance

- Brand campaigns recorded a **7.79% conversion rate**.
- Non-brand campaigns recorded a **6.71% conversion rate**.
- The gsearch traffic source generated 316,035 sessions with a **6.75% conversion rate**.
- Socialbook recorded a comparatively lower conversion rate of **3.21%**.

### 3. Device Performance

- Desktop conversion rate: **8.50%**.
- Mobile conversion rate: **3.09%**.

The difference highlights an opportunity to investigate and improve the mobile user experience and purchasing journey.

### 4. Website Conversion Funnel

| Funnel Stage | Sessions |
|---|---:|
| Product Pages | 261,231 |
| Cart | 94,953 |
| Shipping | 64,484 |
| Billing | 52,058 |
| Thank You | 32,313 |

- Product-to-Cart conversion: **36.35%**.
- Cart-to-Shipping conversion: **67.91%**.
- Shipping-to-Billing conversion: **80.73%**.
- Billing-to-Thank You conversion: **62.07%**.

The largest proportional drop-off occurs between product pages and cart, making this an important area for further investigation.

### 5. Revenue & Profitability

| Metric | Result |
|---|---:|
| Total Revenue | $1,938,509.75 |
| Cost of Goods Sold | $722,370.25 |
| Gross Profit | $1,216,139.50 |
| Refund Amount | $85,338.69 |

The business generated over $1.2 million in gross profit before considering refunds and other operating expenses.

### 6. Product Performance

- The Original Mr. Fuzzy generated the highest revenue of **$1,211,057.74**.
- Birthday Sugar Panda recorded the highest gross profit margin at **68.49%**.
- Forever Love Bear generated **$347,702.04** in revenue.
- Product-level performance shows that revenue contribution and gross profit margin can vary significantly across products.

### 7. Single-Item vs Multi-Item Orders

| Order Type | Orders | Revenue | Average Order Value |
|---|---:|---:|---:|
| Single-item | 24,601 | $1,250,207.99 | $50.82 |
| Multi-item | 7,712 | $688,301.76 | $89.25 |

Multi-item orders recorded approximately **75.6% higher average order value** than single-item orders.

The Original Mr. Fuzzy and Hudson River Mini Bear were the most frequently purchased product combination, appearing together in 3,142 orders.

---

## Data Source & Dataset Description

The project uses the Maven Fuzzy Factory e-commerce dataset containing six relational tables.

| Table | Rows | Description |
|---|---:|---|
| products | 4 | Product information |
| website_sessions | 472,871 | Website session and traffic information |
| website_pageviews | 1,188,124 | Website pageview activity |
| orders | 32,313 | Order-level information |
| order_items | 40,025 | Individual products within orders |
| order_item_refunds | 1,731 | Refund transaction information |

**Total records: 1,745,064 across six tables.**

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data validation, relational analysis and business queries |
| MySQL Workbench | Database management and SQL query execution |
| Microsoft Excel | Cross-checking and validation of SQL analysis results |
| Power BI Desktop | Interactive two-page business intelligence dashboard |
| DAX | KPI calculations and dashboard measures |

---

## Core Concepts Demonstrated

- Relational database management
- Data import and validation
- Duplicate and primary key checks
- Foreign key and orphan record validation
- SQL joins and CTEs
- Aggregate functions and conditional logic
- Window functions and ranking
- Conversion rate analysis
- Marketing channel and campaign analysis
- Website funnel and drop-off analysis
- Revenue and gross profit analysis
- Product profitability and refund analysis
- Cross-selling and average order value analysis
- Power BI dashboard design and data visualization
- DAX measures and KPI development

---

## Data Validation & Preparation

After importing the datasets into MySQL, data validation was performed to ensure that the tables were suitable for relational analysis.

The validation process included:

- Checking record counts across all six imported tables.
- Identifying duplicate records and checking primary key uniqueness.
- Validating primary key constraints.
- Checking foreign key relationships between related tables.
- Identifying orphan records and verifying referential integrity.
- Confirming that the required relationships were established successfully.

The validation checks were completed successfully, and the required primary and foreign key constraints were created.

Microsoft Excel was additionally used to cross-check selected SQL results.

---

## Project Workflow

**Step 1 — Business Requirements Document (BRD)**

Defined the business problem, project objectives, scope and key business questions before starting the technical analysis.

**Step 2 — Data Import & Validation**

Imported six CSV datasets into MySQL, verified row counts, checked duplicates and key constraints, and validated relationships between tables.

**Step 3 — SQL Business Analysis**

Performed seven business analyses covering website performance, marketing channels, device conversion, funnel performance, financial metrics, product profitability and cross-selling behaviour.

**Step 4 — Result Cross-Checking**

Used Excel to cross-check selected SQL outputs and validate the calculated business metrics.

**Step 5 — Power BI Dashboard Development**

Created a two-page interactive dashboard with business KPIs, trend analysis, marketing performance, funnel visualization and product profitability metrics.

---

## Dashboard Structure

### Page 1 — Performance Overview

Provides an overview of website performance and conversion behaviour.

**Key components:**
- Total Sessions
- Total Orders
- Session Conversion Rate
- Cart-to-Order Conversion Rate
- Monthly Sessions & Orders Trend
- Traffic Source Conversion Rate
- Website Conversion Funnel
- Device Performance
- Campaign Performance

### Page 2 — Revenue & Profitability

Focuses on the financial performance of the business and product-level profitability.

**Key components:**
- Total Revenue
- Cost of Goods Sold
- Gross Profit
- Refund Amount
- Monthly Revenue & COGS Trend
- Monthly Gross Profit Trend
- Monthly Refund Trend
- Product-wise Revenue & Profitability

---

## Business Recommendations

Based on the findings, the following actions could be investigated:

1. **Improve Mobile Conversion:** Investigate mobile usability, navigation, page performance and checkout experience because mobile conversion is considerably lower than desktop.
2. **Optimize Product Pages:** Examine product descriptions, pricing, images and calls to action to understand the large drop-off between product pages and cart.
3. **Review Marketing Channel Performance:** Investigate the performance and quality of traffic from different sources, particularly lower-converting channels.
4. **Improve Checkout Completion:** Examine the billing-to-confirmation drop-off and identify possible checkout friction.
5. **Promote Product Bundles:** Explore relevant product combinations and cross-selling opportunities to increase average order value.
6. **Monitor Product Profitability:** Consider both revenue contribution and gross profit margin when making product-level business decisions.
7. **Monitor Refund Performance:** Investigate refund patterns to identify opportunities to improve product and order experience.

---

## How to Reproduce This Project

1. Download or extract the dataset ZIP file from this repository.
2. Import the six CSV files into MySQL.
3. Execute the SQL analysis file to perform validation and reproduce the business queries.
4. Cross-check selected analytical results using Excel.
5. Open the Power BI dashboard file in Power BI Desktop.
6. If required, update the data source connection to your local MySQL environment and refresh the report.

---

## Repository Structure

```text
Maven-Fuzzy-Factory/
│
├── Maven_Fuzzy_Factory_BRD.pdf
├── Maven_Fuzzy_Factory Dataset.zip
├── Maven_Fuzzy_Factory_SQL_Analysis.sql
├── Maven_Fuzzy_Factory_Dashboard.pbix
├── Maven_Fuzzy_Factory_Dashboard.pdf
└── README.md
```

---

## Project Limitations

- Advertising spend data was not available; therefore, actual marketing ROI and ROAS could not be calculated.
- Some traffic attribution values are unavailable or classified as Unknown.
- Funnel drop-offs identify where sessions decrease but do not independently establish the reasons behind those drop-offs.
- Refund amounts are analyzed separately and should not be interpreted as a complete accounting measure of net profit.
- Product-level comparisons may be influenced by differences in product availability and launch periods.
- Cross-selling patterns indicate purchasing associations and do not establish causation.

---

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from understanding business requirements and validating relational datasets to performing SQL-based analysis and developing an interactive Power BI dashboard.

By analyzing website performance, marketing channels, conversion funnels, revenue, profitability and cross-selling behaviour, the project translates raw e-commerce data into actionable business insights.

It also demonstrates the importance of combining technical SQL skills, data validation practices and business-focused dashboard development to support informed decision-making.

---

**Project:** Maven Fuzzy Factory — E-commerce Performance, Marketing & Profitability Analysis

**Tools:** MySQL | Excel | Power BI | DAX
