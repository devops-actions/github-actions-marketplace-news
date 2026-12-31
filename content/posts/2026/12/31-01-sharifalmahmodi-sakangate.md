---
title: SakanGate assess / re-occupancy gate
date: 2026-12-31 01:39:27 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/sakangate
marketplace: https://github.com/marketplace/actions/sakangate-assess-re-occupancy-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SakanGate is an offline tool designed to help municipalities allocate resources more effectively during aftershocks. It estimates the risk of a damaging aftershock, allocates building-inspection crew-days across districts using its SAKAN algorithm, and provides a re-occupancy sheet that can be read aloud or posted. The action automates key tasks such as calculating aftershock probabilities and optimizing resource allocation based on historical data.
---


Version updated for **https://github.com/sharifalmahmodi/sakangate** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sakangate-assess-re-occupancy-gate) to find the latest changes.

## Action Summary

SakanGate is an offline tool designed to help municipalities allocate resources more effectively during aftershocks. It estimates the risk of a damaging aftershock, allocates building-inspection crew-days across districts using its SAKAN algorithm, and provides a re-occupancy sheet that can be read aloud or posted. The action automates key tasks such as calculating aftershock probabilities and optimizing resource allocation based on historical data.

## What's Changed

## SakanGate 0.8.0 — text-door strict JSON decoding

Strict JSON decoding at the text doors: duplicate JSON keys, NaN, Infinity, overflow, oversized input, deep nesting, and invalid UTF-8 are now refused by name at the assess, gate, and model doors.

- 46 tests
- Text-door benchmark B1-B5 pass (`scripts/text_door_benchmark.py`, `docs/text-door.json`)
- Headline LOSO metrics were not re-run in this release.
