---
title: dbt-lineage
date: 2026-12-06 06:34:43 +00:00
tags:
  - sipemu
  - GitHub Actions
draft: false
repo: https://github.com/sipemu/dbt-lineage-viewer
marketplace: https://github.com/marketplace/actions/dbt-lineage
version: v0.20.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  dbt-lineage is a tool that analyzes dbt project lineages and impacts. It provides inline lint annotations, MR/PR comments, and various outputs such as static lineage sites, BI tool integrations, and an MCP server for lineage, impact, and column-lineage tools. The action parses dbt projects directly without needing warehouse connections or Python dependencies, supporting Jinja-aware dependencies and parallel parsing with caching.
---


Version updated for **https://github.com/sipemu/dbt-lineage-viewer** to version **v0.20.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbt-lineage) to find the latest changes.

## Action Summary

dbt-lineage is a tool that analyzes dbt project lineages and impacts. It provides inline lint annotations, MR/PR comments, and various outputs such as static lineage sites, BI tool integrations, and an MCP server for lineage, impact, and column-lineage tools. The action parses dbt projects directly without needing warehouse connections or Python dependencies, supporting Jinja-aware dependencies and parallel parsing with caching.

## What's Changed

### Added

- `ci report --lint-disable <rules>` and `ci annotations --lint-disable
  <rules>` turn lint rules off (same names as `lint --disable`, which now
  also takes a comma-separated list). Action input `lint-disable`, GitLab
  input `lint-disable`, Bitbucket `LINT_DISABLE`, Azure `lintDisable`; the
  action applies it to the lint SARIF too (#71).
- `ci report --hide-sections <sections>` leaves sections out of the Markdown
  (`breaking-changes`, `changes`, `column-impact`, `gaps`, `verify`,
  `impact`, `plan`, `manifest`, `lint`, `summary`); hidden sections still
  count for `--fail-on`. Action/GitLab input `hide-sections`, Bitbucket
  `HIDE_SECTIONS`, Azure `hideSections` (#71).

### Changed

- The **Lineage may be incomplete** table is collapsed in a `<details>`
  block under its model count (#71).

### Fixed

- GitHub Action: the lint SARIF upload was empty when `verify` or
  `base-manifest` was set, because those flags were passed to `lint`.

**Install:** `brew install sipemu/tap/dbt-lineage` · `cargo binstall dbt-lineage` · `docker pull ghcr.io/sipemu/dbt-lineage:0.20.0` · GitHub Action `sipemu/dbt-lineage-viewer@v0`

