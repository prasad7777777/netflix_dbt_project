WITH dedup as (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY date_sk ORDER BY date DESC) AS row_num
    FROM 
        {{ ref('raw_date') }}
)
SELECT 
    *
FROM 
    dedup
WHERE 
    row_num = 1
ORDER BY 
    date_sk