---
title: FajrGate dawn triage gate
date: 2026-12-31 10:15:46 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/fajrgate
marketplace: https://github.com/marketplace/actions/fajrgate-dawn-triage-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action predicts tomorrow's low-visibility cause probabilities from forecast aggregates and automates school closures, fog delays, and rain restrictions based on measured skill at places it has never seen. It uses the MAFRAQ algorithm to make cause-specific decisions, improving upon existing solutions.
---


Version updated for **https://github.com/sharifalmahmodi/fajrgate** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fajrgate-dawn-triage-gate) to find the latest changes.

## Action Summary

This GitHub Action predicts tomorrow's low-visibility cause probabilities from forecast aggregates and automates school closures, fog delays, and rain restrictions based on measured skill at places it has never seen. It uses the MAFRAQ algorithm to make cause-specific decisions, improving upon existing solutions.

## What's Changed

Duplicate JSON keys were silently last-wins at every JSON door: a hidden duplicate cut p_dust from 0.7786 to 0.0612 with exit 0, a duplicate safety_odds weakening passed the CI gate, and corrupt model artifacts loaded silently.

0.8.0 refuses duplicate keys at any depth by name in the assess CLI, gate scenario loader, and model loader (CLI exit 3, ModelContractError). Controls unchanged (p_dust 0.7786, kappa 5.196). Identical-value duplicates are refused too; dict API unchanged. Headline LOSO metrics were not re-run. 51 tests pass, CI green.
