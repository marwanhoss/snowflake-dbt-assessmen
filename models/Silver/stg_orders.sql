/*
Model: stg_orders
Layer: Silver
Description: This model cleans the raw orders data and enriches it by joining with the customer table.
*/

-- CTE to select from the raw orders source
WITH source_orders AS (
    SELECT * FROM {{ source('tpch', 'orders') }}
),

-- CTE to select from the raw customer source
source_customers AS (
    SELECT * FROM {{ source('tpch', 'customer') }}
)

-- Final SELECT statement to build the staging model
SELECT
    o.o_orderkey,
    o.o_custkey as customer_key, -- Standardize the customer key name
    c.c_name AS customer_name,
    o.o_totalprice AS total_price,
    o.o_orderdate,
    -- Derived column to extract the year from the order date
    EXTRACT(YEAR FROM o.o_orderdate) AS order_year
FROM
    source_orders AS o
-- Join orders with customers on the customer key to get customer details
LEFT JOIN
    source_customers AS c ON o.o_custkey = c.c_custkey