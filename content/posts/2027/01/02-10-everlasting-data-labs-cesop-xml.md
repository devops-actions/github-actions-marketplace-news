---
title: "EU CESOP Payment XML Validator (v4.03 / v5.00)"
date: 2027-01-02 10:08:03 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/cesop-xml"
marketplace: "https://github.com/marketplace/actions/eu-cesop-payment-xml-validator-v4-03-v5-00"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `cesop-xml` is a versatile tool that automates various tasks related to the EU Central Electronic System of Payment Information (CESOP) quarterly cross-border payment reporting, including XML validation, threshold calculation, and conversion. It provides zero-dependency Python 3.10+ CLI and a composite GitHub Action for managing CESOP data efficiently. The action helps users streamline their process by handling tasks such as generating demo CSV ledger files, calculating Article 243b >25 cross-border payee thresholds, converting CSV/JSON ledgers to compliant XML files, and validating XML against strict EC VR rules to meet regulatory requirements for EU payments reporting."
---


Version updated for **https://github.com/everlasting-data-labs/cesop-xml** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-cesop-payment-xml-validator-v4-03-v5-00) to find the latest changes.

## Action Summary

The GitHub Action `cesop-xml` is a versatile tool that automates various tasks related to the EU Central Electronic System of Payment Information (CESOP) quarterly cross-border payment reporting, including XML validation, threshold calculation, and conversion. It provides zero-dependency Python 3.10+ CLI and a composite GitHub Action for managing CESOP data efficiently. The action helps users streamline their process by handling tasks such as generating demo CSV ledger files, calculating Article 243b >25 cross-border payee thresholds, converting CSV/JSON ledgers to compliant XML files, and validating XML against strict EC VR rules to meet regulatory requirements for EU payments reporting.

## What's Changed

Initial release of **cesop-xml v0.1.0** — zero-dependency Python 3.10+ CLI and Composite GitHub Action for EU CESOP Quarterly Cross-Border Payment XML (`v4.03` / `v5.00`, Council Directive (EU) 2020/284, Q4 2026 deadline January 31, 2027).

### Highlights
- **38 EC CESOP Validation Rules (`VR-001`..`VR-038` / EC `10010`..`40080`):** XXE guard, `MessageTypeIndic`/`DocTypeIndic` matrix, UUIDv4 `MessageRefId`/`DocRefId`, ISO 13616 IBAN MOD-97-10, ISO 9362 BIC, Article 243b `>25` threshold check, negative refund rule (`40035`), domestic exclusion (`40055`), and `v4.03`/`v5.00` readiness.
- **Article 243b `>25` Threshold Calculator & CSV/JSON Converter:** `cesop-xml threshold`, `cesop-xml convert`, `cesop-xml validate`, `cesop-xml sample` with `--strict`, `--sarif`, `--json-out`, and `--manifest`.
- **Composite GitHub Action:** `uses: everlasting-data-labs/cesop-xml@v0` with offline execution, SARIF 2.1.0 Code Scanning output, and `$GITHUB_STEP_SUMMARY` reporting.

### Install & Links
- **PyPI:** `pip install cesop-xml==0.1.0` (https://pypi.org/project/cesop-xml/0.1.0/)
- **Browser-Local Zero-Upload Studio:** https://cesopxml.cuhuuhoang.com/
