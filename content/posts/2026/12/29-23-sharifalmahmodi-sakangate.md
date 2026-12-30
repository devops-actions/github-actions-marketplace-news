---
title: SakanGate assess / re-occupancy gate
date: 2026-12-29 23:54:41 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/sakangate
marketplace: https://github.com/marketplace/actions/sakangate-assess-re-occupancy-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SakanGate is an offline tool designed to help low-resource municipalities plan the re-occupancy of buildings after a mainshock. It estimates the risk of damaging aftershocks, assigns crew-days based on occupancy and fragility, and outputs a re-occupancy guide in Arabic. The tool uses machine learning models, including an adaptation of the Omori–Utsu method, to predict aftershock probabilities.
---


Version updated for **https://github.com/sharifalmahmodi/sakangate** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sakangate-assess-re-occupancy-gate) to find the latest changes.

## Action Summary

SakanGate is an offline tool designed to help low-resource municipalities plan the re-occupancy of buildings after a mainshock. It estimates the risk of damaging aftershocks, assigns crew-days based on occupancy and fragility, and outputs a re-occupancy guide in Arabic. The tool uses machine learning models, including an adaptation of the Omori–Utsu method, to predict aftershock probabilities.

## What's Changed

Gate contract (0.7.0):

- Masked crew cut (crews 6->2, buildings_per_crew_day 40->120) previously passed; now refused by name (throughput-assumption identity).
- Invalid gate parameters (NaN/inf/string thresholds, allow_protective_change="false") previously disarmed the gate; now refused by name, CLI exit 3.
- 41 tests.
- Headline LOSO metrics not re-run.
