---
title: HeatShift Guard audit / heat-safety gate
date: 2026-12-30 01:01:01 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/heatshift-guard
marketplace: https://github.com/marketplace/actions/heatshift-guard-audit-heat-safety-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  HeatShift Guard automates the planning of safe shift schedules in hot climates based on weather data inputs, using a conformal upper bound method to ensure workers are not exposed beyond a critical heat stress threshold. It estimates WBGT (Wind-Based Heat Index) from temperature and humidity, considering other variables such as hour, date, latitude, and wind speed, and optimizes the shift plan under ACGIH criteria to minimize violation minutes while maintaining worker safety. The action outputs a supervisor sheet in English and Arabic, along with an audit JSON for record-keeping purposes.
---


Version updated for **https://github.com/sharifalmahmodi/heatshift-guard** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/heatshift-guard-audit-heat-safety-gate) to find the latest changes.

## Action Summary

HeatShift Guard automates the planning of safe shift schedules in hot climates based on weather data inputs, using a conformal upper bound method to ensure workers are not exposed beyond a critical heat stress threshold. It estimates WBGT (Wind-Based Heat Index) from temperature and humidity, considering other variables such as hour, date, latitude, and wind speed, and optimizes the shift plan under ACGIH criteria to minimize violation minutes while maintaining worker safety. The action outputs a supervisor sheet in English and Arabic, along with an audit JSON for record-keeping purposes.

## What's Changed

## Gate contract depth update

- The gate now names acclimatization ramp-cap weakenings, which previously passed silently in 4/4 cases (for example, planned work increasing from 132 to 615 min).
- Invalid gate thresholds and flags are refused by name in 18/18 cases; CLI `nan`/`inf` values exit with code 3.
- A zero-baseline exposure increase now fails the gate.
- Controls are unchanged.
- 43 tests pass.
- Headline metrics were not re-run in this release (declared).
