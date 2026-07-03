{{ config(
    materialized='incremental',
    unique_key='sales_id'
) }}
WITH sales as (
SELECT
    *
FROM
    {{ ref('raw_sales') }}
{% if is_incremental() %}
WHERE
    date_sk > (SELECT MAX(date_sk) FROM {{ this }})
{% endif %}
),
dedup as (
    SELECT
        *,
        row_number() OVER (PARTITION BY sales_id ORDER BY date_sk DESC) AS row_num
    FROM
        sales
)
SELECT
    sales_id,
    date_sk,
    store_sk,
    product_sk,
    customer_sk,
    promotion_sk,
    quantity,
    unit_price,
    gross_amount,
    discount_amount,
    net_amount,
    payment_method
FROM
    dedup
WHERE
    row_num = 1