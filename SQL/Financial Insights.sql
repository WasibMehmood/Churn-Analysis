--How does average MonthlyCharges differ between churned vs. retained customers?
SELECT 
churn,
ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
ROUND(MIN(monthly_charges), 2) AS min_monthly_charges,
ROUND(MAX(monthly_charges), 2) AS max_monthly_charges
FROM customers
GROUP BY churn;

--What is the total revenue lost due to churn?
SELECT 
SUM(monthly_charges) AS total_monthly_revenue_lost,
ROUND(AVG(monthly_charges), 2) AS avg_monthly_revenue_per_churned_customer,
COUNT(*) AS churned_customers
FROM customers
WHERE churn = 'Yes';

--Do customers with higher TotalCharges churn more or less?
SELECT 
churn,
ROUND(AVG(total_charges), 2) AS avg_total_charges,
ROUND(MIN(total_charges), 2) AS min_total_charges,
ROUND(MAX(total_charges), 2) AS max_total_charges
FROM customers
GROUP BY churn;
