---
title: SarfWazn corridor-cost gate
date: 2026-12-30 10:44:48 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/sarfwazn
marketplace: https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SarfWazn is a self-hosted platform that optimizes remittance schedules to minimize total cost, including liquidity penalties. It compares different send-schedule strategies and ranks remittance providers by explicit fee while accounting for FX margin losses. The action automates the process of evaluating and comparing various scheduling options, providing insights into optimal send frequencies and costs across Arab corridors.
---


Version updated for **https://github.com/sharifalmahmodi/sarfwazn** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate) to find the latest changes.

## Action Summary

SarfWazn is a self-hosted platform that optimizes remittance schedules to minimize total cost, including liquidity penalties. It compares different send-schedule strategies and ranks remittance providers by explicit fee while accounting for FX margin losses. The action automates the process of evaluating and comparing various scheduling options, providing insights into optimal send frequencies and costs across Arab corridors.

## What's Changed

## SarfWazn 0.8.0 — domain integrity

- `Offer` / `Constraints` now validate at construction: corrupt direct construction is refused by field name. Previously a corrupt offer at -50% became the cheapest and the plan total was -1200.
- Amount validation.
- Benchmark bars: B1 11/11, B2 11/11, B3 24/24.
- Controls unchanged.
- 44 tests.
