# Retail Sales & Profitability Analysis

An end-to-end data analytics project analyzing retail sales, profitability, products, customers, geography, discounting, and shipping performance using Python, SQL, and Power BI.

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-DAX-F2C811?logo=powerbi&logoColor=black)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter&logoColor=white)

This project takes a global retail transaction dataset (2011–2014) and works through it the way a real business analysis would — cleaning the raw data, answering defined business questions with SQL, exploring the data further in Python, and building an interactive Power BI dashboard on top of it. The focus is on sales performance, profitability by product and category, customer and geographic patterns, and how discounting and shipping choices relate to the bottom line.

### Dashboard Preview

*Screenshots below are placeholders — replace with actual exports from `Retail_Sales_Profitability_Dashboard.pbix` once added to the repository.*

| Executive Overview | Product & Profitability | Customer, Geography & Operations |
|---|---|---|
| ![Executive Overview](images/executive-overview.png) | ![Product & Profitability](images/product-profitability.png) | ![Customer, Geography & Operations](images/customer-geography-operations.png) |

## Key Results

| Area | Finding |
|---|---|
| Growth | Sales grew from ~$2.26M (2011) to ~$4.30M (2014), with profit margin holding steady around 11–12% |
| Category profit | Technology is the strongest category (~$663.8K profit, 13.99% margin); Furniture has the weakest margin (6.98%) |
| Loss-making products | Furniture–Tables has a negative total profit (~−$64.1K); ~3,000 SKUs are loss-making overall |
| Discounting | Margin turns negative once discounts go above ~20–30% (orders discounted 30%+ average around −51% margin) |
| Geography | APAC and EU are the most profitable markets; EMEA is comparatively weak relative to its sales |

## Quick Navigation

