---
title: realuptime check monitor status
date: 2026-12-11 07:10:56 +00:00
tags:
  - RealUptimeHQ
  - GitHub Actions
draft: false
repo: https://github.com/RealUptimeHQ/check-status-action
marketplace: https://github.com/marketplace/actions/realuptime-check-monitor-status
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks the status of one or more monitors from RealUptime.io and either fails the workflow if any are in a down or degraded state or reports their current statuses. It uses a read-only API key stored as a secret to authenticate requests and supports checking multiple monitor IDs, with options to fail on specific statuses or report outputs instead.
---


Version updated for **https://github.com/RealUptimeHQ/check-status-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/realuptime-check-monitor-status) to find the latest changes.

## Action Summary

This GitHub Action checks the status of one or more monitors from RealUptime.io and either fails the workflow if any are in a down or degraded state or reports their current statuses. It uses a read-only API key stored as a secret to authenticate requests and supports checking multiple monitor IDs, with options to fail on specific statuses or report outputs instead.

## What's Changed

The action works on every RealUptime plan, including Free. The README now has the current plan names and API limits. No change to how the action runs.
