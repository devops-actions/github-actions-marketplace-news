---
title: Jaryan sync-schedule gate
date: 2026-12-31 10:11:52 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/jaryan-sync
marketplace: https://github.com/marketplace/actions/jaryan-sync-schedule-gate
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Jaryan is a self-hosted sync platform designed for offline-first applications with weak or intermittent connectivity. It uses the JARYAN algorithm to decide which pending operations should be processed at any given time, ensuring that records are compacted and prioritized based on their importance and likelihood of future edits. The action automates the synchronization process by managing byte budgets and enforcing policies to optimize data delivery.
---


Version updated for **https://github.com/sharifalmahmodi/jaryan-sync** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/jaryan-sync-schedule-gate) to find the latest changes.

## Action Summary

Jaryan is a self-hosted sync platform designed for offline-first applications with weak or intermittent connectivity. It uses the JARYAN algorithm to decide which pending operations should be processed at any given time, ensuring that records are compacted and prioritized based on their importance and likelihood of future edits. The action automates the synchronization process by managing byte budgets and enforcing policies to optimize data delivery.

## What's Changed

Resource-envelope hardening (headline metrics unchanged).

- Named MAX_* resource caps are refused by field name before allocation at the SDK/API/CLI/client doors.
- 49 tests.
- Bars B1-B5 true.
- Controls byte-identical to 0.8.0.
- Headline metrics not re-run.

Declared breaking: over-cap inputs are refused by name.
