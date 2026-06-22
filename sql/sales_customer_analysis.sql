SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS order_month,
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY order_month
ORDER BY order_month;
SELECT
    `Customer.ID`,
    `Customer.Name`,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM superstore
GROUP BY `Customer.ID`, `Customer.Name`
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    `Customer.ID`,
    `Customer.Name`,
    ROUND(SUM(Sales), 2) AS total_spent,
    CASE
        WHEN SUM(Sales) >= 10000 THEN 'High Value'
        WHEN SUM(Sales) BETWEEN 5000 AND 9999 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM superstore
GROUP BY `Customer.ID`, `Customer.Name`;
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM superstore
GROUP BY Region
ORDER BY total_revenue DESC;