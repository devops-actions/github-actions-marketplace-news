---
title: ORM & Database Performance (N+1 & Index) Gate
date: 2026-12-30 01:24:56 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/orm-db-perf-gate
marketplace: https://github.com/marketplace/actions/orm-database-performance-n-1-index-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the identification and reporting of common ORM and database performance issues, such as N+1 queries, missing foreign-key indexes, unbounded scans, eager fetching/traps, bypassed transactions, deep pagination, raw SQL interpolation, connection-pool exhaustion, and unsafe production configurations. It provides a zero-runtime, zero-dependency Node ESM CLI and GitHub Action solution for quickly identifying and addressing performance issues in ORM and database applications, ensuring better application performance and scalability.
---


Version updated for **https://github.com/datadock-labs/orm-db-perf-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/orm-database-performance-n-1-index-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the identification and reporting of common ORM and database performance issues, such as N+1 queries, missing foreign-key indexes, unbounded scans, eager fetching/traps, bypassed transactions, deep pagination, raw SQL interpolation, connection-pool exhaustion, and unsafe production configurations. It provides a zero-runtime, zero-dependency Node ESM CLI and GitHub Action solution for quickly identifying and addressing performance issues in ORM and database applications, ensuring better application performance and scalability.

## What's Changed

Offline multi-ORM N+1 query, missing FK index & @Transactional performance gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-orm-db-perf-gate.html
- Support: https://datadock-labs.github.io/support.html
