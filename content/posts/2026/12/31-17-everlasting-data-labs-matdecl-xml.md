---
title: BOM XML Rollup — IPC-1752A/B, IEC 62474 & EU RoHS 2027 Cliff Gate
date: 2026-12-31 17:23:37 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/matdecl-xml
marketplace: https://github.com/marketplace/actions/bom-xml-rollup-ipc-1752a-b-iec-62474-eu-rohs-2027-cliff-gate
version: v0.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is a zero-dependency parser and compliance screener for IPC-1752A, IPC-1752B, and IEC 62474 Material Declaration XML files. It screens supplier FMDs against EU RoHS 3 + Annex III Exemption Expiry Cliff Radar and ECHA REACH SVHC requirements, with optional compliance checks for PFAS and POPs. The action uses Python's standard library and is designed to run in CI/CD pipelines without external packages or network calls.
---


Version updated for **https://github.com/everlasting-data-labs/matdecl-xml** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bom-xml-rollup-ipc-1752a-b-iec-62474-eu-rohs-2027-cliff-gate) to find the latest changes.

## Action Summary

This GitHub Action is a zero-dependency parser and compliance screener for IPC-1752A, IPC-1752B, and IEC 62474 Material Declaration XML files. It screens supplier FMDs against EU RoHS 3 + Annex III Exemption Expiry Cliff Radar and ECHA REACH SVHC requirements, with optional compliance checks for PFAS and POPs. The action uses Python's standard library and is designed to run in CI/CD pipelines without external packages or network calls.

## What's Changed

## What's New in v0.2.1

- **Composite GitHub Action (`everlasting-data-labs/matdecl-xml@v0`):** Pure Python stdlib, zero-dependency, offline BOM material-declaration compliance gate for IPC-1752A/B and IEC 62474 XML declarations.
- **EU RoHS 3 & 2027 Exemption Cliff Screening:** Flags unexempted RoHS exceedances, expired Annex III exemptions (including broad `6(a)` expired `2026-12-11`), upcoming `2027-06-30` / `2027-12-31` exemption cliffs, ECHA REACH SVHC Article 33 (`>0.1 wt%` / `1,000 ppm`), PFAS watchlists, and optional custom OEM RSL CSV watchlists.
- **SARIF 2.1.0 & Step Summary:** Emits SARIF 2.1.0 with repo-relative URIs and XML line numbers for GitHub Code Scanning plus rich `$GITHUB_STEP_SUMMARY` Markdown tables (`fail-on`: `action-required|rohs|rohs-only|svhc|cliff-2027|any|strict|none`).
- **PyPI Package:** Live on PyPI via OIDC Trusted Publishing (`pip install matdecl-xml==0.2.1`). Floating tag `v0` points to `v0.2.1`.
- **Zero PII / Local-Only Execution:** Hosted BOM XML studio & audit tools at https://bomxml.cuhuuhoang.com/

### Quickstart (GitHub Actions)
```yaml
- uses: everlasting-data-labs/matdecl-xml@v0
  with:
    path: ./declarations
    fail-on: action-required
    sarif-output: matdecl-results.sarif
```
