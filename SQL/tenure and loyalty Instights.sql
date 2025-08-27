--What is churn rate across tenure groups (0–1 year, 1–2 years, …)?
SELECT tenure_group,churn,COUNT(*) as total_cutomers,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY tenure_group), 2) AS percentage
FROM customers
GROUP BY churn,tenure_group
ORDER BY percentage desc;

--How does churn vary between short-term and long-term customers?
SELECT 
CASE 
WHEN tenure <= 12 THEN 'Short-term' ELSE 'Long-term'
END AS customer_type,
Churn,COUNT(*) AS customer_count,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY 
CASE 
WHEN tenure <= 12 THEN 'Short-term' ELSE 'Long-term' END), 2) AS percentage
FROM customers
GROUP BY customer_type, churn
ORDER BY customer_type, churn;
