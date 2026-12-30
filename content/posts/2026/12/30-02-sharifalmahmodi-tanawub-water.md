---
title: Tanawub equity gate
date: 2026-12-30 02:07:53 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/tanawub-water
marketplace: https://github.com/marketplace/actions/tanawub-equity-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  TANAWUB is a self-hosted, offline-capable simulation and operations platform designed to optimize water distribution schedules for intermittent piped supply systems. It uses an algorithm called Tank-Aware Network Allocation With Uncertainty-Bounded rotation to reduce the worst-decile delivery of water in low-income households, leading to fairer access to resources. The action automates this optimization process, helping utilities manage their water distribution more efficiently and fairly.
---


Version updated for **https://github.com/sharifalmahmodi/tanawub-water** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tanawub-equity-gate) to find the latest changes.

## Action Summary

TANAWUB is a self-hosted, offline-capable simulation and operations platform designed to optimize water distribution schedules for intermittent piped supply systems. It uses an algorithm called Tank-Aware Network Allocation With Uncertainty-Bounded rotation to reduce the worst-decile delivery of water in low-income households, leading to fairer access to resources. The action automates this optimization process, helping utilities manage their water distribution more efficiently and fairly.

## What's Changed

Equity-gate integrity: corrupted metrics (NaN/inf/negative/bool/string) previously disarmed the equity gate in 8/12 cases and crashed on 1; 0.8.0 refuses 12/12 by name at construction and at the gate. Twin overflow refuses, zero-baseline percentages are null with strict JSON, and controls are unchanged. 49 tests. Headline metrics were not re-run.
