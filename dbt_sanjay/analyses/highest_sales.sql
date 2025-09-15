SELECT customer.customer_sk, customer.full_name, customer.loyalty_tier, SUM(sales.net_amount) AS total_spend
FROM {{ ref("silver_customers") }} AS customer
JOIN {{ ref("bronze_sales") }} AS sales
ON customer.customer_sk = sales.customer_sk
GROUP BY 1,2,3
ORDER BY total_spend DESC