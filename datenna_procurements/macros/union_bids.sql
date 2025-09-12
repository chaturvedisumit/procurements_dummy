{# macros/union_bids.sql #}

{% macro union_bids(table_names) %}
  {% for table_name in table_names %}
    SELECT *
    FROM read_json_auto('../data/{{ table_name }}.jsonl', format = 'newline_delimited')
    {% if not loop.last %}
      UNION ALL
    {% endif %}
  {% endfor %}
{% endmacro %}