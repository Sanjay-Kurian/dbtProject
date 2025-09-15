SELECT st.store_name, SUM(sale.net_amount) AS total_revenue
FROM {{ ref("bronze_sales") }} sale
JOIN {{ ref("bronze_store") }} st
ON sale.store_sk = st.store_sk
GROUP BY 1
ORDER BY 2 DESC