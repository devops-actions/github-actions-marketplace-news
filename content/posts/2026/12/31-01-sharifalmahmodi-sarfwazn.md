---
title: SarfWazn corridor-cost gate
date: 2026-12-31 01:34:31 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/sarfwazn
marketplace: https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SarfWazn is a self-hosted platform that optimizes remittance schedules to minimize total costs and liquidity penalties, using real-world World Bank remittance pricing data. It compares different scheduling strategies, such as monthly batches, fixed quarter batching, and corridor-average providers, and measures their effectiveness based on actual cost and liquidity penalties. The action provides insights into fee-only ranking regret, optimal batch size, cash-pickup only costs, split-sending across providers, provider persistence forecasts, SDG 10.c metrics, and access-point dedupe performance.
---


Version updated for **https://github.com/sharifalmahmodi/sarfwazn** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate) to find the latest changes.

## Action Summary

SarfWazn is a self-hosted platform that optimizes remittance schedules to minimize total costs and liquidity penalties, using real-world World Bank remittance pricing data. It compares different scheduling strategies, such as monthly batches, fixed quarter batching, and corridor-average providers, and measures their effectiveness based on actual cost and liquidity penalties. The action provides insights into fee-only ranking regret, optimal batch size, cash-pickup only costs, split-sending across providers, provider persistence forecasts, SDG 10.c metrics, and access-point dedupe performance.

## What's Changed

## Resource envelope

Named caps are now refused before allocation:

- Horizon needs/months <= 600
- `max_batch` <= 36
- Split grid <= 1000 units
- `list_jobs` limit 1..1000

These were measured on 0.8.0 first: a `months=10^7` job, a `max_batch` 75x slowdown, a `10^11`-entry split grid, and `list_jobs(-1)` returning all jobs.

- 49 tests
- Controls unchanged: MoneyGram 2.3%, SmaRT 2.333, avg 2.401, plan 30.4
- Headline backtest not re-run

**Breaking:** over-cap inputs are now refused by name.
