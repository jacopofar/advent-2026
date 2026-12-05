{{ config(enabled=(var('data_dir') == 'test_data')) }}

-- End-to-end check of the committed fixture: file -> parser -> day01.
-- Disabled automatically when running against the real inputs.
select *
from {{ ref('day02') }}
where part1 <> 30