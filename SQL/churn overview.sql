SELECT * FROM customers;

--Overall churn Rate 
SELECT ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) 
AS churn_rate_percent
FROM customers;

--How many customers churn VS stayed
SELECT churn,COUNT(*) AS total_churned_customer
FROM customers
GROUP BY churn;
