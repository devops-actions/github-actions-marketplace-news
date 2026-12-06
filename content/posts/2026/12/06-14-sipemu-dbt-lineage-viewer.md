---
title: dbt-lineage
date: 2026-12-06 14:40:09 +00:00
tags:
  - sipemu
  - GitHub Actions
draft: false
repo: https://github.com/sipemu/dbt-lineage-viewer
marketplace: https://github.com/marketplace/actions/dbt-lineage
version: v0.21.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of generating dbt lineages and impacts directly from a project's SQL, manifest, or Jinja code. It provides real-time insights into how changes to models affect downstream models, columns, dashboards, and contracts, helping developers identify potential issues before deploying changes. The action supports various platforms including GitHub PR comments, GitLab, and VS Code with inline diagnostics for better collaboration and debugging.
---


Version updated for **https://github.com/sipemu/dbt-lineage-viewer** to version **v0.21.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbt-lineage) to find the latest changes.

## Action Summary

This GitHub Action automates the process of generating dbt lineages and impacts directly from a project's SQL, manifest, or Jinja code. It provides real-time insights into how changes to models affect downstream models, columns, dashboards, and contracts, helping developers identify potential issues before deploying changes. The action supports various platforms including GitHub PR comments, GitLab, and VS Code with inline diagnostics for better collaboration and debugging.

## What's Changed

### Changed (breaking)

- `-s`/`--select` follows dbt's selection syntax (#75). **A comma now means
  intersection, as in dbt** (it used to mean union): write `-s "a b"` for
  either. Also new: graph operators (`+m`, `m+`, `2+m`, `m+1`, `@m`),
  methods `fqn` (the default: a name or a `project.folder` prefix), `file`,
  `package`, `config.materialized`, `source`, `resource_type`, `exposure`,
  `metric`, `access`, `group`, and `*`/`?` wildcards. `path:` now matches
  whole folders (`models/stag` no longer matches `models/staging`). `-s`
  can be repeated, and `--exclude` takes the same syntax. The MCP
  `search_models` tool uses the same syntax.

### Added

- `dbt-lineage.yml` next to `dbt_project.yml` configures lint (`disable`,
  `enable`, `max_fanout`, `layer_prefixes`) and the CI report
  (`hide_sections`) for `lint`, `ci report`, `ci annotations` and the
  language server; command-line flags apply on top. Unknown keys and rule
  names are errors (#77).
- Per-node lint ignores: `meta: {dbt_lineage: {ignore: [rule, …]}}` on a
  model, source or source table (`config.meta` too) (#76).
- Opt-in modeling rules: `source-outside-staging`, `staging-on-staging`,
  `source-and-model-join`, `rejoined-upstream`, `model-fanout`,
  `root-model`, `naming-convention`, `public-model-without-contract`.
  Turn them on with `lint --enable` (`all` for every rule), `ci report
  --lint-enable` or the config file (#78).
- `deprecated-ref` (on by default): a warning for refs to a model or model
  version past its `deprecation_date`, info while the date is ahead (#79).
- [`docs/LINT.md`](docs/LINT.md): every rule, the config file and ignores.
- PR-scoped lint: with a base ref, `ci report` lints base and head and shows
  the findings the PR introduces first, then fixed and existing ones
  (collapsed). `--fail-on new-lint-errors` fails only on new errors (#73).
- **Changed models** report section: each added or modified model is
  checked for a description, tests, a key test and, when public, a
  contract. `--fail-on changed-models`; choose checks with
  `ci.changed_model_checks` (#74).

- dbt unit tests (`unit_tests:`): `coverage` counts them per model, they
  satisfy the changed-models `tests` check, and the **Changed models**
  section lists unit tests on a changed model or reading one through
  `given`, since their fixtures may need updating (#79).
- Saved queries (`saved_queries` in `manifest.json`) are lineage nodes
  downstream of their metrics, selectable with `saved_query:` (#79).

### Fixed

- `coverage` counts dbt 1.8+ `data_tests:` and model-level tests.
- Bitbucket Pipe: `FAIL_ON` accepts comma-separated lists and
  `verify-missed`.

**Install:** `brew install sipemu/tap/dbt-lineage` · `cargo binstall dbt-lineage` · `docker pull ghcr.io/sipemu/dbt-lineage:0.21.0` · GitHub Action `sipemu/dbt-lineage-viewer@v0`

