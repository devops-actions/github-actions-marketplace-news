---
title: PCI643 Guard - PCI-DSS v4.0.1 Req 6.4.3 & 11.6.1
date: 2026-12-31 18:23:24 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/pci643-guard
marketplace: https://github.com/marketplace/actions/pci643-guard-pci-dss-v4-0-1-req-6-4-3-11-6-1
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **PCI643 Guard is a zero-dependency GitHub Action that verifies the security of payment pages by scanning them against a baseline and identifying unauthorized script additions, script hash mutations, SRI tampering, and stripped CSP/HSTS headers. It provides SARIF 2.1.0 support for integration with GitHub Security and Code Scanning alerts.**
---


Version updated for **https://github.com/everlasting-data-labs/pci643-guard** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pci643-guard-pci-dss-v4-0-1-req-6-4-3-11-6-1) to find the latest changes.

## Action Summary

**PCI643 Guard is a zero-dependency GitHub Action that verifies the security of payment pages by scanning them against a baseline and identifying unauthorized script additions, script hash mutations, SRI tampering, and stripped CSP/HSTS headers. It provides SARIF 2.1.0 support for integration with GitHub Security and Code Scanning alerts.**

## What's Changed

## What's New in v1.1.0

- **SARIF 2.1.0 GitHub Code Scanning Integration:** Added `--sarif [path]` across both the zero-dependency Node.js and Python CLIs plus Action inputs `sarif-file`, `upload-sarif: true`, and `sarif-category` (powered by `github/codeql-action/upload-sarif@v3`). Emits deterministic `PCI-DSS-6.4.3-*` and `PCI-DSS-11.6.1-*` findings with deferred exit enforcement so Code Scanning alerts upload even when a tamper gate fails the build.
- **PCI-DSS v4.0.1 Req 6.4.3 & 11.6.1 Gate:** Zero-dependency payment-page script SHA-384/SRI integrity inventory, HTTP security header drift detection, rich `$GITHUB_STEP_SUMMARY` Markdown tables, and optional webhook alerts.
- **PyPI & Floating Tag `v1`:** Python CLI published via OIDC Trusted Publishing as `pci643==1.1.0` (`pip install pci643==1.1.0`). Floating `v1` tag fast-forwarded to `v1.1.0`.
- **Hosted Edge Scanner & QSA Evidence Binder:** Free live scanner, embeddable SVG trust badges, and 5-Folder QSA Audit Binder exports available at https://pci643.cuhuuhoang.com/

### Quickstart (GitHub Actions + Code Scanning)
```yaml
- uses: everlasting-data-labs/pci643-guard@v1
  with:
    url: https://shop.example.com/checkout
    baseline: .pci643/checkout-baseline.json
    upload-sarif: 'true'
```
