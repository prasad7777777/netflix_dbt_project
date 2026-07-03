WITH stores as (
    SELECT 
        *,
        row_number() OVER (PARTITION BY store_sk ORDER BY open_date DESC) AS row_num
    FROM 
        {{ ref('raw_store') }}
)
SELECT 
    store_sk,
    store_code,
    store_name,
    city,
    state_province,
    region,
    country,
    open_date,
    sq_ft
FROM 
    stores
WHERE 
    row_num = 1
ORDER BY 
    store_sk