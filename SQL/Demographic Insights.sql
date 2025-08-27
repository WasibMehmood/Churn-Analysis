--does churn differ by gender
SELECT gender,churn,count(*) as total_customer,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY gender), 2) AS percentage
FROM customers
GROUP BY churn,gender
ORDER BY gender,churn;

--Do senior citizens churn more than younger customers?
SELECT senior_citizen,churn,COUNT(*) as total_cutomers,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY senior_citizen), 2) AS percentage
FROM customers
GROUP BY churn,senior_citizen
ORDER BY percentage desc;

--Does having a partner or dependents reduce churn?
SELECT partner,churn,COUNT(*) as total_cutomers,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY partner), 2) AS percentage
FROM customers
GROUP BY churn,partner
ORDER BY percentage desc;