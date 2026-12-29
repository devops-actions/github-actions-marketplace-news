---
title: SQL & DB Migration Safety Gate
date: 2026-12-29 17:30:04 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/sql-migration-safety-gate
marketplace: https://github.com/marketplace/actions/sql-db-migration-safety-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, SQL & DB Migration Safety Gate (`node24`), provides a zero-dependency, zero-egress Node.js ESM CLI and GitHub Action that ensures safety in database migration scripts by blocking destructive DDL/DML changes, lock-heavy index/schema changes, unsafe ORM migrations, Liquibase XXE payloads, and hardcoded database credentials before merge. It includes 14 deterministic rules across various SQL dialects, such as PostgreSQL, MySQL/MariaDB, SQL Server, Flyway, Liquibase XML/YAML, EF Core, Alembic, Prisma, and Drizzle.
---


Version updated for **https://github.com/datadock-labs/sql-migration-safety-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sql-db-migration-safety-gate) to find the latest changes.

## Action Summary

This GitHub Action, SQL & DB Migration Safety Gate (`node24`), provides a zero-dependency, zero-egress Node.js ESM CLI and GitHub Action that ensures safety in database migration scripts by blocking destructive DDL/DML changes, lock-heavy index/schema changes, unsafe ORM migrations, Liquibase XXE payloads, and hardcoded database credentials before merge. It includes 14 deterministic rules across various SQL dialects, such as PostgreSQL, MySQL/MariaDB, SQL Server, Flyway, Liquibase XML/YAML, EF Core, Alembic, Prisma, and Drizzle.

## What's Changed

Deterministic multi-engine SQL & DB migration safety gate (16 rules SQL-001..SQL-016 across PostgreSQL, MySQL, T-SQL, Flyway, Liquibase, Prisma, Alembic, EF Core). Zero deps, zero egress, node24, SARIF 2.1.0 + RFC 4180 CSV + SHA-256 JSON. 63/63 tests PASS.
