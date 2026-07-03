{{config(
    pre_hook="{{ log_start_time(this) }}",
    post_hook="{{ log_end_time(this) }}"
)}}
SELECT * FROM 
    {{ source('source', 'fact_returns') }}