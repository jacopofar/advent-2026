{{ config(
    materialized='external',
    location=output_path('day01.parquet'),
    format='parquet'
) }}

select
    count(*) as line_count,
    sum(cast(raw_line as integer)) as total
from {{ ref('parsed_day01') }}
where raw_line <> ''
