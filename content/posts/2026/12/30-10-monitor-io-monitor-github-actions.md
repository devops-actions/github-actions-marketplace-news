---
title: Monitor.io for GitHub Actions
date: 2026-12-30 10:08:01 +00:00
tags:
  - monitor-io
  - GitHub Actions
draft: false
repo: https://github.com/monitor-io/monitor-github-actions
marketplace: https://github.com/marketplace/actions/monitor-io-for-github-actions
version: v1.1.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action monitors GitHub Actions workflows by tracking run details, extracting cron triggers, and providing alerts for failures, long durations, or late starts. It integrates with Monitor.io for real-time monitoring and alerting.
---


Version updated for **https://github.com/monitor-io/monitor-github-actions** to version **v1.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/monitor-io-for-github-actions) to find the latest changes.

## Action Summary

This GitHub Action monitors GitHub Actions workflows by tracking run details, extracting cron triggers, and providing alerts for failures, long durations, or late starts. It integrates with Monitor.io for real-time monitoring and alerting.

## What's Changed

### Changed

- Updated runtime target to `node24` in `action.yml` and Node 24 in CI workflows to meet dependency engine requirements. Self-hosted runners must be v2.327.0 or newer.
- Updated dependencies:
  - `@actions/core` to `3.0.1`
  - `@actions/github` to `9.1.1`
  - `@monitorio/sdk` to `3.4.0`
  - `@vercel/ncc` to `0.45.1`
  - `eslint` to `10.17.0` (migrated to ESLint flat config)
  - `actions/checkout`, `actions/setup-node`, and `actions/upload-artifact` to `v7` in CI workflows

