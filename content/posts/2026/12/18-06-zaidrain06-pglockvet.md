---
title: pglockvet — PostgreSQL Migration Lock & Schema Auditor
date: 2026-12-18 06:44:22 +00:00
tags:
  - zaidrain06
  - GitHub Actions
draft: false
repo: https://github.com/zaidrain06/pglockvet
marketplace: https://github.com/marketplace/actions/pglockvet-postgresql-migration-lock-schema-auditor
version: v0.3.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `pglockvet` is a PostgreSQL migration lock analyzer and production schema health auditor that provides static and real-time checks on database migrations. It detects blocking locks, table rewrites, runtime transaction errors, and missing `lock_timeout` guards by analyzing SQL files and live production telemetry. The tool also audits read-only production catalog data for unindexed foreign keys, invalid indexes, redundant indexes, unused indexes, and sequence exhaustion before writes halt.
---


Version updated for **https://github.com/zaidrain06/pglockvet** to version **v0.3.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pglockvet-postgresql-migration-lock-schema-auditor) to find the latest changes.

## Action Summary

`pglockvet` is a PostgreSQL migration lock analyzer and production schema health auditor that provides static and real-time checks on database migrations. It detects blocking locks, table rewrites, runtime transaction errors, and missing `lock_timeout` guards by analyzing SQL files and live production telemetry. The tool also audits read-only production catalog data for unindexed foreign keys, invalid indexes, redundant indexes, unused indexes, and sequence exhaustion before writes halt.

## What's Changed

New audit rule CAT006: foreign keys whose child and parent integer widths differ (int4 -> int8 HIGH, int8 -> int4 MEDIUM). Catalog snapshots now record FK column types; older catalog.json files still load. Tested against PostgreSQL 16.

## What's Changed
* feat(audit): add CAT006 for foreign keys with mismatched integer widths by @zaidrain06 in https://github.com/zaidrain06/pglockvet/pull/10


**Full Changelog**: https://github.com/zaidrain06/pglockvet/compare/v0.3.1...v0.3.2
