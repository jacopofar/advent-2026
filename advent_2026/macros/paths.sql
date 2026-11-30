{% macro data_path(filename) -%}
{{ flags.PROJECT_DIR }}/{{ var('data_dir') }}/{{ filename }}
{%- endmacro %}

{% macro output_path(filename) -%}
{{ flags.PROJECT_DIR }}/{{ var('out_dir') }}/{{ filename }}
{%- endmacro %}
