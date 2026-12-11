---
title: Lockwise Migration Safety Linter
date: 2026-12-11 07:07:08 +00:00
tags:
  - Shiprig
  - GitHub Actions
draft: false
repo: https://github.com/Shiprig/lockwise-action
marketplace: https://github.com/marketplace/actions/lockwise-migration-safety-linter
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the linting of PostgreSQL migration files using Drizzle Kit, Prisma Migrate, or raw SQL. It checks for potential issues in these migrations and provides a single idempotent sticky PR comment with safe ORM-specific rewrites. Optionally, it emits SARIF v2.1.0 for GitHub Code Scanning to facilitate continuous integration and code quality analysis. The action is designed to run on pull requests for specific directories containing SQL files and supports various ORM modes and configurations.
---


Version updated for **https://github.com/Shiprig/lockwise-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lockwise-migration-safety-linter) to find the latest changes.

## Action Summary

This GitHub Action automates the linting of PostgreSQL migration files using Drizzle Kit, Prisma Migrate, or raw SQL. It checks for potential issues in these migrations and provides a single idempotent sticky PR comment with safe ORM-specific rewrites. Optionally, it emits SARIF v2.1.0 for GitHub Code Scanning to facilitate continuous integration and code quality analysis. The action is designed to run on pull requests for specific directories containing SQL files and supports various ORM modes and configurations.

## What's Changed

Initial release of Lockwise GitHub Action (16 PostgreSQL migration safety rules for Drizzle Kit, Prisma Migrate, and raw SQL, with sticky PR comments and SARIF output).
