{{ config(enabled=(var('data_dir') == 'test_data')) }}

-- End-to-end check of the committed fixture: file -> parser -> day01.
-- Disabled automatically when running against the real inputs.
select *
from {{ ref('day01') }}
where part1 <> 186276
   or part2 <> 193050
