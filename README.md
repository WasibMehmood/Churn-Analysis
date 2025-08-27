Telco Customer Churn Analysis

Tools Used: Python, PostgreSQL (SQL), Power BI
Dataset: Telco Customer Churn (Kaggle)

Project Overview

Customer churn is a major challenge for subscription-based businesses like telecom companies. In this project, I analyzed Telco’s customer dataset to:

Understand factors driving churn.

Identify at-risk customer profiles.

Estimate revenue loss due to churn.

Provide actionable recommendations using SQL, Python, and Power BI.

Workflow

Data Cleaning & EDA (Python)

Handled missing values in TotalCharges.

Created new features: TenureGroup, ServiceType (single vs multi-service).

Exported cleaned dataset → loaded into PostgreSQL.

Business Insights (SQL Queries)

Wrote SQL queries to uncover churn patterns by demographics, services, and contracts.

Predictive Modeling (Python)

Logistic Regression to identify key churn drivers.

Visualization (Power BI)

Built a churn dashboard with KPIs, churn breakdowns, and revenue impact.

 Key Insights
1. Overall Churn

26.5% churn rate (1,697 of 7,043 customers).

 1 in 4 customers left the company.

2. Demographics

Senior Citizens churn more (41%) than younger customers (24%).

Having no partner churn more (32%) than having partner (19%).

3. Customer Tenure

Churn is highest in first year (0–12 months: 47% churn).

Long-term customers (>5 years) churn far less (6%).

4. Internet Service

Fiber Optic customers churn the most (42%).

DSL churn is low (19%), while customers with no internet churn very little.

5. Services & Add-ons

Customers with Tech Support or Online Security churn significantly less (~15%).

Lack of these services increases churn risk.

Multi-service customers churn less than single-service ones.

6. Contracts & Billing

Month-to-Month contracts have the highest churn (43%).

One-Year (12%) and Two-Year contracts (3%) retain customers much better.

Paperless Billing + Electronic Check is strongly associated with churn.

7. Financial Impact

Average MonthlyCharges of churned customers: $74.4.

Estimated monthly revenue lost: $122,608.

Annualized → $1.47M lost per year due to churn.

8. High-Paying Loyal Customers

Even high-value customers (long tenure + high TotalCharges) can churn — often linked to contract type or poor service support.

9. At-Risk Customer Profile (Most Likely to Churn)

Customers are most at risk if they are:

On Month-to-Month contracts.

Using Fiber Optic internet.

Paying via Electronic Check.

No Tech Support / No Online Security.

Paying high monthly charges (> $70).

With short tenure (< 1 year).s