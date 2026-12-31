---
title: DORA RoI xBRL-CSV Validator (EBA DPM 4.0)
date: 2026-12-31 17:25:41 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/dora-roi-xbrl
marketplace: https://github.com/marketplace/actions/dora-roi-xbrl-csv-validator-eba-dpm-4-0
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the offline verification of EU DORA Register of Information (RoI) EBA DPM 4.0 `xBRL-CSV` report packages before submission to financial regulators like BaFin, CSSF, and ACPR. It checks compliance with several validation rules, including strict checks for UTF-8 BOM corruption, invalid LEI checksums, and cross-table conditional errors. The action supports SARIF 2.1.0 reporting and can be integrated into CI/CD pipelines to ensure all submitted packages meet regulatory standards.
---


Version updated for **https://github.com/everlasting-data-labs/dora-roi-xbrl** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dora-roi-xbrl-csv-validator-eba-dpm-4-0) to find the latest changes.

## Action Summary

This GitHub Action automates the offline verification of EU DORA Register of Information (RoI) EBA DPM 4.0 `xBRL-CSV` report packages before submission to financial regulators like BaFin, CSSF, and ACPR. It checks compliance with several validation rules, including strict checks for UTF-8 BOM corruption, invalid LEI checksums, and cross-table conditional errors. The action supports SARIF 2.1.0 reporting and can be integrated into CI/CD pipelines to ensure all submitted packages meet regulatory standards.

## What's Changed

## What's New in v0.2.0

- **Composite GitHub Action (`everlasting-data-labs/dora-roi-xbrl@v0`):** Zero-dependency, 100% offline EU DORA Register of Information (RoI) xBRL-CSV validation directly in CI/CD before NCA / EBA submission.
- **EBA DPM 4.0 Errata 5 Ruleset:** Validates all 15 DORA templates (`b_01.01` through `b_99.01`), ISO 17442 LEI MOD-97 checksums, Error `714` (`parameters.csv` / `report.json` integrity), Error `805` (`EBA-ERR-805`), Error `807`/`808` (foreign-key & cardinality rules), `EBA-WARN-B0103`, and `EBA-QCO-02`.
- **SARIF 2.1.0 & 15-Table Step Summary:** Emits SARIF 2.1.0 findings (`--sarif` / `upload-sarif: 'true'` via `github/codeql-action/upload-sarif@v3`) and rich 15-table `$GITHUB_STEP_SUMMARY` Markdown reports.
- **PyPI Package:** Live on PyPI via OIDC Trusted Publishing (`pip install dora-roi-xbrl==0.2.0`). Floating tag `v0` points to `v0.2.0`.
- **Zero PII / Local-Only Execution:** No network egress during validation; interactive studio & templates at https://dora.cuhuuhoang.com/

### Quickstart (GitHub Actions)
```yaml
- uses: everlasting-data-labs/dora-roi-xbrl@v0
  with:
    path: ./dora-roi-package.zip
    upload-sarif: 'true'
```
