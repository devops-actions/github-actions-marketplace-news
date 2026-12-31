---
title: Runner Telemetry Action
date: 2026-12-31 03:04:42 +00:00
tags:
  - tsviz
  - GitHub Actions
draft: false
repo: https://github.com/tsviz/actions-runner-telemetry
marketplace: https://github.com/marketplace/actions/runner-telemetry-action
version: v1.7.5
dependentsNumber: "8"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Runner Telemetry Action monitors CPU, memory, disk I/O, and processes in GitHub Actions workflows to provide real-time insights into resource utilization and help identify potential areas for optimization. It offers a detailed report that helps users understand the performance of their jobs and make informed decisions about runner size and configurations.
---


Version updated for **https://github.com/tsviz/actions-runner-telemetry** to version **v1.7.5**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runner-telemetry-action) to find the latest changes.

## Action Summary

The Runner Telemetry Action monitors CPU, memory, disk I/O, and processes in GitHub Actions workflows to provide real-time insights into resource utilization and help identify potential areas for optimization. It offers a detailed report that helps users understand the performance of their jobs and make informed decisions about runner size and configurations.

## What's Changed

## Changes

- Updated artifact-upload dependencies and removed the unused vulnerable glob dependency path.
- Fixed built-in artifact uploads being skipped after explicit stop mode generated reports.
- Added archive compatibility and explicit-stop upload regression coverage.
- Documented immutable version tags and the moving v1 and latest aliases.

## Validation

- Node.js 24 end-to-end tests passed on Linux, macOS, and Windows.
- Built-in artifacts were downloaded and all five reports verified on each platform.
- All seven functional-suite jobs passed on commit c43280d8eadfda4eb7964104e50fb1cf62f3d572.
- Dependabot reports zero open alerts.

E2E: https://github.com/tsviz/actions-runner-telemetry/actions/runs/52846744541
Functional tests: https://github.com/tsviz/actions-runner-telemetry/actions/runs/52846752123
