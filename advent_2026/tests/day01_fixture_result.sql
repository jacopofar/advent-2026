{{ config(enabled=(var('data_dir') == 'test_data')) }}

-- End-to-end check of the committed fixture: file -> reader -> day01.
-- Disabled automatically when running against the real inputs.
select *
from {{ ref('day01') }}
where line_count <> 5
   or total <> 14
