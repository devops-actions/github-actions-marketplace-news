---
title: MawjGate assess / CI allocation gate
date: 2026-12-31 01:36:55 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/mawjgate
marketplace: https://github.com/marketplace/actions/mawjgate-assess-ci-allocation-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  MawjGate is a decision-making tool that helps coastal coordinators allocate resources during cyclone warnings by predicting which segments will be affected based on past storm data. It measures and automates the process of segment-level decision-making, ensuring optimal allocation of teams and kits to ensure safety.
---


Version updated for **https://github.com/sharifalmahmodi/mawjgate** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mawjgate-assess-ci-allocation-gate) to find the latest changes.

## Action Summary

MawjGate is a decision-making tool that helps coastal coordinators allocate resources during cyclone warnings by predicting which segments will be affected based on past storm data. It measures and automates the process of segment-level decision-making, ensuring optimal allocation of teams and kits to ensure safety.

## What's Changed

## Strict JSON text door

MawjGate 0.8.0 adds a strict JSON text door at the assess, gate and model doors. Malformed text is now refused by name instead of being silently coerced:

- duplicate keys (including escaped and identical duplicates)
- `NaN` / `Infinity`
- float overflow
- oversized integers
- deep nesting
- invalid UTF-8
- lone surrogates

### Measured 0.7.0 gap

In 0.7.0, duplicate `teams` keys silently collapsed 4 teams to 1, leaving uncovered people rising from 2,599 to 37,920 while still exiting 0; a duplicate `wind_kt` downgraded an `OPEN_SHELTERS` decision. The text door refuses both by name.

### Verification

- 42 tests
- control outputs byte-identical
- headline metrics not re-run

Evidence: `docs/text-door.json`, benchmark in `scripts/text_door_benchmark.py`, screenshot `docs/screenshots/10-text-door.png`.
