---
title: "SQL Migration Guard"
date: 2027-01-02 09:41:52 +00:00
tags:
  - "mohammedwessam2007"
  - GitHub Actions
draft: false
repo: "https://github.com/mohammedwessam2007/sql-migration-guard"
marketplace: "https://github.com/marketplace/actions/sql-migration-guard"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "SQL Migration Guard is a zero-dependency GitHub Action that helps identify and mitigate potential issues in PostgreSQL and MySQL migrations before they are deployed. It includes nine production-danger rules to catch common pitfalls such as non-concurrent indexes, non-null columns without defaults, volatile default values, column type rewrites, missing foreign key validation, and destructive DDL operations. The action provides safe rewrite suggestions for many of these issues and generates SARIF 2.1.0 reports for code scanning and a PR-ready summary with suggested fixes."
---


Version updated for **https://github.com/mohammedwessam2007/sql-migration-guard** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sql-migration-guard) to find the latest changes.

## Action Summary

SQL Migration Guard is a zero-dependency GitHub Action that helps identify and mitigate potential issues in PostgreSQL and MySQL migrations before they are deployed. It includes nine production-danger rules to catch common pitfalls such as non-concurrent indexes, non-null columns without defaults, volatile default values, column type rewrites, missing foreign key validation, and destructive DDL operations. The action provides safe rewrite suggestions for many of these issues and generates SARIF 2.1.0 reports for code scanning and a PR-ready summary with suggested fixes.

## What's Changed

Initial release of SQL Migration Guard, a GitHub Action for reviewing PostgreSQL migration files in your own repository.

- Includes bundled clean and regression fixtures.
- Hosted Self-test workflow passed on main.
- Findings are review prompts; evaluate database behavior and migration plans separately.

See README for supported scope and configuration.
