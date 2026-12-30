---
title: Multi-Tenant Isolation & Postgres/Supabase RLS PR Gate
date: 2026-12-30 01:59:28 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/multi-tenant-rls-gate
marketplace: https://github.com/marketplace/actions/multi-tenant-isolation-postgres-supabase-rls-pr-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the enforcement of multi-tenant isolation rules in PostgreSQL and Supabase databases, ensuring data security by preventing cross-tenant data leaks. It provides a CLI tool for scanning repositories, generating SARIF reports, CSVs, and JSON files with deterministic outputs. The action supports various databases and ORM frameworks, including Prisma, Drizzle, TypeORM, SQLAlchemy, EF Core, Hibernate, Redis/Cache, and S3/Supabase Storage.
---


Version updated for **https://github.com/datadock-labs/multi-tenant-rls-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/multi-tenant-isolation-postgres-supabase-rls-pr-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the enforcement of multi-tenant isolation rules in PostgreSQL and Supabase databases, ensuring data security by preventing cross-tenant data leaks. It provides a CLI tool for scanning repositories, generating SARIF reports, CSVs, and JSON files with deterministic outputs. The action supports various databases and ORM frameworks, including Prisma, Drizzle, TypeORM, SQLAlchemy, EF Core, Hibernate, Redis/Cache, and S3/Supabase Storage.

## What's Changed

Offline PostgreSQL/Supabase Row-Level Security (RLS) & ORM multi-tenant isolation gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-multi-tenant-rls-gate.html
- Support: https://datadock-labs.github.io/support.html
