{{ config(materialized='view') }}

with chars as (
    select unnest(string_to_array(content, '')) as c
    from read_text('{{ data_path("day02.txt") }}')
)

select
    row_number() over () as char_no,
    c as c
from chars
