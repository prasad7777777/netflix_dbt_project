{{config(
    pre_hook="{{ log_start_time(this) }}",
    post_hook="{{ log_end_time(this) }}"
)}}
select * from 
    {{ source('source', 'dim_product') }}