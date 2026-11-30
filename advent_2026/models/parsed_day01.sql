{{ config(materialized='view') }}

with lines as (
    select unnest(string_split(content, chr(10))) as line
    from read_text('{{ data_path("day01.txt") }}')
)

select
    row_number() over () as line_no,
    trim(line) as raw_line
from lines
