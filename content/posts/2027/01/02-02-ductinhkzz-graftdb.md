---
title: "GraftDB Pull & Verify"
date: 2027-01-02 02:44:24 +00:00
tags:
  - "ductinhkzz"
  - GitHub Actions
draft: false
repo: "https://github.com/ductinhkzz/graftdb"
marketplace: "https://github.com/marketplace/actions/graftdb-pull-verify"
version: "v0.4.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "GraftDB automates the process of extracting small, referentially intact subsets from SQLite, PostgreSQL, or MySQL databases. It resolves circular foreign keys automatically, preserves cross-table joins, generates Prisma/Drizzle seeds, and verifies zero PII leaks in CI. The action breaks away from the limitations of traditional `seed.ts` scripts by providing deterministic pulls directly on the machine."
---


Version updated for **https://github.com/ductinhkzz/graftdb** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/graftdb-pull-verify) to find the latest changes.

## Action Summary

GraftDB automates the process of extracting small, referentially intact subsets from SQLite, PostgreSQL, or MySQL databases. It resolves circular foreign keys automatically, preserves cross-table joins, generates Prisma/Drizzle seeds, and verifies zero PII leaks in CI. The action breaks away from the limitations of traditional `seed.ts` scripts by providing deterministic pulls directly on the machine.

## What's Changed

### Added

- **`graftdb diff` CI PII Drift Gate (`@ghost-alpha/graftdb-contracts`, `@ghost-alpha/graftdb-core`, `@ghost-alpha/graftdb`):**
  - Added pure `diffSchemaAgainstConfig` (`packages/core/src/diff.ts`) reusing `CATEGORY_TO_TRANSFORMER` to detect uncovered PII columns (treating explicit `preserve` as reviewed) and stale `pii`/`targets` entries.
  - Added `graftdb diff` CLI command (`--min-confidence`, `--allow-stale`, `--sample`, `--sample-limit`, `--json`) exiting `1` on drift with copy-pasteable `graftdb.yaml` suggestions.
- **CLI Progress Streaming (`@ghost-alpha/graftdb`):**
  - Added `--progress` flag on `graftdb pull` streaming throttled `[introspect]`, `[plan]`, `[closure]`, `[export]`, `[deferred-updates]`, and `[complete]` stages to stderr.
- **Official Docker Image & GHCR Publishing:**
  - Added multi-stage non-root `Dockerfile`, `.dockerignore` (excluding `**/*.tsbuildinfo` for clean builds), and automated `docker` job in `.github/workflows/release.yml` publishing `ghcr.io/ductinhkzz/graftdb:<version>` and `:latest`.
- **Enterprise Runbook, Migration Guides & PostgreSQL 17 Docker Example:**
  - Added `docs/in-vpc-anonymizer.md`, `docs/migrate-from-snaplet.md`, `docs/migrate-from-neosync.md`, and `examples/04-postgres-prisma-docker/` (multi-schema `auth`+`public`, `JSONB`, `text[]`, `NUMERIC`, `GENERATED ALWAYS AS IDENTITY`, partitioned table, cyclic FK, and Prisma `@map`/`@@map`/`@@id`).

### Performance & Resilience

- **Byte-Size Batch Budgeting:** Added `batch-budget.ts` (`4 MiB` default `maxBatchBytes`) in `DirectPostgresSink` and `DirectMysqlSink`, plus `256 KiB` chunked flushing in `SqlDumpSink`.
- **Composite-PK Keyset Pagination:** Upgraded SQLite and MySQL snapshot sessions to tuple keyset paging `(pk1, pk2) > (?, ?)` instead of `O(N^2)` `OFFSET`.
- **Batched Phase 2 Deferred `UPDATE`s:** Grouped up to 200 cyclic FK updates per query via `UPDATE ... FROM (VALUES ...)` on PostgreSQL and `CASE ... WHERE ... IN (...)` on MySQL (single and composite PKs).
- **PgBouncer & Replica Safety:** Removed session-level startup `options` from PostgreSQL pools in favor of transaction-scoped `BEGIN READ ONLY` + `SET LOCAL statement_timeout`, and added `SET SESSION MAX_EXECUTION_TIME` on MySQL (safely ignoring `ER_UNKNOWN_SYSTEM_VARIABLE` on MariaDB).

### Changed

- Updated `action.yml`, `README.md`, and `apps/cli/src/commands/mcp.ts` default version references to `0.4.0`.

