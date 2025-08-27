--Which contract type (Month-to-month, One year, Two year) has the highest churn?
SELECT contract,COUNT(*) AS total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY contract
ORDER BY churn_rate DESC;

--Does paperless billing impact churn?
SELECT paperless_billing,COUNT(*) AS total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY paperless_billing
ORDER BY churn_rate DESC;

--Which payment method is linked to highest churn (Credit Card, Bank Transfer, Electronic Check, etc.)?
SELECT payment_method,COUNT(*) AS total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churn_customers,
ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*),2) AS churn_rate
FROM customers
GROUP BY payment_method
ORDER BY churn_rate DESC;
