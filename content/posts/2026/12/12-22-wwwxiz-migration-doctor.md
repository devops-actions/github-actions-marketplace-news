---
title: MigrationDoctor — Zero-Downtime ORM Migration Linter
date: 2026-12-12 22:35:50 +00:00
tags:
  - wwwxiz
  - GitHub Actions
draft: false
repo: https://github.com/wwwxiz/migration-doctor
marketplace: https://github.com/marketplace/actions/migrationdoctor-zero-downtime-orm-migration-linter
version: v2.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary of MigrationDoctor GitHub Action:**
  
  MigrationDoctor is a .NET global tool and GitHub Action designed to perform static analysis on database migration code across multiple programming languages and ORM frameworks. It helps catch common production-downtime hazards in migrations by parsing them statically without requiring live database connections. Key features include:
  
  1. **Zero-database, multi-language support** for C#, TypeScript/JS, Python, Go, and raw SQL.
  2. **Static analysis** of migration code to identify potential issues like `DropColumn` crashes or non-concurrent index builds.
  3. **File-based suppression** using comments (`// migration-doctor-ignore: MD001`) and command-line flags.
  4. **Expand-Contract zero-downtime fixes** by providing the exact line numbers and error details of detected issues.
  
  MigrationDoctor automates the detection and resolution of migration hazards, ensuring that team members can quickly identify and fix potential production problems in their database migrations.
---


Version updated for **https://github.com/wwwxiz/migration-doctor** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/migrationdoctor-zero-downtime-orm-migration-linter) to find the latest changes.

## Action Summary

**Summary of MigrationDoctor GitHub Action:**

MigrationDoctor is a .NET global tool and GitHub Action designed to perform static analysis on database migration code across multiple programming languages and ORM frameworks. It helps catch common production-downtime hazards in migrations by parsing them statically without requiring live database connections. Key features include:

1. **Zero-database, multi-language support** for C#, TypeScript/JS, Python, Go, and raw SQL.
2. **Static analysis** of migration code to identify potential issues like `DropColumn` crashes or non-concurrent index builds.
3. **File-based suppression** using comments (`// migration-doctor-ignore: MD001`) and command-line flags.
4. **Expand-Contract zero-downtime fixes** by providing the exact line numbers and error details of detected issues.

MigrationDoctor automates the detection and resolution of migration hazards, ensuring that team members can quickly identify and fix potential production problems in their database migrations.

## What's Changed

## What's Changed
* Bump Microsoft.CodeAnalysis.CSharp from 4.12.0 to 5.12.0 by @dependabot[bot] in https://github.com/wwwxiz/migration-doctor/pull/1

## New Contributors
* @dependabot[bot] made their first contribution in https://github.com/wwwxiz/migration-doctor/pull/1

**Full Changelog**: https://github.com/wwwxiz/migration-doctor/compare/v1.0.0...v2.0.0
