---
title: BirGate assess / well-drying gate
date: 2026-12-29 23:53:32 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/birgate
marketplace: https://github.com/marketplace/actions/birgate-assess-well-drying-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  BirGate is an offline tool designed to help water authorities allocate scarce deepening/rehabilitation crew-days across districts based on well readings and critical depths. It estimates the probability of water tables crossing critical levels within 180 days, assigning a gate type (ACT_NOW / PREPARE / WATCH / STABLE / MEASURE_FIRST) to each well. The tool then uses the NAWBA algorithm to allocate crew-days efficiently, with an equity floor to ensure fair distribution among districts.
---


Version updated for **https://github.com/sharifalmahmodi/birgate** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/birgate-assess-well-drying-gate) to find the latest changes.

## Action Summary

BirGate is an offline tool designed to help water authorities allocate scarce deepening/rehabilitation crew-days across districts based on well readings and critical depths. It estimates the probability of water tables crossing critical levels within 180 days, assigning a gate type (ACT_NOW / PREPARE / WATCH / STABLE / MEASURE_FIRST) to each well. The tool then uses the NAWBA algorithm to allocate crew-days efficiently, with an equity floor to ensure fair distribution among districts.

## What's Changed

## Horizon completion integrity

NAWBA previously checked that a job **started** before the horizon, not that it **finished** inside it. Measured first on 0.6.0 (bars pre-registered; `scripts/horizon_completion_benchmark.py`, `docs/horizon-completion.json`):

- Across a horizon × crew-days × travel × queue grid, **150/313 scheduled jobs finished after the horizon** (worst **+385 days**).
- The CI gate counted **2,400 scheduled people** for 365-crew-day jobs in a 60-day horizon.

0.7.0 requires **`done_day <= horizon_days`** for a job to count as scheduled:

- Grid jobs finishing after the horizon: **0/163**.
- CI gate `scheduled_people` for those jobs: **0**.
- Infeasible jobs do not block feasible ones, and controls are unchanged.

**31 tests pass.**

Declared: jobs that cannot finish inside the horizon are now unscheduled; headline metrics were not re-run.
