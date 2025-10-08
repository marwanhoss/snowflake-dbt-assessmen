/*
Model: customer_revenue
Layer: Gold
Description: This model aggregates revenue by customer, creating a business-ready table.
*/

SELECT
    o.customer_key,
    o.customer_name,
    -- Calculate the total revenue using the formula from the assessment
    SUM(l.l_extendedprice * (1 - l.l_discount)) AS total_revenue
FROM
    -- Reference the staging orders model
    {{ ref('stg_orders') }} AS o
-- Join with the lineitem table to access pricing data
JOIN
    {{ source('tpch', 'lineitem') }} AS l ON o.o_orderkey = l.l_orderkey
-- Group by customer to aggregate the revenue
GROUP BY
    1, 2