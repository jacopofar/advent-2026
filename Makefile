# advent-2026
#
# make test     build + unit tests against the committed fixtures in test_data/
# make run      write the solutions to advent_2026/out/ as Parquet
# make example  build the jaffle_shop example project
#
# Narrow either of the first two with SELECT, e.g.
#   make run SELECT=day01
#
# DuckDB runs in memory (no .duckdb file), so a run must build a model's
# upstream models too; SELECT selections are expanded to +<model>+ for this.

DBT     := uv run dbt
PROJECT := advent_2026

.DEFAULT_GOAL := test

ifneq ($(SELECT),)
PREREQ := +$(SELECT)+
endif

.PHONY: prepare test run example clean

prepare:
	mkdir -p $(PROJECT)/out $(PROJECT)/out/test

test: prepare
	$(DBT) build --project-dir $(PROJECT) --vars '{data_dir: test_data, out_dir: out/test}' $(if $(SELECT),--select $(PREREQ))

run: prepare
	$(DBT) run --project-dir $(PROJECT) $(if $(SELECT),--select $(PREREQ))

example:
	$(DBT) build --project-dir jaffle_shop

clean:
	$(DBT) clean --project-dir $(PROJECT)
	rm -rf $(PROJECT)/out
