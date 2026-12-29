---
title: SQL 3VL Rewrite Guard
date: 2026-12-29 11:52:57 +00:00
tags:
  - zuhalsicim
  - GitHub Actions
draft: false
repo: https://github.com/zuhalsicim/sql-rewrite-scorecard
marketplace: https://github.com/marketplace/actions/sql-3vl-rewrite-guard
version: v1.9.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The SQL Rewrite Soundness Scorecard action checks whether rewrites to SQL queries are safe when a column can be NULL, using Lean 4 proofs. It ensures that common SQL rewrites hold true in various scenarios and on different databases, helping developers avoid potential issues related to NULL values. The action is available as both a GitHub Marketplace Action and a Python package for easy integration into development workflows.
---


Version updated for **https://github.com/zuhalsicim/sql-rewrite-scorecard** to version **v1.9.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sql-3vl-rewrite-guard) to find the latest changes.

## Action Summary

The SQL Rewrite Soundness Scorecard action checks whether rewrites to SQL queries are safe when a column can be NULL, using Lean 4 proofs. It ensures that common SQL rewrites hold true in various scenarios and on different databases, helping developers avoid potential issues related to NULL values. The action is available as both a GitHub Marketplace Action and a Python package for easy integration into development workflows.

## What's Changed

## Highlights

- **GitHub Action (@v1) upgraded to all 16 rules & SARIF 2.1.0:** ction.yml now exposes 
ule16 in inputs.rules and adds optional sarif-file input + sarif_file output for native GitHub Code Scanning (github/codeql-action/upload-sarif).
- **Rule 1 COALESCE constant-fallback subqueries (#37, #118):** recognizes COALESCE(..., <non-NULL literal>) projections as non-nullable in NOT IN subqueries.
- **Multi-JOIN ... ON boundary fix (#122):** stops JOIN ... ON clause extraction cleanly at the next JOIN keyword.
- **Enclosing subquery scope & quoted aggregates (#123, #124):** keeps outer COUNT blocked when nullable across nested scopes and recognizes quoted SUM calls in Rule 14.
- **Metadata & CI:** updated CITATION.cff, .zenodo.json, CHANGELOG.md, and Codecov coverage reporting; floating @v1 tag advanced to 1.9.0.
