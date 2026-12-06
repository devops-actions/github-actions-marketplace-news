---
title: SchemaWall Postgres Gate
date: 2026-12-06 14:42:57 +00:00
tags:
  - schemawall
  - GitHub Actions
draft: false
repo: https://github.com/schemawall/schemawall
marketplace: https://github.com/marketplace/actions/schemawall-postgres-gate
version: v0.2.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SchemaWall is a GitHub Action and CLI tool that automates real RLS intrusion tests and DDL safety gates for PostgreSQL and Supabase PRs. It verifies these checks inside an isolated in-memory PGlite worker, providing zero code egress and capabilities such as RLS testing, DDL safety guards, and security definition inspection. The OSS version of the action is MIT-licensed and runs inside a runner without Docker. For enhanced features like CRUD write probes, cross-tenant isolation, and tamper-proof external PR checks, SchemaWall Hosted App offers a paid subscription plan with free access for private repositories.
---


Version updated for **https://github.com/schemawall/schemawall** to version **v0.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/schemawall-postgres-gate) to find the latest changes.

## Action Summary

SchemaWall is a GitHub Action and CLI tool that automates real RLS intrusion tests and DDL safety gates for PostgreSQL and Supabase PRs. It verifies these checks inside an isolated in-memory PGlite worker, providing zero code egress and capabilities such as RLS testing, DDL safety guards, and security definition inspection. The OSS version of the action is MIT-licensed and runs inside a runner without Docker. For enhanced features like CRUD write probes, cross-tenant isolation, and tamper-proof external PR checks, SchemaWall Hosted App offers a paid subscription plan with free access for private repositories.

## What's Changed

Fix GitHub Actions runner pnpm version mismatch by invoking pinned pnpm@11.22.0 directly instead of corepack.
