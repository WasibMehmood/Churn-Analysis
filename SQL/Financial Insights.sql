--How does average MonthlyCharges differ between churned vs. retained customers?
SELECT 
COUNT(*) AS total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM customers
GROUP BY churn
ORDER BY avg_monthly_charges DESC;

--What is the total revenue lost due to churn?
SELECT 
SUM(monthly_charges) AS total_monthly_revenue_lost_,
ROUND(AVG(monthly_charges), 2) AS avg_monthly_revenue_per_churned_customer,
COUNT(*) AS churned_customers
FROM customers
WHERE churn = 'Yes';
