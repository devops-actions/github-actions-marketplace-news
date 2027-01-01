---
title: Lucash shell static analysis
date: 2027-01-01 02:07:28 +00:00
tags:
  - lucash-org
  - GitHub Actions
draft: false
repo: https://github.com/lucash-org/lucash-audit-action
marketplace: https://github.com/marketplace/actions/lucash-shell-static-analysis
version: v1.1.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  The Lucash Shell Static Analysis action automates the static analysis of Bash and Lucash scripts in GitHub Actions. It detects shell hazards, performs type checking on Lucash code, and optionally verifies supported contracts using Z3. The action wraps an immutable Lucash release at build time to ensure consistency across runs. Users can use this action alongside ShellCheck for comprehensive linting and auditing.
---


Version updated for **https://github.com/lucash-org/lucash-audit-action** to version **v1.1.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lucash-shell-static-analysis) to find the latest changes.

## Action Summary

The Lucash Shell Static Analysis action automates the static analysis of Bash and Lucash scripts in GitHub Actions. It detects shell hazards, performs type checking on Lucash code, and optionally verifies supported contracts using Z3. The action wraps an immutable Lucash release at build time to ensure consistency across runs. Users can use this action alongside ShellCheck for comprehensive linting and auditing.

## What's Changed

Adds an optional verified Debian slim image containing Lucash 0.11.0, ShellCheck and Z3 for Linux amd64 and arm64. Native mode remains the default. Use the pinned manifest `ghcr.io/lucash-org/lucash-audit-action@sha256:591e2eb42a09d0703657c9970cc0c914cf9506a80c19ccfbc6de1989160bba8b`. Both native image builds and smoke checks passed; the hosted build provenance and anonymous manifest access were independently verified. Generated files can be excluded through explicit repository-relative glob patterns.
