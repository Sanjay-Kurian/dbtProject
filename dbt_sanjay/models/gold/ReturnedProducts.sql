SELECT sale.customer_sk, sale.product_sk, dt.date AS sale_date, dt2.date AS returned_date, sale.net_amount, ret.refund_amount, ret.refund_amount - sale.net_amount AS cost_to_company,
        ret.return_reason, {{return_age('ret.date_sk', 'sale.date_sk')}} AS days_since_bought
FROM {{ ref("bronze_sales") }} AS sale
JOIN {{ ref("bronze_returns") }} AS ret
ON sale.sales_id = ret.sales_id
JOIN {{ ref("bronze_date")}} AS dt
ON sale.date_sk = dt.date_sk
JOIN {{ ref("bronze_date")}} AS dt2
ON ret.date_sk = dt2.date_sk
ORDER BY customer_sk