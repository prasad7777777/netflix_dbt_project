{% macro log_start_time(model_ref)%}
INSERT INTO netflix.logs.log_table(model_name, run_type, run_timestamp) VALUES ('{{ model_ref }}', 'start',current_timestamp())
{% endmacro%}

{% macro log_end_time(model_ref)%}
INSERT INTO netflix.logs.log_table(model_name, run_type, run_timestamp) VALUES ('{{ model_ref }}', 'end',current_timestamp())
{% endmacro%}