---
title: Setup SQL Server environment
date: 2026-12-31 17:52:51 +00:00
tags:
  - tediousjs
  - GitHub Actions
draft: false
repo: https://github.com/tediousjs/setup-sqlserver
marketplace: https://github.com/marketplace/actions/setup-sql-server-environment
version: v4.2.0
dependentsNumber: "11"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action installs SQL Server on Windows-based runners, enabling workflows to test against a real SQL Server instance. It automates tasks like installing the latest supported version of SQL Server, including cumulative updates and ODBC drivers. The action supports various editions and runner OSes but requires skipping OS checks for older versions on newer runners.
---


Version updated for **https://github.com/tediousjs/setup-sqlserver** to version **v4.2.0**.

- This action is used across all versions by **11** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-sql-server-environment) to find the latest changes.

## Action Summary

This GitHub Action installs SQL Server on Windows-based runners, enabling workflows to test against a real SQL Server instance. It automates tasks like installing the latest supported version of SQL Server, including cumulative updates and ODBC drivers. The action supports various editions and runner OSes but requires skipping OS checks for older versions on newer runners.

## What's Changed

## [4.2.0](https://github.com/tediousjs/setup-sqlserver/compare/v4.1.9...v4.2.0) (2026-12-31)

### Features

* let install-arguments replace the action's setup arguments ([98dfd3b](https://github.com/tediousjs/setup-sqlserver/commit/98dfd3b78c5b90d6d236ada4b7ab03c73ac66d1d))
* support named instances ([96fa578](https://github.com/tediousjs/setup-sqlserver/commit/96fa578906b8125147793c4d1093d5ce950c7d53))

### Bug Fixes

* don't let setup install updates that the action didn't choose ([0eb60a3](https://github.com/tediousjs/setup-sqlserver/commit/0eb60a3504e19143d0e626aad2f86d4c2c617866))
* find the Administrators group on Windows in any language ([9f38172](https://github.com/tediousjs/setup-sqlserver/commit/9f381729d4d5d6907bf82d4d330b7c42c287c756))

