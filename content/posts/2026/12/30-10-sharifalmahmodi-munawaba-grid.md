---
title: Munawaba dispatch-equity gate
date: 2026-12-30 10:39:05 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/munawaba-grid
marketplace: https://github.com/marketplace/actions/munawaba-dispatch-equity-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:**
  Munawaba is an open-source microgrid dispatch tool that optimizes energy allocation and billing fairness for neighborhood generators in Arab cities, ensuring critical loads are met while respecting contracted amperes. It reduces unmet energy by 1.8% and critical unmet energy by 8.0%, improves worst feeder service from 67.6% to 71.1%, and lifts the fairness-debt ledger, making it a fair and auditable solution for microgrid management.
---


Version updated for **https://github.com/sharifalmahmodi/munawaba-grid** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/munawaba-dispatch-equity-gate) to find the latest changes.

## Action Summary

**Summary:**
Munawaba is an open-source microgrid dispatch tool that optimizes energy allocation and billing fairness for neighborhood generators in Arab cities, ensuring critical loads are met while respecting contracted amperes. It reduces unmet energy by 1.8% and critical unmet energy by 8.0%, improves worst feeder service from 67.6% to 71.1%, and lifts the fairness-debt ledger, making it a fair and auditable solution for microgrid management.

## What's Changed

## Master-data integrity

- Site/feeder configuration now has an explicit contract (`MasterDataContractError`).
- A conflicting feeder overwrite is refused instead of silently replacing the existing feeder (previously `INSERT OR REPLACE`; a bill could rise by +28%).
- Re-adding an identical feeder is idempotent.
- Legitimate changes go through an explicit, audited `update_feeder` path.
- The API returns named 400 errors for contract violations.

37 tests. Headline dispatch metrics were not re-run in this release (declared).
