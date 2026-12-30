---
title: WadiShield crossing gate
date: 2026-12-30 02:09:23 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/wadishield
marketplace: https://github.com/marketplace/actions/wadishield-crossing-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **WadiShield automates the assessment of flash-flood danger in arid basins by predicting and providing decision-making guidance based on daily rainfall data. It solves problems related to real-time flood risk evaluation without requiring gauge measurements, using historical data and machine learning models to determine appropriate crossing closures or alerts. The action provides a CLI interface for users to input rain data, area, and other parameters, and outputs a danger probability and closing recommendation in both English and Arabic.**
---


Version updated for **https://github.com/sharifalmahmodi/wadishield** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wadishield-crossing-gate) to find the latest changes.

## Action Summary

**WadiShield automates the assessment of flash-flood danger in arid basins by predicting and providing decision-making guidance based on daily rainfall data. It solves problems related to real-time flood risk evaluation without requiring gauge measurements, using historical data and machine learning models to determine appropriate crossing closures or alerts. The action provides a CLI interface for users to input rain data, area, and other parameters, and outputs a danger probability and closing recommendation in both English and Arabic.**

## What's Changed

The CI gate now validates its own parameters before scoring: `max_tier_drop` must be an int >= 0; the pp thresholds must be finite and >= 0; `allow_protective_change` must be a real bool. Invalid parameters are refused by name, and the CLI exits with code 3.

Measured on 0.6.0: a full disarm (NaN/NaN/inf/"false") passed the regressed candidate with 0 violations and the CLI printed GATE PASS with exit 0; string thresholds crashed unnamed.

After: invalid parameters refused 20/20, CLI invalid exit 3 (7/7), controls unchanged (identical candidate PASS, regressed candidate FAIL with the same 5 violations). 36 tests pass.

Declared residual: explicit large finite thresholds remain an operator choice; headline LOBO metrics were not re-run.

Evidence: `docs/gate-contract.json`, screenshot `docs/screenshots/09-gate-contract.png`.
