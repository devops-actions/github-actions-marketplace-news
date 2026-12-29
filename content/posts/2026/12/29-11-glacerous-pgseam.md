---
title: pgseam
date: 2026-12-29 11:32:08 +00:00
tags:
  - glacerous
  - GitHub Actions
draft: false
repo: https://github.com/glacerous/pgseam
marketplace: https://github.com/marketplace/actions/pgseam
version: v0.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  `pgseam` is an open-source PostgreSQL proxy tool designed to catch and report database-related issues in CI/CD pipelines. It automates the detection of SQL injection vulnerabilities, session management errors, and prepared statement limits by intercepting and analyzing PostgreSQL queries. The action provides a set of predefined profiles tailored for different database environments (e.g., Supavisor, PGBouncer) with customizable settings such as maximum prepared-statement capacity and default severity levels.
---


Version updated for **https://github.com/glacerous/pgseam** to version **v0.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pgseam) to find the latest changes.

## Action Summary

**Summary:**

`pgseam` is an open-source PostgreSQL proxy tool designed to catch and report database-related issues in CI/CD pipelines. It automates the detection of SQL injection vulnerabilities, session management errors, and prepared statement limits by intercepting and analyzing PostgreSQL queries. The action provides a set of predefined profiles tailored for different database environments (e.g., Supavisor, PGBouncer) with customizable settings such as maximum prepared-statement capacity and default severity levels.

## What's Changed

Initial release of `pgseam`, a pure-Go PostgreSQL v3 wire-protocol proxy that catches transaction-pooling bugs and AWS RDS Proxy pinning triggers in CI.

Install:
```bash
go install github.com/glacerous/pgseam@v0.1.0
```

Includes:
- `pgseam run` (ephemeral proxy + `DATABASE_URL` injection + CI exit codes) and `pgseam proxy`
- Profiles: `supavisor`, `pgbouncer`, `neon`, `hyperdrive`, `rds-proxy`, `strict`
- 12 wire/SQL rules (`named-prepared-stmt`, `sql-prepare`, `session-set`, `set-local-outside-tx`, `session-set-config`, `temp-table`, `session-advisory-lock`, `listen-unlisten`, `cursor-with-hold`, `session-discard`, `session-load`, `large-statement`)
- Text and JSON reports with optional `--redact`
- Zero CGO, pure Go stdlib runtime binary
