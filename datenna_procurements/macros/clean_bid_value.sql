{# macros/clean_bid_value.sql #}

{% macro clean_bid_value(column_name) %}
  TRY_CAST(regexp_replace({{ column_name }}, '[^0-9.]', '', 'g') AS DECIMAL(18, 2))
{% endmacro %}