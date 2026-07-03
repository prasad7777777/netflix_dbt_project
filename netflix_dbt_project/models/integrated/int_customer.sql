With customers as (
    select 
        *,
        row_number() over (partition by customer_sk order by signup_date desc) as row_num
    from {{ ref('raw_customer') }}
)

select 
    customer_sk,
    customer_code,
    concat(first_name, ' ', last_name) as customer_name,
    gender,
    email,
    phone,
    loyalty_tier,
    case 
        when loyalty_tier = 'Platinum' then 1
        when loyalty_tier = 'Gold' then 2
        when loyalty_tier = 'Silver' then 3
        else 4
    end as loyalty_tier_rank,
    signup_date
from
    customers
where
    row_num = 1
order by
    customer_sk