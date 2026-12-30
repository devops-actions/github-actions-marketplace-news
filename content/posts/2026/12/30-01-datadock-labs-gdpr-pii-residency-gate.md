---
title: GDPR / HIPAA / SOC 2 PII & EU Residency Gate
date: 2026-12-30 01:38:23 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/gdpr-pii-residency-gate
marketplace: https://github.com/marketplace/actions/gdpr-hipaa-soc-2-pii-eu-residency-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The action `gdpr-pii-residency-gate` is an offline, zero-dependency Node.js ESM CLI and GitHub Action that enforces GDPR Chapter V non-EU cloud regions, PII/PHI log leaks, hardcoded Luhn cards, IBANs, SSNs, personal emails, phones, query values, and missing retention/TTL policies before merge. It provides strict safety-net masking for sensitive data and outputs SARIF, CSV, JSON, and Markdown reports with SHA-256 hashes.
---


Version updated for **https://github.com/datadock-labs/gdpr-pii-residency-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdpr-hipaa-soc-2-pii-eu-residency-gate) to find the latest changes.

## Action Summary

The action `gdpr-pii-residency-gate` is an offline, zero-dependency Node.js ESM CLI and GitHub Action that enforces GDPR Chapter V non-EU cloud regions, PII/PHI log leaks, hardcoded Luhn cards, IBANs, SSNs, personal emails, phones, query values, and missing retention/TTL policies before merge. It provides strict safety-net masking for sensitive data and outputs SARIF, CSV, JSON, and Markdown reports with SHA-256 hashes.

## What's Changed

Offline GDPR / HIPAA / SOC 2 PII/PHI log-leakage, DTO redaction & EU data-residency gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-gdpr-pii-residency-gate.html
- Support: https://datadock-labs.github.io/support.html
