SELECT customer_sk, CONCAT(first_name,' ', last_name) AS full_name, gender, email, phone, loyalty_tier, signup_date
FROM {{ ref('bronze_customers') }}