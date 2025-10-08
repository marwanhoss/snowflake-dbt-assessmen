/*
Model: revenue_by_year
Layer: Gold
Description: This model aggregates the total revenue across all customers for each individual year.
*/

-- CTE to reference the staging orders model
WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

-- CTE to reference the raw lineitem source data
line_items AS (
    SELECT * FROM {{ source('tpch', 'lineitem') }}
)

-- Final SELECT statement to perform the aggregation
SELECT
    o.order_year,
    -- Calculate the total revenue for the year using the standard formula
    SUM(l.l_extendedprice * (1 - l.l_discount)) AS total_yearly_revenue
FROM
    orders o
-- Join with line items to get access to pricing data
JOIN
    line_items l ON o.o_orderkey = l.l_orderkey
-- Group by the year to aggregate all revenue within that year
GROUP BY
    1
-- Order the results by year for readability
ORDER BY
    1