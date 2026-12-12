---
title: MigrationDoctor — Zero-Downtime ORM Migration Linter
date: 2026-12-12 14:49:10 +00:00
tags:
  - wwwxiz
  - GitHub Actions
draft: false
repo: https://github.com/wwwxiz/migration-doctor
marketplace: https://github.com/marketplace/actions/migrationdoctor-zero-downtime-orm-migration-linter
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **MigrationDoctor** is a fast, zero-database ORM migration safety & zero-downtime linter. It automates the detection and prevention of production-downtime hazards across C#, SQL, TypeScript/JS, Python, and Go migrations. By parsing migration code statically in milliseconds, it provides precise error messages indicating the exact `File:Line` where issues occur.
---


Version updated for **https://github.com/wwwxiz/migration-doctor** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/migrationdoctor-zero-downtime-orm-migration-linter) to find the latest changes.

## Action Summary

**MigrationDoctor** is a fast, zero-database ORM migration safety & zero-downtime linter. It automates the detection and prevention of production-downtime hazards across C#, SQL, TypeScript/JS, Python, and Go migrations. By parsing migration code statically in milliseconds, it provides precise error messages indicating the exact `File:Line` where issues occur.

## What's Changed

## 🛡️ MigrationDoctor v1 (Initial Release)

A fast, **zero-database** ORM migration safety & zero-downtime linter (**.NET 10 Global Tool** + **GitHub Action**). Uses **Roslyn AST parsing** to catch production-downtime hazards in **C# Entity Framework Core** migrations in milliseconds—with no live database connection required.

### Highlights
- **8 Built-in Zero-Downtime Rules (`MD001`–`MD008`)**: Catches `DropColumn`, `DropTable`, non-nullable `AddColumn` without defaults, in-place `RenameColumn`/`RenameTable`, locking `AlterColumn`, dangerous raw `.Sql(...)`, unindexed Foreign Keys, and irreversible `Down()` migrations—with exact **Expand-Contract** remediation advice.
- **PR Git-Diff Mode (`--since-ref origin/main`)**: Audit only newly added or modified migrations in Pull Requests.
- **Inline Approval Comments**: Support `// migration-doctor-ignore: MD001` for intentional Phase 2 contract cleanups.
- **4 Reporters**: Terminal (`Spectre.Console`), Markdown (`$GITHUB_STEP_SUMMARY` & auto-updating PR comments), JSON, and line-accurate **OASIS SARIF 2.1.0** for GitHub Code Scanning.
- **Install Globally**: `dotnet tool install -g Wwwxiz.MigrationDoctor`
- **GitHub Action**: `uses: wwwxiz/migration-doctor@v1`
