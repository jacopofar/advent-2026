# Advent 2026

This is my solution to the Advent of Code 2026, as a dbt 2.0 + DuckDB project (well, initially, then I switched to Pyhton lol).

Sadly at the moment it's [not yet DuckDB 2.0](https://github.com/dbt-labs/dbt/issues/16897), dbt
currently pins DuckDB 1.5.4, but I expect 2.0 to land in a release soon.

In the spirit of Advent of Code, the solutions will be handwritten, typed one character at a time.

## Project structure and usage

The `jaffle_shop` project is just the [demo for duckdb+dbt](https://github.com/dbt-labs/jaffle_shop_duckdb)
adapted to my dependencies and kept as a reference.

The `advent_2026` folder is where the implementation is done.

You need [uv](https://docs.astral.sh/uv/) and to copy the example profile first:

```shell
uv sync
cp profiles.yml.example profiles.yml
```

Run `make test` to test the dbt queries on the input test data and
`make run` to solve the exercises (input in `advent_2026/data`, output in `advent_2026/out`, both gitignored).

Notice that DuckDB here is not used as a "real" database, it runs in memory for advent_2026 and
processes text files from disk.

## State

* day 01: done. Query is quite ugly and dbt tests do NOT like duckdb PIVOT. But I do so test was changed
* day 02: done part 1. Took some effort with recursive with, part 2 not started yet
* day 03: I regret trying in SQL, so switched to Python :) part 1 done easily, no time for part 2
* day 04: easily done part 1 and 2 in python