WITH products as (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY product_sk ORDER BY product_code DESC) AS row_num
    FROM 
        {{ ref('raw_product') }}
)

SELECT
    product_sk,
    product_code,
    product_name,
    department,
    category,
    supplier_sk,
    list_price,
    uom
FROM
    products
WHERE
    row_num = 1
ORDER BY
    product_sk