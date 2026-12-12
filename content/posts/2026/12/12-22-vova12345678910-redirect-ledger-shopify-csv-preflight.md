---
title: Redirect Ledger Shopify CSV Preflight
date: 2026-12-12 22:38:04 +00:00
tags:
  - vova12345678910
  - GitHub Actions
draft: false
repo: https://github.com/vova12345678910/redirect-ledger-shopify-csv-preflight
marketplace: https://github.com/marketplace/actions/redirect-ledger-shopify-csv-preflight
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Redirect Ledger Shopify CSV Preflight action is a free tool that checks a single Shopify CSV offline for conflicting sources and malformed paths. It identifies self-loops and helps catch potential errors before importing redirects into a Shopify store. The paid edition offers more advanced features, such as tracing multi-hop cycles and checking historical coverage.
---


Version updated for **https://github.com/vova12345678910/redirect-ledger-shopify-csv-preflight** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/redirect-ledger-shopify-csv-preflight) to find the latest changes.

## Action Summary

The Redirect Ledger Shopify CSV Preflight action is a free tool that checks a single Shopify CSV offline for conflicting sources and malformed paths. It identifies self-loops and helps catch potential errors before importing redirects into a Shopify store. The paid edition offers more advanced features, such as tracing multi-hop cycles and checking historical coverage.

## What's Changed

## Redirect Ledger offline CLI 1.0.1

Check Shopify redirect CSV rows for conflicting targets and immediate self-loops. Download `redirect-ledger-shopify-csv-preflight-cli-1.0.1.zip` under **Assets**. After extraction, run the included example with Python 3.9+.

```sh
cd redirect-ledger-shopify-csv-preflight-cli-1.0.1
python3 check.py examples/good.csv
```

### Changelog

- The free checker now uses MIT and prints one optional GitHub star link after a finding. No network calls.
- A clean sample exits 0 and a sample with a finding exits 1. Both were tested from the downloadable ZIP.

SHA-256: `ea3b08a98b4e0e9ab173daa15bbf4c965e01a90c440401c50973cd0da7aa364a`

[Get the paid edition · Redirect Ledger Agency · $49](https://app.lava.top/products/3782ce7b-e88d-4e7e-b760-9c5189ac2c99)

