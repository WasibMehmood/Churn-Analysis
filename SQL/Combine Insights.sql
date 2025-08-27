--Which customer segment (e.g., Fiber optic + Month-to-month + Electronic Check) has the highest churn?
SELECT internet_service,contract,payment_method,
COUNT(*) AS total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY internet_service, contract, payment_method
ORDER BY churn_rate DESC
LIMIT 5;

--What combination of services is most common among churned customers?
SELECT phone_service,internet_service,online_security,
tech_support,streaming_tv,streaming_movies,COUNT(*) AS churned_customers
FROM customers
WHERE churn = 'Yes'
GROUP BY phone_service,internet_service,online_security,
tech_support,streaming_tv,streaming_movies
ORDER BY churned_customers DESC
LIMIT 5;

--Do high-paying loyal customers (long tenure, high TotalCharges) still churn?
SELECT 
CASE 
WHEN tenure >= 36 AND total_charges >= (
SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_charges) 
FROM customers
) THEN 'High-Paying Loyal'
ELSE 'Others'
END AS customer_segment,
churn,
COUNT(*) AS customer_count,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY 
CASE 
WHEN tenure >= 36 AND total_charges >= (
SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_charges) 
FROM customers
) THEN 'High-Paying Loyal'
ELSE 'Others'
END), 2) AS churn_rate
FROM customers
GROUP BY customer_segment, churn
ORDER BY customer_segment, churn;

--Can we identify the “at-risk” profile of a customer most likely to churn?
SELECT 
gender,senior_citizen,partner,dependents,internet_service,contract,payment_method,
paperless_billing,churn,
COUNT(*) AS customer_count,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY churn),2) AS pct_within_churn
FROM customers
WHERE churn = 'Yes'
GROUP BY gender, senior_citizen, partner, dependents, internet_service, contract, payment_method, paperless_billing, churn
ORDER BY pct_within_churn DESC
LIMIT 10;
