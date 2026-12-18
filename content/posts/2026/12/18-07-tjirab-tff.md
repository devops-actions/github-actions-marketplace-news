---
title: tff - Transformation Fitness Functions
date: 2026-12-18 07:05:10 +00:00
tags:
  - tjirab
  - GitHub Actions
draft: false
repo: https://github.com/tjirab/tff
marketplace: https://github.com/marketplace/actions/tff-transformation-fitness-functions
version: v1.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **tff** is a zero-warehouse-cost architectural linter & health dashboard for dbt (plus SQLMesh, Dataform & Bruin). It evaluates transformation models holistically, enforces layer boundaries, checks domain contracts, and detects logic deduplication across the entire data warehouse DAG.
---


Version updated for **https://github.com/tjirab/tff** to version **v1.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tff-transformation-fitness-functions) to find the latest changes.

## Action Summary

**tff** is a zero-warehouse-cost architectural linter & health dashboard for dbt (plus SQLMesh, Dataform & Bruin). It evaluates transformation models holistically, enforces layer boundaries, checks domain contracts, and detects logic deduplication across the entire data warehouse DAG.

## What's Changed

## [1.2.1](https://github.com/tjirab/tff/compare/v1.2.0...v1.2.1) (2026-12-17)


### Bug Fixes

* **bruin:** block bruin CLI subprocess under --safe-mode ([#538](https://github.com/tjirab/tff/issues/538)) ([dd96eb3](https://github.com/tjirab/tff/commit/dd96eb356713cb9b120c11ecbb5df53c6bd54a4e))


### Performance Improvements

* **bruin:** resolve asset file_path once per asset in _parse_pipeline_json ([#539](https://github.com/tjirab/tff/issues/539)) ([9d159d1](https://github.com/tjirab/tff/commit/9d159d13b8ba914b1680364eb5f4b5b099042f96))


### Documentation

* **bruin:** add Bruin references to secondary docs and CLI help strings ([#535](https://github.com/tjirab/tff/issues/535)) ([0328778](https://github.com/tjirab/tff/commit/03287783f0df47a785d76b1f0463f6980e5b43a8))
