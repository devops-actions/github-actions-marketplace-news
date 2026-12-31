---
title: Tanawub equity gate
date: 2026-12-31 01:33:03 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/tanawub-water
marketplace: https://github.com/marketplace/actions/tanawub-equity-gate
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Tanawub is a self-hosted, offline-capable simulation/operations platform that optimizes intermittent water supply rotation algorithms to improve delivery fairness. It uses the Tanawub algorithm to balance water distribution among households with varying needs, leading to better performance compared to equal-hour or deficit-first methods. The tool provides insights into performance metrics such as worst-decile delivery and unmet need across different scenarios and network configurations.
---


Version updated for **https://github.com/sharifalmahmodi/tanawub-water** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tanawub-equity-gate) to find the latest changes.

## Action Summary

Tanawub is a self-hosted, offline-capable simulation/operations platform that optimizes intermittent water supply rotation algorithms to improve delivery fairness. It uses the Tanawub algorithm to balance water distribution among households with varying needs, leading to better performance compared to equal-hour or deficit-first methods. The tool provides insights into performance metrics such as worst-decile delivery and unmet need across different scenarios and network configurations.

## What's Changed

Resource envelope: small integers no longer amplify into unbounded allocation. weeks had no upper bound — one tiny JSON body (weeks=1000000) needed ~2.7 GB of prefix-list pointers, and weeks=20,000 measured +250 MB peak RSS at twin construction. Ingest extended pop/hh by households_per_junction before checking lengths, and unbounded zone ids built giant range sets, multi-megabyte errors, and 1 << zone masks. Since 0.9.0 a declared envelope refuses by name before allocating: MAX_WEEKS=52, MAX_ZONES=16, and ingest length checks before any list extension. Breaking: weeks > 52, > 16 zones, and schedule zone ids >= 16 now refuse (CLI exit 2; API recorded failed job + 422). Pre-registered benchmark refuses 10/10 grid cases by name with boundary controls and the strong-baseline control unchanged; 53 tests. Headline metrics unchanged (declared, not re-run). Simulation on benchmark networks; no utility pilot claimed.
