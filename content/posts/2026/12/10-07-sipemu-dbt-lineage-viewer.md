---
title: dbt-lineage
date: 2026-12-10 07:14:37 +00:00
tags:
  - sipemu
  - GitHub Actions
draft: false
repo: https://github.com/sipemu/dbt-lineage-viewer
marketplace: https://github.com/marketplace/actions/dbt-lineage
version: v0.23.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  dbt-lineage is an action that provides real-time visibility and insights into the lineage of dbt models, including downstream dependencies, affected dashboards, and column impact. It automates tasks such as PR comments, inline linting annotations, and static lineage sites, enabling users to see what changes in their dbt project will affect other parts of their data infrastructure before they commit or deploy them.
---


Version updated for **https://github.com/sipemu/dbt-lineage-viewer** to version **v0.23.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbt-lineage) to find the latest changes.

## Action Summary

dbt-lineage is an action that provides real-time visibility and insights into the lineage of dbt models, including downstream dependencies, affected dashboards, and column impact. It automates tasks such as PR comments, inline linting annotations, and static lineage sites, enabling users to see what changes in their dbt project will affect other parts of their data infrastructure before they commit or deploy them.

## What's Changed

### Changed

- Table-function definitions come in packs (`src/packs/anofox_*.yml`,
  `src/packs/duckdb.yml`) that apply only to projects using them: detected
  from the dbt profile (a DuckDB target loading the extensions) or hooks, or
  listed in `dbt-lineage.yml` (`table_functions: {packs: [...]}`, `[]` for
  none). Other projects no longer read `iqr(...)` or `volume(...)` the
  anofox way (#91). See `docs/TABLE_FUNCTIONS.md`.
- The DuckDB-extension fixture builds a model for every pack function, so CI
  checks each one's output columns against the extensions' current community
  builds (#85), on DuckDB 1.5.6, the oldest version they support. dbt v2's
  DuckDB driver is 1.5.4 (dbt 2.0.14 to 2.0.17), so the fixture is built with
  the DuckDB CLI and dbt only parses it. The check runs in its own workflow,
  only when packs or table-function code change, and weekly.
- `diff_joindiff`'s output ends with `changed_columns` (current
  anofox_tabular).
- Column lineage reads `(values ...) t(a, b)`: subquery column aliases
  rename its columns, and `VALUES` rows give columns (they were none).
- `lint --no-cache` no longer writes the parse cache.

### Added

- MCP tools for writing and checking models (#89), reading the project from
  disk on every call so an agent sees its own edits: `check_model` (a model's
  columns and the upstream columns each reads, refs to nothing, tables read
  without `ref()` and lineage gaps; with `sql`, for a draft before it is
  written), `lint`, `lineage_gaps` and `table_functions`. New prompt
  `build-model` walks the loop: draft, `check_model`, fix, write, `lint`,
  then `dbt build`.
- Packs for anofox_similarity (similar materials, cold-start analogs,
  predecessors, BOM conversion and explosion, SAP materials),
  anofox_optimize (the `opt_*_by` and `*_objectives_by` macros) and
  anofox_scenario (#86). One pack per extension, applied only where the
  profile loads it (`anofox_forecast`, `anofox_statistics`, …).
- Pack format: arguments by name (`{arg: group_col}`), named table
  arguments with default tables (`defaults: {bom_table: bom_items}`: a call
  leaving one out reads it by convention, which `hidden-dependency`
  checks), call forms with other output (`when: [materials_table]`), fixed
  input columns (`column: header_table.parent_material_id`) and alias
  prefixes that map to another (`{anofox_optimize_: opt_}`).
- Table functions can declare tables they read by convention (`reads:
  [bom_items]`, in a pack or `dbt-lineage.yml`), with `output` optional:
  `hidden-dependency` reports a model calling such a function without a
  `ref()` to them (#87).
- A known table function whose input table is computed at run time
  (`ts_forecast_by(getvariable('t'), ...)`) makes the model a lineage gap,
  *input table computed at run time* (#88).
- `dbt-lineage.yml` can declare a project's own table functions
  (`table_functions: {functions: [...]}`), in the format packs use.

**Install:** `brew install sipemu/tap/dbt-lineage` · `cargo binstall dbt-lineage` · `docker pull ghcr.io/sipemu/dbt-lineage:0.23.0` · GitHub Action `sipemu/dbt-lineage-viewer@v0`

