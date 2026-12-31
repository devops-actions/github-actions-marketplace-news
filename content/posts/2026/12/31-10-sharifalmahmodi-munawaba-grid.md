---
title: Munawaba dispatch-equity gate
date: 2026-12-31 10:10:33 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/munawaba-grid
marketplace: https://github.com/marketplace/actions/munawaba-dispatch-equity-gate
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Munawaba is an automated fair energy allocation system designed to manage microgrids in regions like Yemen, Lebanon, Iraq, and Gaza, where electricity is bought by the ampere from local generators. It ensures that critical loads are served first, contract requirements are respected, and fairness is maintained through a ledger of debt payments. The action automates various tasks such as initializing the system, fetching data, seeding it with city-specific information, simulating operator sheets, billing based on power usage, serving an API for operations, managing Docker containers, and auditing system integrity to ensure fair energy distribution without requiring pilot programs or user interactions.
---


Version updated for **https://github.com/sharifalmahmodi/munawaba-grid** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/munawaba-dispatch-equity-gate) to find the latest changes.

## Action Summary

Munawaba is an automated fair energy allocation system designed to manage microgrids in regions like Yemen, Lebanon, Iraq, and Gaza, where electricity is bought by the ampere from local generators. It ensures that critical loads are served first, contract requirements are respected, and fairness is maintained through a ledger of debt payments. The action automates various tasks such as initializing the system, fetching data, seeding it with city-specific information, simulating operator sheets, billing based on power usage, serving an API for operations, managing Docker containers, and auditing system integrity to ensure fair energy distribution without requiring pilot programs or user interactions.

## What's Changed

## v0.9.0 — Resource-envelope caps

Resource-envelope caps are now refused by name before allocation:

- Horizon: 26280h
- Feeders: 256
- Feeder-hours: 1,000,000
- Strategies: 8 distinct
- Telemetry batch: 100,000 / limit 87,600
- Drain: 10,000
- Forecast history: 24..87,600

- 43 tests.
- Controls byte-identical to 0.8.0.

**Declared breaking:** over-cap, duplicate-strategy, and `limit=-1` payloads are now refused.
