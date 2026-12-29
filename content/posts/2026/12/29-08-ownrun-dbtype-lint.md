---
title: dbtype-lint
date: 2026-12-29 08:33:27 +00:00
tags:
  - ownrun
  - GitHub Actions
draft: false
repo: https://github.com/ownrun/dbtype-lint
marketplace: https://github.com/marketplace/actions/dbtype-lint
version: v0.8.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `dbtype-lint` GitHub Action checks compatibility between database and code types, identifying discrepancies and suggesting corrections. It automates the process of ensuring data integrity by comparing SQL schemas with Rust types, providing detailed reports on mismatches and missing definitions. This tool helps developers maintain consistent data handling across different systems and languages.
---


Version updated for **https://github.com/ownrun/dbtype-lint** to version **v0.8.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbtype-lint) to find the latest changes.

## Action Summary

The `dbtype-lint` GitHub Action checks compatibility between database and code types, identifying discrepancies and suggesting corrections. It automates the process of ensuring data integrity by comparing SQL schemas with Rust types, providing detailed reports on mismatches and missing definitions. This tool helps developers maintain consistent data handling across different systems and languages.

## What's Changed

## What's Changed
* Read what constructors in Java and Kotlin check, and fields of base classes by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/16
* Find SQL in the code that always fails, and read getters and embedded classes in Java and Kotlin by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/17
* Find ON CONFLICT without its unique index, wrong numbers of values, and comparisons with NULL by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/18
* Find dropped tables, refused NULLs and values, and unknown constraints in SQL by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/19
* Release 0.8.4 by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/20


**Full Changelog**: https://github.com/ownrun/dbtype-lint/compare/v0.8.3...v0.8.4
