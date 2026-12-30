{% macro learn_variables() %}

    {% set your_name_jinja = "Ben" %}
    {{ log("Hello " ~ your_name_jinja, info=True) }}


    {{ log("Hello dbt user " ~ var("user_name", "Benji is cool") ~ "!", info=True) }}

    {% if var("in_test", False) %}
       {{ log("In test", info=True) }}
    {% else %}
       {{ log("NOT in test", info=True) }}
    {% endif %}

{% endmacro %}