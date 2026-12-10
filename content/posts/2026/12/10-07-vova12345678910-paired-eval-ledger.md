---
title: Paired Eval Ledger
date: 2026-12-10 07:03:51 +00:00
tags:
  - vova12345678910
  - GitHub Actions
draft: false
repo: https://github.com/vova12345678910/paired-eval-ledger
marketplace: https://github.com/marketplace/actions/paired-eval-ledger
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Paired Eval Ledger is an action that checks for changes in model evaluation scores between two datasets (baseline and candidate) by comparing their mean scores. It ensures that each case ID appears exactly once on both sides before performing the comparison. The action outputs whether there was a regression, cohort change, or invalid data, with configurable thresholds for score differences.
---


Version updated for **https://github.com/vova12345678910/paired-eval-ledger** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/paired-eval-ledger) to find the latest changes.

## Action Summary

Paired Eval Ledger is an action that checks for changes in model evaluation scores between two datasets (baseline and candidate) by comparing their mean scores. It ensures that each case ID appears exactly once on both sides before performing the comparison. The action outputs whether there was a regression, cohort change, or invalid data, with configurable thresholds for score differences.

## What's Changed

Compare baseline and candidate scores for matching evaluation cases in CI. See the README for the input format and workflow example.