[Project Overview](#project-overview) · [What I Did](#what-i-did) · [Business Problem](#business-problem) · [Business Questions](#business-questions) · [Project Objectives](#project-objectives) · [Dataset](#dataset) · [Tools & Technologies](#tools--technologies) · [Project Workflow](#project-workflow) · [Data Cleaning](#data-cleaning--preparation) · [SQL Analysis](#sql-analysis) · [Python Analysis](#python-analysis) · [Power BI Dashboard](#power-bi-dashboard) · [Key KPIs](#key-kpis) · [Key Insights](#key-insights) · [Recommendations](#business-recommendations) · [Deliverables](#project-deliverables) · [Repository Structure](#repository-structure) · [Limitations](#limitations) · [Future Improvements](#future-improvements) · [Skills Demonstrated](#skills-demonstrated) · [Author](#author)

## Project Overview

This project works through a global retail transaction dataset covering January 2011 to December 2014. The goal was to understand how the business is performing on sales and profit, which products and categories are making or losing money, how customer segments and geographic markets compare, and how discounting and shipping choices relate to profitability.

The workflow followed a standard analytics pipeline:

Raw Data → Data Cleaning (Python) → SQL Business-Question Analysis → Python EDA → Power BI Dashboard → Business Insights & Recommendations

Each stage builds on the previous one — the cleaned dataset produced in Python feeds both the SQL queries and the Power BI dashboard, so the same KPIs can be checked consistently across all three tools.

## What I Did

- Loaded and inspected the raw dataset, checked for missing values, duplicates, and incorrect data types.
- Cleaned mixed-format dates and comma-formatted sales values, and engineered `profit_margin` and `shipping_days` as new fields.
- Wrote and ran 10 SQL queries in PostgreSQL to answer the defined business questions (KPIs, yearly trend, category/sub-category, segments, markets, discount ranges, shipping modes, product profitability).
- Explored the cleaned dataset in Python (Pandas, Matplotlib, Seaborn) and cross-checked the results against the SQL output.
- Built a three-page Power BI dashboard with KPI cards, slicers, and DAX measures.
- Pulled the findings together into evidence-based insights and recommendations, and documented limitations and possible next steps.

## Business Problem

The raw transaction data by itself doesn't tell a business much. Without structured analysis, it's hard to answer basic questions like whether the business is growing, which products or categories are actually profitable, whether certain markets or segments deserve more focus, and whether discounting is helping or hurting margins. This project structures the raw data into answerable business questions and turns it into KPIs, SQL queries, and an interactive dashboard that management, sales, product, and operations teams could use to make more informed decisions.

## Business Questions

**Sales & Profitability**
- What is the overall sales, profit, margin, order, and customer performance?
- How have sales and profit changed year by year (2011–2014)?
- Which categories and sub-categories contribute the most (and least) to profit?

**Product Performance**
- Which products generate the highest total profit?
- Which products have high sales but negative profit?
- Which products are consistently loss-making?

**Customer Performance**
- Which customer segments generate the highest sales and profit?

**Geographic Performance**
- Which markets and regions are the most profitable?
- Which geographic areas are comparatively weaker?

**Discount & Profitability**
- How is discount level associated with profit margin?
- Which discount ranges are associated with weak or negative margins?

**Shipping & Operations**
- How does shipping mode affect delivery time, cost, and profitability?

## Project Objectives

1. Clean and validate the raw transaction dataset and prepare it for analysis.
2. Answer the defined business questions using SQL (PostgreSQL).
3. Explore the data in Python to support and cross-check the SQL findings.
4. Build an interactive Power BI dashboard with KPI cards and slicers.
5. Turn the analysis into evidence-based findings and practical recommendations.
6. Document the workflow so every metric and query can be explained and reproduced.

## Dataset

The dataset is a set of global retail order-line transactions. Each row represents a product line within an order.

| Data Area | Example Fields |
|---|---|
| Orders | order_id, order_date, ship_date, order_priority |
| Customers | customer_name, segment |
| Products | product_id, product_name, category, sub_category |
| Sales & Profit | sales, quantity, discount, profit |
| Shipping | ship_mode, shipping_cost, shipping_days |
| Geography | market, region, country, state |
| Time | year |

- **Raw file:** `Retail_Sales_Inventory_Analysis.csv`
- **Cleaned file:** `Retail_Sales_Profitability_Cleaned.csv`
- **Categories:** Technology, Office Supplies, Furniture
- **Segments:** Consumer, Corporate, Home Office
- **Markets:** APAC, EU, US, LATAM, Africa, EMEA, Canada
- **Ship modes:** Same Day, First Class, Second Class, Standard Class
- **Analysis period:** January 2011 – December 2014
- **Scale:** 51,290 transaction records, 25,035 distinct orders, 795 unique customers

`profit_margin` and `shipping_days` are engineered fields — they aren't in the raw data and were calculated during cleaning (`profit_margin = profit / sales * 100`, `shipping_days = ship_date - order_date`).

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Python (Pandas, NumPy) | Data loading, quality checks, cleaning, feature engineering |
| Matplotlib, Seaborn | Exploratory charts and visualizations |
| SQL (PostgreSQL) | Structured business-question queries |
| Power BI | Interactive dashboard and DAX KPI measures |
| Jupyter Notebook | Python analysis workflow |

## Project Workflow

```
Raw Dataset (Retail_Sales_Inventory_Analysis.csv)
        ↓
Data Quality Checks (missing values, duplicates, types)
        ↓
Data Cleaning & Feature Engineering (Python)
        ↓
Cleaned Dataset Export (CSV + PostgreSQL)
        ↓
SQL Business-Question Analysis
        ↓
Python Exploratory Data Analysis
        ↓
Power BI Data Model, DAX Measures & Dashboard
        ↓
Findings & Business Recommendations
```

## Data Cleaning & Preparation

Done in Python using Pandas, following the notebook workflow:

- Checked the raw dataset (51,290 rows, 21 columns) for missing values, duplicates, and data types.
- Converted mixed-format order and ship dates using day-first parsing.
- Cleaned the `sales` column, which had comma-formatted numbers, into a proper numeric type.
- Engineered `profit_margin` (profit ÷ sales × 100) and `shipping_days` (ship date − order date).
- Validated the final dataset — zero missing values — and exported it as a cleaned CSV (51,290 rows × 23 columns) and to PostgreSQL for SQL and Power BI.

## SQL Analysis

SQL (PostgreSQL) was used to answer the project's business questions directly against the cleaned table with aggregations, `GROUP BY`, `ORDER BY`, `HAVING`, `CASE` statements, a CTE with `percentile_cont`, and `NULLIF` for safe division. Ten queries were written, covering:

1. Overall sales and profitability KPIs
2. Year-over-year sales and profit trend
3. Category and sub-category profitability
4. Customer segment performance
5. Market and region profitability
6. Discount-range impact on profitability (`CASE` buckets)
7. Shipping mode performance (days, cost, sales, profit)
8. Top 20 products by profit
9. High-sales, negative-profit products (CTE + `percentile_cont` threshold)
10. Consistently loss-making products (`HAVING SUM(profit) < 0`)

File: [`Retail_Sales_Inventory_Analysis.sql`](Retail_Sales_Inventory_Analysis.sql)

## Python Analysis

Python was used for the cleaning stage described above and for exploratory analysis to validate and visualize the same questions being answered in SQL. Pandas handled aggregations, and Matplotlib/Seaborn were used to chart:

- Yearly sales and profit trends
- Category and sub-category sales, profit, and margin
- Customer segment and market/country performance
- Discount-range aggregation and margin patterns
- Ship-mode comparisons (orders, days, cost, sales, profit)
- Product rankings (top profit, high-sales/negative-profit, loss-making)

Python results were cross-checked against the SQL output for the same metrics before building the dashboard.

File: [`retail_sales_profitability_analysis.ipynb`](retail_sales_profitability_analysis.ipynb)

## Power BI Dashboard

The dashboard was built from the cleaned dataset and has three pages with global slicers for Year, Market, Category, and Segment, plus DAX measures for the core KPIs.

File: [`Retail_Sales_Profitability_Dashboard.pbix`](Retail_Sales_Profitability_Dashboard.pbix)

### Dashboard Pages

**Executive Overview**
Purpose: A high-level snapshot of business scale, growth, and profitability.
Focus areas:
- Total Sales, Total Profit, Total Orders, Profit Margin, Average Order Value (with year-over-year comparisons)
- Quarterly Sales & Profit Trend (2011–2014)
- Profit by Category
- Sales & Profit by Segment
- Top 10 Regions by Profit

**Product & Profitability**
Purpose: Identify which products and sub-categories drive or drag profit, and how discount level relates to margin.
Focus areas:
- Profit by Sub-Category
- Sales vs Profit by Products (scatter, by category)
- Discount vs Profitability
- Top 10 Products by Profit
- Loss-Making Products (Top 10 by lowest profit)

**Customer, Geography & Operations**
Purpose: Compare customer segments, markets, regions, and shipping performance.
Focus areas:
- Sales & Profit by Customer Segment
- Profit by Market and by Region
- Shipping Mode Performance (average days and cost)
- Sales by Top 10 Countries
- Order Priority Distribution

## Key KPIs

| KPI | Definition |
|---|---|
| Total Sales | Sum of sales |
| Total Profit | Sum of profit |
| Profit Margin | Profit ÷ Sales × 100 |
| Total Orders | Distinct order_id |
| Total Customers | Distinct customer_name |
| Average Order Value | Total Sales ÷ Total Orders |
| Average Shipping Days | Mean of (ship date − order date) |
| Average Shipping Cost | Mean of shipping_cost |
| Average Discount | Mean discount (dashboard) |
| Fast Shipping Rate | Share of orders on faster ship modes |
| Loss-Making Products | Count of products with negative total profit |

## Key Insights

- **Growth:** Sales and profit increased every year from 2011 to 2014 (sales grew from about $2.26M to $4.30M), with profit margin staying in a fairly narrow 11–12% range.
- **Category profitability:** Technology is the strongest category, contributing around $663.8K in profit at a 13.99% margin. Furniture has the weakest margin (6.98%) despite generating similar sales to Technology.
- **Loss-making products:** The Furniture–Tables sub-category shows a negative total profit (around −$64.1K), and the dashboard identifies roughly 3,000 loss-making products at the SKU level, concentrated in Machines and Tables.
- **Discounting:** Profit margin declines as discount level increases. Orders with no discount had a margin of roughly 25%, while orders discounted above 30% had an aggregate negative margin (around −51%).
- **Geography:** APAC and EU are the most profitable markets, while EMEA is comparatively weak relative to its sales.
- **Customer segments:** Consumer is the largest segment by sales, profit, customer count, and order count.
- **Shipping:** There's a clear speed-versus-cost trade-off — Same Day and First Class shipping cost more per order, while Standard Class has the lowest average cost and carries the majority of order volume and profit.

## Business Recommendations

- Prioritize and protect Technology, since it's the strongest profit-generating category.
- Review pricing, cost, and discounting for Furniture–Tables and other loss-making products identified in the analysis, since they're dragging down overall profitability.
- Introduce margin-aware discount controls, since discounts above roughly 20–30% are associated with negative profit rather than just lower profit.
- Investigate why EMEA underperforms relative to its sales, while continuing to invest in the stronger APAC and EU markets.
- Balance delivery speed against cost — evaluate whether Same Day and First Class shipping are being used appropriately relative to order value.

These are directions suggested by the data rather than final business decisions, and would need to be validated with actual business context before being acted on.

## Project Deliverables

| Deliverable | File |
|---|---|
| Raw Dataset | `Retail_Sales_Inventory_Analysis.csv` |
| Cleaned Dataset | `Retail_Sales_Profitability_Cleaned.csv` |
| SQL Analysis | `Retail_Sales_Inventory_Analysis.sql` |
| Python Notebook | `retail_sales_profitability_analysis.ipynb` |
| Power BI Dashboard | `Retail_Sales_Profitability_Dashboard.pbix` |
| Business Requirements Document | `Retail_Sales_Profitability_Analysis_BRD.pdf` |
| Project Report | `Retail_Sales_Profitability_Analysis_Report.pdf` |
| Presentation | `Retail-Sales-and-Profitability-Analysis.pptx` |

## Repository Structure

```
Retail-Sales-Profitability-Analysis/
│
├── README.md
├── Retail_Sales_Inventory_Analysis.csv
├── Retail_Sales_Profitability_Cleaned.csv
├── Retail_Sales_Inventory_Analysis.sql
├── retail_sales_profitability_analysis.ipynb
├── Retail_Sales_Profitability_Dashboard.pbix
├── Retail_Sales_Profitability_Analysis_BRD.pdf
├── Retail_Sales_Profitability_Analysis_Report.pdf
└── Retail-Sales-and-Profitability-Analysis.pptx
```

## How to Explore This Repository

1. Start with this `README.md` for a quick overview of the project.
2. Read the [BRD](Retail_Sales_Profitability_Analysis_BRD.pdf) to understand the business requirements, scope, and objectives.
3. Open the [SQL file](Retail_Sales_Inventory_Analysis.sql) to see how the business questions were answered.
4. Open the [Python notebook](retail_sales_profitability_analysis.ipynb) for the cleaning process and exploratory analysis.
5. Open the [Power BI dashboard](Retail_Sales_Profitability_Dashboard.pbix) for the interactive report.
6. Review the [project report](Retail_Sales_Profitability_Analysis_Report.pdf) or the [presentation](Retail-Sales-and-Profitability-Analysis.pptx) for the full write-up of findings and recommendations.

## Limitations

- The dataset only covers 2011–2014, so findings describe historical performance and may not reflect current conditions.
- The analysis is descriptive and diagnostic — it identifies patterns and associations, not causal relationships (for example, the discount-margin relationship is an association, not a proven cause-and-effect).
- No forecasting or predictive modeling was performed.
- No customer retention or lifetime value analysis was done.
- Full cost breakdowns (COGS) beyond line-level profit weren't available.
- External factors like competition, marketing campaigns, or macroeconomic conditions aren't part of the dataset.

## Future Improvements

These were not part of the current project but would be reasonable next steps:

- Sales and profit forecasting using time-series methods.
- Customer retention and repeat-purchase analysis (e.g., RFM segmentation).
- SKU-level monitoring/alerts for products that stay loss-making over time.
- What-if analysis on pricing and discounting under margin constraints.
- Optimizing ship-mode mix by order value and region.
- Automated Power BI dataset refresh.

## Skills Demonstrated

**Technical Skills**
- SQL (aggregations, GROUP BY/HAVING, CASE, CTEs, percentile_cont, NULLIF)
- Python (Pandas, NumPy) for data cleaning and feature engineering
- Matplotlib and Seaborn for exploratory visualization
- Power BI (data modeling, DAX measures, interactive dashboards, slicers)

**Analytical Skills**
- Translating a business problem into specific business questions
- KPI definition and calculation
- Profitability, product, customer, and geographic analysis
- Discount and shipping impact analysis
- Cross-checking results across tools (Python vs SQL) for consistency

**Documentation Skills**
- Business requirements documentation
- Structured analytical reporting
- Communicating findings and recommendations for a non-technical audience

## Author

**Rudra Pathade**
Aspiring Data Analyst | Python · SQL · Power BI

- LinkedIn: [https://www.linkedin.com/in/rudra-pathade-b12951332/]
- GitHub: [https://github.com/rudra-pathade]
- Email: [[rudrapathade251@gamil.com](https://github.com/rudra-pathade)]
