--Which Internet Service type (DSL, Fiber optic, None) has the highest churn?
SELECT internet_service,COUNT(*) as churn_count,
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY internet_service), 2) AS churn_percentage
FROM customers
WHERE churn = 'Yes'
GROUP BY internet_service
ORDER BY churn_count DESC
LIMIT 1;

--Do customers with multiple services churn less than single-service customers?
SELECT 
CASE
WHEN ( 
    (CASE WHEN phone_service = 'Yes' THEN 1 ELSE 0 END) +
    (CASE WHEN internet_service IN ('DSL','Fiber optic') THEN 1 ELSE 0 END) +
    (CASE WHEN streaming_tv = 'Yes' THEN 1 ELSE 0 END) +
    (CASE WHEN streaming_movies = 'Yes' THEN 1 ELSE 0 END)
) > 1
THEN 'Multi-service'
ELSE 'Single-service'
END AS service_type,
  churn,
  COUNT(*) AS customer_count,
  ROUND(
100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY 
CASE
WHEN ( 
    (CASE WHEN phone_service = 'Yes' THEN 1 ELSE 0 END) +
    (CASE WHEN internet_service IN ('DSL','Fiber optic') THEN 1 ELSE 0 END) +
    (CASE WHEN streaming_tv = 'Yes' THEN 1 ELSE 0 END) +
    (CASE WHEN streaming_movies = 'Yes' THEN 1 ELSE 0 END)
) > 1
THEN 'Multi-service'
ELSE 'Single-service'
END),2)
AS churn_percent
FROM customers
GROUP BY service_type, churn
ORDER BY service_type, churn;

--Which add-on services (Tech Support, Online Security, etc.) reduce churn?
SELECT
    'Online Security' AS service,
    online_security AS subscribed,
    COUNT(*) AS customer_count,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY online_security
UNION ALL
SELECT
    'Online Backup',
    online_backup,
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM customers
GROUP BY online_backup
UNION ALL
SELECT
    'Device Protection',
    device_protection,
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM customers
GROUP BY device_protection
UNION ALL
SELECT
    'Tech Support',
    tech_support,
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM customers
GROUP BY tech_support
UNION ALL
SELECT
    'Streaming TV',
    streaming_tv,
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM customers
GROUP BY streaming_tv
UNION ALL
SELECT
    'Streaming Movies',
    streaming_movies,
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM customers
GROUP BY streaming_movies
ORDER BY service, subscribed;
