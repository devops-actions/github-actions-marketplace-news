---
title: Setup SQL Server environment
date: 2026-12-30 18:01:55 +00:00
tags:
  - tediousjs
  - GitHub Actions
draft: false
repo: https://github.com/tediousjs/setup-sqlserver
marketplace: https://github.com/marketplace/actions/setup-sql-server-environment
version: v4.1.7
dependentsNumber: "11"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Setup SQL Server action installs SQL Server on Windows-based GitHub Actions runners and provides options to install the latest cumulative update, ODBC driver, and SQL Server Native Client. It supports various versions of SQL Server and allows customization through inputs such as version selection, password management, and installation arguments. The action also provides an output for the SA password and ensures that the database is ready before completion.
---


Version updated for **https://github.com/tediousjs/setup-sqlserver** to version **v4.1.7**.

- This action is used across all versions by **11** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-sql-server-environment) to find the latest changes.

## Action Summary

The Setup SQL Server action installs SQL Server on Windows-based GitHub Actions runners and provides options to install the latest cumulative update, ODBC driver, and SQL Server Native Client. It supports various versions of SQL Server and allows customization through inputs such as version selection, password management, and installation arguments. The action also provides an output for the SA password and ensures that the database is ready before completion.

## What's Changed

## [4.1.7](https://github.com/tediousjs/setup-sqlserver/compare/v4.1.6...v4.1.7) (2026-12-30)

### Bug Fixes

* don't reuse a cached download from another URL ([dea79e0](https://github.com/tediousjs/setup-sqlserver/commit/dea79e00995716fb8b1a12bc4861189735cc3c8f))

