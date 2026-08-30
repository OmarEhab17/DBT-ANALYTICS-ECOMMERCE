{% macro calculate_line_total(quantity, unit_price) %}
{{ quantity }} * {{ unit_price }}
{% endmacro %}
