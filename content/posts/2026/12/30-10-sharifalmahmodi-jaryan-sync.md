---
title: Jaryan sync-schedule gate
date: 2026-12-30 10:40:09 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/jaryan-sync
marketplace: https://github.com/marketplace/actions/jaryan-sync-schedule-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Jaryan is an offline-first sync platform designed to optimize bandwidth usage by prioritizing critical updates and compacting superseded records. It uses the JARYAN algorithm to decide which pending operations should be executed, ensuring fairness among different sites and reducing wasted bytes in sync sessions.
---


Version updated for **https://github.com/sharifalmahmodi/jaryan-sync** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/jaryan-sync-schedule-gate) to find the latest changes.

## Action Summary

Jaryan is an offline-first sync platform designed to optimize bandwidth usage by prioritizing critical updates and compacting superseded records. It uses the JARYAN algorithm to decide which pending operations should be executed, ensuring fairness among different sites and reducing wasted bytes in sync sessions.

## What's Changed

Op envelope validation refuses stamp-poison deps/seq, out-of-range priority, non-finite values and unknown keys by name with HTTP 400. 42 tests. Benchmark: scripts/op_envelope_benchmark.py (bars B1-B5).
