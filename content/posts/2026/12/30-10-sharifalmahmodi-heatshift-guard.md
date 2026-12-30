---
title: HeatShift Guard audit / heat-safety gate
date: 2026-12-30 10:43:34 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/heatshift-guard
marketplace: https://github.com/marketplace/actions/heatshift-guard-audit-heat-safety-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  HeatShift Guard estimates WBGT index from weather data and optimizes shift plans to reduce heat exposure, using a conformal upper bound approach. It provides insights into safety and efficiency by offering a supervisor sheet and audit JSON report. The tool automates the planning process for preventing excessive heat exposure in workplaces.
---


Version updated for **https://github.com/sharifalmahmodi/heatshift-guard** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/heatshift-guard-audit-heat-safety-gate) to find the latest changes.

## Action Summary

HeatShift Guard estimates WBGT index from weather data and optimizes shift plans to reduce heat exposure, using a conformal upper bound approach. It provides insights into safety and efficiency by offering a supervisor sheet and audit JSON report. The tool automates the planning process for preventing excessive heat exposure in workplaces.

## What's Changed

Duplicate CSV columns and duplicate JSON keys in gate scenarios/model artifact, plus NaN/Infinity constants, are now refused by name with CLI exit 3 instead of silently last-wins. Measured before: a duplicated temp_c column planned a 48°C day as 25°C (upper-90 23.71 instead of 43.55°C). 47 tests pass; headline metrics not re-run.
