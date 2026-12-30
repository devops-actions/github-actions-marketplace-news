---
title: PCI643 Guard - PCI-DSS v4.0.1 Req 6.4.3 & 11.6.1
date: 2026-12-30 10:31:47 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/pci643-guard
marketplace: https://github.com/marketplace/actions/pci643-guard-pci-dss-v4-0-1-req-6-4-3-11-6-1
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the verification of PCI-DSS v4.0.1 requirements 6.4.3 and 11.6.1, which involves capturing payment-page script inventory and verifying live payment pages against predefined baselines. The action uses HTTP security headers to detect tampering and can be set up as a GitHub workflow trigger to ensure compliance with PCI-DSS guidelines.
---


Version updated for **https://github.com/everlasting-data-labs/pci643-guard** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pci643-guard-pci-dss-v4-0-1-req-6-4-3-11-6-1) to find the latest changes.

## Action Summary

This GitHub Action automates the verification of PCI-DSS v4.0.1 requirements 6.4.3 and 11.6.1, which involves capturing payment-page script inventory and verifying live payment pages against predefined baselines. The action uses HTTP security headers to detect tampering and can be set up as a GitHub workflow trigger to ensure compliance with PCI-DSS guidelines.

## What's Changed

## What's New in v1.0.1

- **GitHub Actions Marketplace Launch:** Official Marketplace release for `everlasting-data-labs/pci643-guard@v1` (zero-dependency composite Action auditing payment-page `<script>` SHA-384 inventories and HTTP security headers for PCI-DSS v4.0.1 Req 6.4.3 & 11.6.1).
- **Hardened Python CLI (`pci643` 1.0.1):** Added `--version`, formula-injection-safe `--csv` export, `--fail-on`, auto parent-directory creation, and extended SSRF protections (IPv4-mapped IPv6, CGNAT `100.64.0.0/10`, `.nip.io`/`.sslip.io`), packaged to PEP 639 with `twine check --strict` and CI parity tests.
- **Zero-Dependency Node.js & Python Parity:** Verified SHA-256/SHA-384 baseline & diff parity across Node.js 20+ and Python 3.10-3.13.

### Quick Start (GitHub Action)
```yaml
- uses: everlasting-data-labs/pci643-guard@v1
  with:
    url: https://checkout.example.com/pay
    baseline: pci643-baseline.json
```

- Web Scanner & QSA Evidence Portal: https://pci643.cuhuuhoang.com
