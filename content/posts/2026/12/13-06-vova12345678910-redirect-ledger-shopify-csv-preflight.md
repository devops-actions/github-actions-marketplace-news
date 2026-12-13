---
title: Redirect Ledger Shopify CSV Preflight
date: 2026-12-13 06:40:44 +00:00
tags:
  - vova12345678910
  - GitHub Actions
draft: false
repo: https://github.com/vova12345678910/redirect-ledger-shopify-csv-preflight
marketplace: https://github.com/marketplace/actions/redirect-ledger-shopify-csv-preflight
version: v1.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Redirect Ledger Shopify CSV Preflight action is a free tool that checks a Shopify redirect CSV file offline to detect conflicts, malformed paths, and self-loops. It uses Python 3.9+ locally and does not contact stores. The paid edition provides features such as tracing multi-hop cycles, checking historical coverage, exporting CSV, JSON, and HTML reports.
---


Version updated for **https://github.com/vova12345678910/redirect-ledger-shopify-csv-preflight** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/redirect-ledger-shopify-csv-preflight) to find the latest changes.

## Action Summary

The Redirect Ledger Shopify CSV Preflight action is a free tool that checks a Shopify redirect CSV file offline to detect conflicts, malformed paths, and self-loops. It uses Python 3.9+ locally and does not contact stores. The paid edition provides features such as tracing multi-hop cycles, checking historical coverage, exporting CSV, JSON, and HTML reports.

## What's Changed

## Redirect Ledger Action and offline CLI 1.0.2

Check Shopify redirect CSV rows for conflicting targets and immediate self-loops.

Use `vova12345678910/redirect-ledger-shopify-csv-preflight@v1.0.2` in your workflow with the inputs in the [README](https://github.com/vova12345678910/redirect-ledger-shopify-csv-preflight/blob/v1.0.2/README.md).

Download `redirect-ledger-shopify-csv-preflight-cli-1.0.2.zip` under **Assets**. After extraction, run the included example with Python 3.9+.

```sh
cd redirect-ledger-shopify-csv-preflight-cli-1.0.2
python3 check.py examples/good.csv
```

### Changelog

- Action metadata now quotes every description. CI checks the metadata and the checker exit codes for clean, failing, and missing inputs.
- A clean sample exits 0 and a sample with a finding exits 1. Both were tested from the downloadable ZIP.

SHA-256: `1b5454b15c18ad7254ff5dadc19a4c105b3eb8891ea31b10905cc5adbd8c2c03`

[Get the paid edition · Redirect Ledger Agency · $49](https://app.lava.top/products/3782ce7b-e88d-4e7e-b760-9c5189ac2c99)

