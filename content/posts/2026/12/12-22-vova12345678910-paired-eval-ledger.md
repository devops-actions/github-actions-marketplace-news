---
title: Paired Eval Ledger
date: 2026-12-12 22:39:28 +00:00
tags:
  - vova12345678910
  - GitHub Actions
draft: false
repo: https://github.com/vova12345678910/paired-eval-ledger
marketplace: https://github.com/marketplace/actions/paired-eval-ledger
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Paired Eval Ledger automates the process of comparing two sets of evaluation results to identify missing test cases before a mean score drop surpasses a specified threshold, allowing developers to ensure comprehensive coverage and maintain a consistent quality standard in their applications. The free Action checks case IDs and mean loss, while the paid edition adds cohort limits, latency comparisons, and JUnit/JSON/HTML export capabilities for more detailed reporting.
---


Version updated for **https://github.com/vova12345678910/paired-eval-ledger** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/paired-eval-ledger) to find the latest changes.

## Action Summary

Paired Eval Ledger automates the process of comparing two sets of evaluation results to identify missing test cases before a mean score drop surpasses a specified threshold, allowing developers to ensure comprehensive coverage and maintain a consistent quality standard in their applications. The free Action checks case IDs and mean loss, while the paid edition adds cohort limits, latency comparisons, and JUnit/JSON/HTML export capabilities for more detailed reporting.

## What's Changed

## Paired Eval Ledger offline CLI 1.0.1

Match baseline and candidate JSONL rows by case ID and check the absolute mean-score drop. Download `paired-eval-ledger-cli-1.0.1.zip` under **Assets**. After extraction, run the included example with Python 3.9+.

```sh
cd paired-eval-ledger-cli-1.0.1
python3 check.py examples/base.jsonl examples/good.jsonl
```

### Changelog

- The free checker now uses MIT and prints one optional GitHub star link after a finding. No network calls.
- A clean sample exits 0 and a sample with a finding exits 1. Both were tested from the downloadable ZIP.

SHA-256: `c4f041554dffcda56a16d2df5c2dcbf2c829550a3e069be2027ef4f8eccb65e8`

[Get the paid edition · Paired Eval Ledger Studio · $29](https://app.lava.top/products/34a253a7-e8b2-4b4d-b0fa-f1638fa376d7)

