{% test data_retention(model, expected_days) %}
with retention as (
    select
        t.data_retention_time_in_days as actual_days,
    from
        information_schema.tables t
    where
        t.table_schema = '{{ model.schema }}'
        and t.table_name = '{{ model.identifier }}'
)
select
    case
        when actual_days = {{ expected_days }} then 1
        else 0
    end as failure
from
    retention
{% endtest %}