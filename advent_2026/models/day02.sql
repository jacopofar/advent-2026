{{ config(
    materialized='external',
    location=output_path('day02.json'),
    format='json'
) }}

with recursive input_chars as (
   select
   char_no,
   c,
   map { 'r': 1,
        'o': 2,
        'y': 3,
        'g': 4,
        'b': 5,
        'v': 0 } [c] as desired_modulo
    from {{ ref('parsed_day02') }}
),
states as (
    select
        1 as step,
        1 as pos
    union
    all
    select
        s.step + 1 as step,
        s.pos + case
            when prog.desired_modulo <= (s.pos % 6) then (6 - (s.pos % 6) + prog.desired_modulo)
            else prog.desired_modulo - (s.pos % 6)
        end
    from
        states s
        join input_chars prog on prog.char_no = s.step
)
select
    max(pos) - 1 as part1
from
    states