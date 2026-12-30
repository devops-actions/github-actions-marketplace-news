---
title: PCI-DSS 6.4.3 Payment Script SRI & CSP Gate
date: 2026-12-30 01:26:21 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/pci-dss-script-sri-gate
marketplace: https://github.com/marketplace/actions/pci-dss-6-4-3-payment-script-sri-csp-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action performs a static audit of payment script authorization, SRI, CSP, and security headers in a repository to ensure compliance with PCI-DSS v4.0.1 Req. 6.4.3 & 11.6.1 requirements. It generates a deterministic PCI 6.4.3 Script Inventory JSON file with SHA-256 integrity baselines and outputs SARIF, Markdown summary, and CSV reports for further analysis.
---


Version updated for **https://github.com/datadock-labs/pci-dss-script-sri-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pci-dss-6-4-3-payment-script-sri-csp-gate) to find the latest changes.

## Action Summary

This GitHub Action performs a static audit of payment script authorization, SRI, CSP, and security headers in a repository to ensure compliance with PCI-DSS v4.0.1 Req. 6.4.3 & 11.6.1 requirements. It generates a deterministic PCI 6.4.3 Script Inventory JSON file with SHA-256 integrity baselines and outputs SARIF, Markdown summary, and CSV reports for further analysis.

## What's Changed

Offline PCI-DSS v4.0.1 (6.4.3/11.6.1) payment script SRI, CSP & security headers gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-pci-dss-script-sri-gate.html
- Support: https://datadock-labs.github.io/support.html
