---
title: Paired Eval Ledger
date: 2026-12-13 06:41:32 +00:00
tags:
  - vova12345678910
  - GitHub Actions
draft: false
repo: https://github.com/vova12345678910/paired-eval-ledger
marketplace: https://github.com/marketplace/actions/paired-eval-ledger
version: v1.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the paired evaluation of two JSONL files containing test cases with scores, allowing users to verify the accuracy of models or processes by comparing their mean scores against baseline data without invoking a model. It checks that all case IDs appear exactly once on each side and compares their mean scores, providing insights into performance improvements and regression issues. The paid edition includes additional features like cohort limits, latency comparison, and report generation in JUnit, JSON, and HTML formats.
---


Version updated for **https://github.com/vova12345678910/paired-eval-ledger** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/paired-eval-ledger) to find the latest changes.

## Action Summary

This GitHub Action automates the paired evaluation of two JSONL files containing test cases with scores, allowing users to verify the accuracy of models or processes by comparing their mean scores against baseline data without invoking a model. It checks that all case IDs appear exactly once on each side and compares their mean scores, providing insights into performance improvements and regression issues. The paid edition includes additional features like cohort limits, latency comparison, and report generation in JUnit, JSON, and HTML formats.

## What's Changed

## Paired Eval Ledger Action and offline CLI 1.0.2

Match baseline and candidate JSONL rows by case ID and check the absolute mean-score drop.

Use `vova12345678910/paired-eval-ledger@v1.0.2` in your workflow with the inputs in the [README](https://github.com/vova12345678910/paired-eval-ledger/blob/v1.0.2/README.md).

Download `paired-eval-ledger-cli-1.0.2.zip` under **Assets**. After extraction, run the included example with Python 3.9+.

```sh
cd paired-eval-ledger-cli-1.0.2
python3 check.py examples/base.jsonl examples/good.jsonl
```

### Changelog

- Action metadata now quotes every description. CI checks the metadata and the checker exit codes for clean, failing, and missing inputs.
- A clean sample exits 0 and a sample with a finding exits 1. Both were tested from the downloadable ZIP.

SHA-256: `dfdda9ace3a0a0919aec337756e3fe84476f5d789f179f5c65c91087ec1ee262`

[Get the paid edition · Paired Eval Ledger Studio · $29](https://app.lava.top/products/34a253a7-e8b2-4b4d-b0fa-f1638fa376d7)

