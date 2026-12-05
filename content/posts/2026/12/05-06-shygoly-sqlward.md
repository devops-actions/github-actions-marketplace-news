---
title: SqlWard SQL Lineage & Security Gate
date: 2026-12-05 06:51:41 +00:00
tags:
  - shygoly
  - GitHub Actions
draft: false
repo: https://github.com/shygoly/sqlward
marketplace: https://github.com/marketplace/actions/sqlward-sql-lineage-security-gate
version: v0.3.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SqlWard is a deterministic SQL lineage and security guardrail engine that processes offline, using Rust and WebAssembly. It provides support for 8 SQL dialects, deterministically calculates column-level lineage, enforces fail-closed SQL security guardrails, and integrates with various domain adapters including schema binding, dbt project analysis, OMOP lineage, robot artifact tracking, and control plane interop.
---


Version updated for **https://github.com/shygoly/sqlward** to version **v0.3.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sqlward-sql-lineage-security-gate) to find the latest changes.

## Action Summary

SqlWard is a deterministic SQL lineage and security guardrail engine that processes offline, using Rust and WebAssembly. It provides support for 8 SQL dialects, deterministically calculates column-level lineage, enforces fail-closed SQL security guardrails, and integrates with various domain adapters including schema binding, dbt project analysis, OMOP lineage, robot artifact tracking, and control plane interop.

## What's Changed

## Official GitHub Marketplace Action & Pure-Rust WASM Release

### Highlights
- **Official Composite GitHub Action (`action.yml`)**: drop-in PR guardrail with zero database connections and zero Python runtime.
  - Offline dbt project analysis (`analyzeDbtBatched`) with automatic lossless manifest slimming & worker batching.
  - Base vs. Head PR lineage diff (`diffDbt`) and downstream blast-radius impact analysis (`impactDbt`).
  - M6 SQL security guardrail scan (`evaluatePolicy`) across `.sql` files with zero-config write/DDL/dynamic-SQL blocking or strict `policy-snapshot` table/column ACL enforcement.
  - Sticky PR summary comments (`<!-- sqlward-pr-gate -->`) and `$GITHUB_STEP_SUMMARY` reports with zero raw SQL or host-path leakage.
- **npm OIDC Trusted Publishing + Sigstore Provenance**:
  - `@szdatatalk/sqlward@0.3.2` (full-SQL WASM runtime)
  - `sqlward@0.3.2` (unscoped convenience wrapper)
  - `@szdatatalk/sqlward-glue@0.3.2`
  - `@szdatatalk/sqlward-sdk@0.3.2`

### Quickstart
```yaml
- uses: shygoly/sqlward@v1
  with:
    manifest: target/manifest.json
    catalog: target/catalog.json
    sql-paths: sql/
```

