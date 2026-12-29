---
title: SarfWazn corridor-cost gate
date: 2026-12-29 10:10:47 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/sarfwazn
marketplace: https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, SarfWazn, is a self-hosted planning, audit, and SDG-analytics platform designed to optimise remittance schedules by evaluating total costs across different send-schedule strategies. It provides insights into the effective cost of sending money through various providers, helping users choose the most efficient schedule that minimizes costs while considering liquidity penalties. The action also calculates provider persistence forecasts and measures the impact on SDGs 10.c and 2025Q3, offering a comprehensive approach to remittance planning.
---


Version updated for **https://github.com/sharifalmahmodi/sarfwazn** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sarfwazn-corridor-cost-gate) to find the latest changes.

## Action Summary

This GitHub Action, SarfWazn, is a self-hosted planning, audit, and SDG-analytics platform designed to optimise remittance schedules by evaluating total costs across different send-schedule strategies. It provides insights into the effective cost of sending money through various providers, helping users choose the most efficient schedule that minimizes costs while considering liquidity penalties. The action also calculates provider persistence forecasts and measures the impact on SDGs 10.c and 2025Q3, offering a comprehensive approach to remittance planning.

## What's Changed

Snapshot integrity: gate/analytics/store refuse mixed-period snapshots; ingest validates finite numbers, FX margin fraction, plausibility band (-2,40)%, and unknown/missing fields are refused by name.

Measured on 0.6.0: a mixed-period candidate hid a SAU-YEM +3pp regression (gate passed 2.272%), fee200=nan passed with a NaN mean, and a corrupt row became cheapest at -50.0%. 0.7.0 refuses all three by name, CLI exit 3.

40 tests. Headline backtest unchanged, not re-run.
