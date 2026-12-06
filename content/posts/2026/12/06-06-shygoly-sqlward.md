---
title: SqlWard SQL Lineage & Security Gate
date: 2026-12-06 06:35:43 +00:00
tags:
  - shygoly
  - GitHub Actions
draft: false
repo: https://github.com/shygoly/sqlward
marketplace: https://github.com/marketplace/actions/sqlward-sql-lineage-security-gate
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SqlWard is a Rust-based, zero-python-runtime SQL lineage and security guardrail engine that supports offline parsing of SQL queries into deterministic column-level lineages using WASM. It provides tools to analyze SQL queries, perform schema bindings, and enforce SQL security policies through static AST evaluations, lockdowns, and constant-time decision receipts. The action is designed for efficient, secure, and offline handling of SQL queries without requiring database connections or executing SQL scripts directly.
---


Version updated for **https://github.com/shygoly/sqlward** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sqlward-sql-lineage-security-gate) to find the latest changes.

## Action Summary

SqlWard is a Rust-based, zero-python-runtime SQL lineage and security guardrail engine that supports offline parsing of SQL queries into deterministic column-level lineages using WASM. It provides tools to analyze SQL queries, perform schema bindings, and enforce SQL security policies through static AST evaluations, lockdowns, and constant-time decision receipts. The action is designed for efficient, secure, and offline handling of SQL queries without requiring database connections or executing SQL scripts directly.

## What's Changed

## What's Changed
* feat(semantic-core): implement shared semantic core, fail-closed hardening, typed catalog, decoupled ontology/mapping & relational plan IR by @shygoly in https://github.com/shygoly/sqlward/pull/10
* docs(openspec): shared semantic compiler core and strict validation by @shygoly in https://github.com/shygoly/sqlward/pull/9


**Full Changelog**: https://github.com/shygoly/sqlward/compare/v0.5.0...v0.6.0
