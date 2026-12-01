{{ config(
    materialized='external',
    location=output_path('day01.json'),
    format='json'
) }}

with most_frequent_3 as (
    select
        raw_line::integer as value,
        count(*) as total
    from {{ ref('parsed_day01') }}
    where raw_line <> ''
    group by value
    order by total desc
    limit 3
),
least_frequent_3 as (
    select
        raw_line::integer as value,
        count(*) as total
    from {{ ref('parsed_day01') }}
    where raw_line <> ''
    group by value
    order by total asc
    limit 3
),
solutions as (
    select 'part1' as p, product(m3.value)::integer as v from most_frequent_3 m3
    union all
    select 'part2' as p, product(l3.value)::integer as v from least_frequent_3 l3
)
select * FROM (
    PIVOT solutions
    ON p
    USING max(v)
)
