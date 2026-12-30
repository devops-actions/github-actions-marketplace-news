---
title: dbtype-lint
date: 2026-12-30 01:25:27 +00:00
tags:
  - ownrun
  - GitHub Actions
draft: false
repo: https://github.com/ownrun/dbtype-lint
marketplace: https://github.com/marketplace/actions/dbtype-lint
version: v0.8.7
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `dbtype-lint` action checks database types against Rust, Go, TypeScript, Java, Kotlin, and Python types, helping developers ensure compatibility between their code and the database. It automates this process by reading SQL and code files to identify discrepancies in data types, providing clear error messages with examples of valid values for each type.
---


Version updated for **https://github.com/ownrun/dbtype-lint** to version **v0.8.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbtype-lint) to find the latest changes.

## Action Summary

The `dbtype-lint` action checks database types against Rust, Go, TypeScript, Java, Kotlin, and Python types, helping developers ensure compatibility between their code and the database. It automates this process by reading SQL and code files to identify discrepancies in data types, providing clear error messages with examples of valid values for each type.

## What's Changed

## What's Changed
* Build the binaries for macOS only for a release by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/34
* Pair columns with types by the names of the table and the column by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/35
* Find columns in embedded structs and base classes by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/36
* Close the gaps for embedded structs and base classes by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/37
* Release 0.8.7 by @ykhrustalev in https://github.com/ownrun/dbtype-lint/pull/38


**Full Changelog**: https://github.com/ownrun/dbtype-lint/compare/v0.8.6...v0.8.7
