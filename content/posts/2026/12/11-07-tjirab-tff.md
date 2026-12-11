---
title: tff - Transformation Fitness Functions
date: 2026-12-11 07:02:32 +00:00
tags:
  - tjirab
  - GitHub Actions
draft: false
repo: https://github.com/tjirab/tff
marketplace: https://github.com/marketplace/actions/tff-transformation-fitness-functions
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `tff` GitHub Action is a tool designed to lint and audit data warehouse transformation models, ensuring adherence to architectural standards and reducing risk in the development process. It automates the detection of layer violations, duplicate CTEs, circular dependencies, and logic duplication across the entire data warehouse DAG, providing a zero-warehouse-cost approach without requiring `dbt-core` runtime overhead or warehouse credentials.
---


Version updated for **https://github.com/tjirab/tff** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tff-transformation-fitness-functions) to find the latest changes.

## Action Summary

The `tff` GitHub Action is a tool designed to lint and audit data warehouse transformation models, ensuring adherence to architectural standards and reducing risk in the development process. It automates the detection of layer violations, duplicate CTEs, circular dependencies, and logic duplication across the entire data warehouse DAG, providing a zero-warehouse-cost approach without requiring `dbt-core` runtime overhead or warehouse credentials.

## What's Changed

## [1.2.0](https://github.com/tjirab/tff/compare/v1.1.0...v1.2.0) (2026-12-10)


### Features

* **bruin:** add Bruin pipeline adapter and asset support ([#502](https://github.com/tjirab/tff/issues/502)) ([1eb4110](https://github.com/tjirab/tff/commit/1eb41102a293cc69b6185941892299284fc11be7))
* **bruin:** support assets/ in detect_layer_preset and single-pass model detection ([#520](https://github.com/tjirab/tff/issues/520)) ([b3a440e](https://github.com/tjirab/tff/commit/b3a440ecb45ba294b7ae662184d232f2d6a57649))
* **cli:** lead diagnostics and annotations with operational impact ([#485](https://github.com/tjirab/tff/issues/485)) ([1591288](https://github.com/tjirab/tff/commit/15912883af32c0782381fc2a9fd8e7f84a4e6d27))
* **init:** add layer convention presets and prefix inference ([#484](https://github.com/tjirab/tff/issues/484)) ([7b26a08](https://github.com/tjirab/tff/commit/7b26a08f89fbf8b850d84192f1296f1c28eceb9f))
* **lsp,vscode:** add finding spans, built-in LSP server, and VS Code extension ([#501](https://github.com/tjirab/tff/issues/501)) ([f630f8e](https://github.com/tjirab/tff/commit/f630f8e533f8ed0b249c83eecf9bc1c8fca11a66))
* **security:** add --safe-mode flag and default safe-mode in GitHub Action ([#488](https://github.com/tjirab/tff/issues/488)) ([f686cae](https://github.com/tjirab/tff/commit/f686caedfc1853fb28d90066c5599e2543742614))
* **security:** enforce safe mode in load_plugins and CheckRegistry.load_plugins ([#515](https://github.com/tjirab/tff/issues/515)) ([46e78f0](https://github.com/tjirab/tff/commit/46e78f050b6425394be745b139af6afedc529ee1))
* **sqlmesh,perf:** add zero-dep static SQLMesh parser and 2,000-model scale benchmark ([#500](https://github.com/tjirab/tff/issues/500)) ([c8405ea](https://github.com/tjirab/tff/commit/c8405eac011935cb5b11a79ea6a9acab8df8b690))


### Bug Fixes

* **bruin:** bound manifest file paths to project root in _parse_pipeline_json ([#523](https://github.com/tjirab/tff/issues/523)) ([41052ba](https://github.com/tjirab/tff/commit/41052ba7eee2631d36b3ab9d7e70f5305824e808))


### Documentation

* **bruin:** add bruin provider option to cli.md, rules_and_checks.md, and exception docstrings ([#522](https://github.com/tjirab/tff/issues/522)) ([cc9a6b3](https://github.com/tjirab/tff/commit/cc9a6b33f18ccbc16fd4cc86d92546b62eea66e4))
* lead positioning with dbt-first zero-runtime-cost and tff-core packaging ([#486](https://github.com/tjirab/tff/issues/486)) ([29b47d9](https://github.com/tjirab/tff/commit/29b47d9407d480558a7e979630888c8833eab751))
