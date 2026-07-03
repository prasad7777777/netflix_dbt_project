{{config(
    pre_hook="{{ log_start_time(this) }}",
    post_hook=["{{ log_end_time(this) }}",
                "alter table {{ this }} set data_retention_time_in_days = 7"],
    transient=false
)}}
SELECT 
    *
FROM 
    {{ source('source', 'dim_customer') }}